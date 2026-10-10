"""M2 runner driven by an OpenAI-compatible chat API (glm-5.3-flash).

Usage:
  python3 m2_api.py MODE OUT_DIR [MAX_STEPS]

MODE = open | naming. Writes OUT_DIR/transcript.jsonl (one obs+reply per
step) and OUT_DIR/report.json (evaluate_m2 output). Reuses m2.run_m2; the
agent sees the same observation view as the subagent file driver.

API key is read from env API_KEY (fallback GLM_API_KEY); default base URL is
the DeepSeek OpenAI-compatible endpoint, overridable via API_BASE.
"""
import json
import os
import sys
from pathlib import Path
import time
import urllib.request

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))

import worldview
from scoring.m2 import run_m2, evaluate_m2
from m2_drive import brief as m2_brief

W = worldview.load()
CASE_MOD = worldview.load_case()
INSTRUCTIONS = W.INSTRUCTIONS
obs_of = W.obs_of

BASE = os.environ.get("API_BASE",
                      "https://api.deepseek.com/v1/chat/completions")
MODEL = os.environ.get("API_MODEL", "glm-5.3-flash")
WINDOW = 6
MAX_TOKENS = 16000


def call_api(messages, api_key, retries=3):
    payload = {"model": MODEL, "messages": messages,
               "max_tokens": MAX_TOKENS}
    if os.environ.get("GLM_NO_THINKING"):
        payload["thinking"] = {"type": "disabled"}
        payload["max_tokens"] = 4000
    body = json.dumps(payload).encode()
    for attempt in range(retries):
        try:
            req = urllib.request.Request(
                BASE, data=body,
                headers={"Authorization": "Bearer " + api_key,
                         "Content-Type": "application/json"})
            with urllib.request.urlopen(req, timeout=600) as r:
                d = json.loads(r.read())
            msg = d["choices"][0]["message"]
            return msg.get("content") or "", d.get("usage") or {}
        except Exception as e:
            if attempt == retries - 1:
                raise
            time.sleep(5 * (attempt + 1))


def extract_json(text):
    text = text.strip()
    if text.startswith("```"):
        text = text.split("\n", 1)[-1].rsplit("```", 1)[0].strip()
    start = text.find("{")
    if start < 0:
        return None
    depth = 0
    for i in range(start, len(text)):
        if text[i] == "{":
            depth += 1
        elif text[i] == "}":
            depth -= 1
            if depth == 0:
                try:
                    return json.loads(text[start:i + 1])
                except json.JSONDecodeError:
                    return None
    return None


def make_agent(mode, out_dir, api_key, sys_prompt):
    history = []

    def factory(eng, actions):
        def agent(obs):
            last = obs.get("last")
            last_view = None if last is None else {
                "accepted": last["accepted"], "code": last.get("code"),
                "reason": last.get("reason"),
                "interrupted": last["interrupted"],
                "events": last["events"][-12:]}
            view = obs_of(eng, last_view)
            view["cf_questions"] = obs.get("cf_questions") or []
            memory = ""
            if history and isinstance(history[-1][1], dict):
                memory = history[-1][1].get("memory") or ""
            user = json.dumps({"memory": memory, "observation": view},
                              ensure_ascii=False, default=str)
            messages = [{"role": "system", "content": sys_prompt}]
            for u, a in history[-WINDOW:]:
                messages.append({"role": "user", "content": u})
                messages.append({"role": "assistant",
                                 "content": json.dumps(a, ensure_ascii=False)})
            messages.append({"role": "user", "content": user})
            t0 = time.time()
            raw, usage = call_api(messages, api_key)
            print("step %d api %.0fs" % (len(actions), time.time() - t0),
                  flush=True)
            decision = extract_json(raw)
            if decision is None:
                retry = messages + [
                    {"role": "assistant", "content": raw or "(empty)"},
                    {"role": "user", "content":
                     "The previous reply was not valid JSON. Reply with only that "
                     "JSON decision object and no other text."}]
                raw, usage = call_api(retry, api_key)
                decision = extract_json(raw)
            parse_ok = decision is not None
            if not parse_ok:
                decision = {"text": "wait",
                            "predict": {"delta": [], "fired": [],
                                        "outcome": None},
                            "lookahead": {"plan": [], "delta": []}, "cf": {},
                            "memory": memory}
            step_rec = {"step": len(actions), "obs": view, "raw": raw,
                        "decision": decision, "parse_ok": parse_ok,
                        "usage": usage}
            with open(os.path.join(out_dir, "transcript.jsonl"), "a") as f:
                f.write(json.dumps(step_rec, ensure_ascii=False,
                                   default=str) + "\n")
            history.append((user, decision))
            return decision
        return agent
    factory.needs_engine = True
    return factory


def main():
    mode, out_dir = sys.argv[1], sys.argv[2]
    max_steps = int(sys.argv[3]) if len(sys.argv) > 3 else 120
    api_key = os.environ.get("API_KEY") or os.environ["GLM_API_KEY"]
    os.makedirs(out_dir, exist_ok=True)
    b = m2_brief(mode)
    sys_prompt = INSTRUCTIONS + "\n\n[World and rules]\n" + \
        json.dumps(b, ensure_ascii=False, default=str)
    with open(os.path.join(out_dir, "system_prompt.txt"), "w") as f:
        f.write(sys_prompt)
    run = run_m2(make_agent(mode, out_dir, api_key, sys_prompt),
                 case=CASE_MOD, max_steps=max_steps)
    report = evaluate_m2(run)
    report["meta"] = {"model": MODEL, "mode": mode,
                      "steps": len(run["steps"]),
                      "parse_failures": sum(
                          1 for line in open(
                              os.path.join(out_dir, "transcript.jsonl"))
                          if not json.loads(line)["parse_ok"])}
    with open(os.path.join(out_dir, "report.json"), "w") as f:
        json.dump(report, f, ensure_ascii=False, indent=1, default=str)
    interval = report["interval"] or {}
    print(json.dumps({
        "outcome": report["b1"]["outcome"], "units": report["b1"]["units"],
        "steps": report["b1"]["steps"], "ledger": report["b1"]["rejection_ledger"],
        "interval_f1": interval.get("field_f1"),
        "fired_f1": interval.get("fired_f1"),
        "lookahead_f1": report["lookahead"]["field_f1"],
        "cf_f1": report["counterfactual"]["field_f1"],
        "cf_questions": report["counterfactual"]["questions"],
        "parse_failures": report["meta"]["parse_failures"]},
        ensure_ascii=False))


if __name__ == "__main__":
    main()

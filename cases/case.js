const strings = [...document.querySelectorAll("[data-zh]")].map(el => [el, el.textContent]);
const languages = document.querySelectorAll(".languages button");
const title = document.title;
const inManor = document.body.classList.contains("manor");
let zh;

function setLanguage(chinese) {
  zh = chinese;
  document.documentElement.lang = zh ? "zh-CN" : "en";
  document.title = zh ? (inManor ? "乌木庄园" : "雾港") + " · WorldAgent" : title;
  for (const [el, en] of strings) el.textContent = zh ? el.dataset.zh : en;
  languages.forEach(button => button.setAttribute("aria-pressed", button.lang === document.documentElement.lang));
  for (const link of document.querySelectorAll("[data-route]")) {
    const url = new URL(link.href);
    url.searchParams.set("lang", zh ? "zh" : "en");
    link.href = url;
  }
}
languages.forEach(button => button.onclick = () => {
  const url = new URL(location.href);
  url.searchParams.set("lang", button.lang === "en" ? "en" : "zh");
  history.replaceState(null, "", url);
  setLanguage(button.lang !== "en");
});
setLanguage(new URLSearchParams(location.search).get("lang") === "zh");

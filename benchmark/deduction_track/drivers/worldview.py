"""Case worldview dispatch for the drivers.

CASE env var selects the worldview module (default: maplebrook).
Each worldview_<name>.py exposes: CASE_MODULE, BACKGROUND, MAP_DESC,
RULES_PROSE, GOALS, ACTION_TABLE, NAMING_NOTES, YOU, CLOCK_DESC,
M1_MAP_DESC, M1_ACTORS_DESC, M1_RULES_OPEN, M1_RULES_NAMING,
INSTRUCTIONS, obs_of(eng, last).
"""
import importlib
import os


def load():
    name = os.environ.get("CASE", "maplebrook")
    return importlib.import_module("worldview_" + name)


def load_case():
    return importlib.import_module("cases.modules." + load().CASE_MODULE)

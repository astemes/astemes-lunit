# Handover: test discovery without loading every class

Paused on 1 January 2027, unfinished. Delete this file and `handover/` before the work is merged.

## Goal

The task was two pull requests, each with a benchmark and before/after pictures of the changed diagrams (code only, not tests):

1. Parallel runner shares a queue of test classes: done, pull request #73, branch `claude/stoic-archimedes-p4y4h6`. CI passed, including the unit tests in LabVIEW 2020.
2. Discovery loads every class and the index does not help: **this branch**, no pull request yet.

## What profiling showed

For 12 test classes, `Get LV Class Default Value.vi` takes 3900 of 3910 ms of discovery. Everything else, index included, takes about 14 ms. Each class is read from disk once, and a test class has to be loaded to run. So the index can not save time for classes that are going to run. The avoidable cost is that `Filter Test Cases.vi` also loads every class that is *not* a test.

## What is changed

- `Test Finder/Private/Could Be Test Case.vi` (new): follows the parents in the `.lvclass` files as text. It returns False only when the class can not be a test case. It returns True, so the class is loaded as before, when it reaches the Test Case class, when a file is unreadable or saved before LabVIEW 2020, or when a parent is at a symbolic path other than `<vilib>`.
- `Test Finder/Private/Filter Test Cases.vi`: loads a class only if that VI returns True.
- `Test Finder.lvclass`: as LabVIEW 2026 saved it, see "Left to do".

The VIs were edited in LabVIEW 2026 Q3 on Linux and keep the LabVIEW 2020 format.

## Checked so far

`Could Be Test Case.vi` was run by hand:

| Class | Result |
|---|---|
| `Equal 1` (on the #73 branch), `Test Finder Test/Dummy` | True |
| `Dummy Class`, `XML Report`, `Report Plugin Test`, a class with a parent in `<vilib>` | False |
| Missing file, LabVIEW 2019 file, child of that file, missing parent, `<userlib>` parent | True |

`Report Plugin Test` is False because it inherits from the installed LUnit, not from the one in this source.

Discovery time for the folder `examples/Object-Oriented Programming` of LabVIEW 2026, **one measurement each, preliminary**:

| | Before | After |
|---|---|---|
| First run | 799 ms | 104 ms |
| Second run, same LabVIEW | 42 ms | 50 ms |

**Not done:** the unit tests have not been run with this change, and nothing has been opened in LabVIEW 2020.

## Left to do

1. Clean up `Test Finder.lvclass`. LabVIEW dropped `NI.Lib.SourceVersion`, reordered an item, and put `Could Be Test Case.vi` outside the `Private` folder (its scope is private). Keep the file from `main` and add only the new item, in the folder. `handover/cls.py` did this for #73; change its path and names.
2. Run the unit tests and compare with `main`. In LabVIEW 2026 on Linux, 17 tests in `Compare Assertion Test` fail on `main` too.
3. Add tests in `tests/Test Finder Test`: a folder with test and non-test classes gives the same suite as before, and a class with an indirect parent is found.
4. Repeat the benchmark several times, also with a mix of test and non-test classes. `sandbox/Benchmark/Run Benchmark.vi` is on the #73 branch; its first output number is the discovery time.
5. Update "Test Finder" in `docs/20_Framework Architecture/Framework Architecture.md`.
6. Take before/after pictures of the two VIs, remove this file and `handover/`, and open the pull request. In #73 the pictures are in a commit that a later commit removes, linked by raw URL. State there that the index itself is unchanged and why.

## Setup

The scripts in `handover/` are working copies with a hard-coded scratch path `S`; change it first. They expect `$S/wt/<tree>`, `$S/t` and `$S/w`, mounted as `/wt`, `/t` and `/vidiff`.

- Images: build `Dockerfile.gui` as `lvgui` (from `nationalinstruments/labview:2026q3-linux`), then `Dockerfile.lunit` as `lvlunit`. The second copies an installed LUnit from a local `lunit/` folder, which is not included.
- Each tree needs the `astemes-string-diff-utils` submodule. Without it LabVIEW hangs while loading.
- `gui.sh start g1` starts the editor; `rst.sh <vi>` restarts it with a VI open; `c.sh`, `qd.sh` and `sel.sh` click, wire and place.
- `rv.sh` runs a VI from the command line, `dd.sh <tree> <folder>` times discovery, `suite.sh` runs the unit tests (it calls a `run.sh` that is not included), `gt.sh` runs `Could Be Test Case.vi` on a list of files.
- `print2.sh` and `ex.py` render diagrams, `ba.py` puts before and after in one picture. `print2.sh` needs the `PrintToSingleFileHtml` operation in `$S/w/tools`, which is not included.
- Never use `xdotool windowclose`; it kills LabVIEW. Ctrl+Shift+S is Save All.

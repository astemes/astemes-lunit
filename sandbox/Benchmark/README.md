# Benchmarks

`Run Benchmark.vi` times test discovery and test execution separately, using the LUnit source in this repository.
It is called from LabVIEW CLI with two arguments: the path to a test project, library, class or folder, and `1` for the parallel or `0` for the sequential test runner.

```
LabVIEWCLI -OperationName RunVI -VIPath "<repo>/sandbox/Benchmark/Run Benchmark.vi" "<repo>/sandbox/Benchmark/Runner Uneven" 1 -Headless
```

The output is the discovery time and the execution time in milliseconds.
Remember to check out the submodule first.

| Folder | Content |
|---|---|
| `Runner Equal` | 12 classes with one test each, waiting 1000 ms |
| `Runner Uneven` | 12 classes with one test each, where 10, 11 and 12 wait 2000 ms and the others 250 ms |

The number of parallel runners is set with `maxRunners_int` in the `Parallel Test Runner` section of the LUnit `config.ini` file.
The other folders are from a comparison with other frameworks and use the installed version of LUnit.

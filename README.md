# Elnovarix by example

Build [Elnovarix](https://github.com/elnovarix/elnovarix) on Windows x64, then set ELNOVARIX_HOME to the checkout directory.

```powershell
$env:ELNOVARIX_HOME = (Resolve-Path ../elnovarix).Path
& "$env:ELNOVARIX_HOME/elnovarix.ps1" run programs/fibonacci.el
./test.ps1
```

| Program | Concept | Result |
|---|---|---|
| [Hello](programs/hello.el) | Calling an earlier function | Hi! |
| [Fibonacci](programs/fibonacci.el) | Updating two local variables | 0112358 |
| [Stairs](programs/stairs.el) | Nested loops and lexical scope | Four rows of stars |
| [Primes](programs/primes.el) | Boolean flags and trial division | 2357 |
| [Byte sum](programs/checksum.eln) | Seed byte input, wrapping and masks | A for a space followed by an exclamation mark |

The last program emits one raw byte. It is an arithmetic exercise. The [test data](cases.json) includes exact line endings. Every program is compiled and executed by the [Windows workflow](.github/workflows/test.yml).

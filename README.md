<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/charr-dark.svg">
  <img alt="charr" src="assets/charr-light.svg" width="200">
</picture>

An educational C compiler for a large subset of the C programming language, implemented in OCaml. Run as a command-line tool targeting x86-64 Linux, or as an interactive tool in your browser.

**[Try it in your browser at charr.dev](https://charr.dev)**

The browser version is exactly the same compiler compiled to JavaScript with `js_of_ocaml`, running client-side. Edit some C and visualise every stage of the compilation pipeline: preprocessed source, tokens, AST, typed AST, IR, assembly IR and x86-64 assembly. You can set `-D` defines, toggle individual optimisation passes, and download the generated assembly to assemble and link locally with `gcc`. To build the command-line compiler yourself, see [Build and Installation](#build-and-installation).

## Supported C Language Features

### Types
- `int` and `long` integers
- `signed` and `unsigned` integer specifiers
- Floating-point (`double`), including IEEE-754 NaN and infinity comparison
- Implicit conversions between integer and floating-point types
- Explicit casts, e.g. `(long)`, `(int)`, `(double)`

### Expressions & Operators
- Integer constants: `42`, `42u`, `42l`, `42ul`
- Double constants: `3.14`, `.5`, `2.`, `1e10`, `1.5e-3`
- Unary operators: `-`, `~`
- Binary arithmetic operators: `+`, `-`, `*`, `/`, `%`
- Logical operators: `&&`, `||`, `!`
- Bitwise operators: `&`, `|`, `^`, `<<`, `>>`
- Relational operators: `==`, `!=`, `<`, `<=`, `>`, `>=`
- Conditional expressions: `a ? b : c`
- Comma operator

### Statements & Control Flow
- `return`
- `if` / `else`
- Compound statements (`{ ... }`)
- Loops: `for`, `while`, `do … while`
- `break` and `continue`
- `switch`, `case` and `default`
- `goto` and labelled statements

### Variables & Scope
- Local variable declarations
- Assignment: `=`
- Compound assignment: `+=`, `-=`, `*=`, `/=`, `%=`
- Bitwise compound assignment: `&=`, `|=`, `^=`, `<<=`, `>>=`
- Increment and decrement: `++`, `--` (prefix and postfix)
- Lexical scoping rules
- Semantic analysis for:
  - Undeclared variables
  - Invalid control-flow usage

### Functions
- Definition of functions beyond `main`
- Function calls
- Argument passing
- Return values
- Type checking for function calls
- System V x86-64 calling convention

### File Scope Declarations
- File-scope variables
- `extern` and `static` storage-class specifiers
- Correct handling of:
  - Linkage
  - Storage duration
- Code generation for global data

### Optimisation
- IR optimisations:
  - Constant folding
  - Dead store elimination
  - Unreachable code elimination
  - Copy propagation

## Preprocessor

Charr includes a C preprocessor, implemented in OCaml. This currently supports:
- Comment removal: `/* */` and `//`
- Command-line macro definitions with `-D`
- Conditional compilation: `#if`, `#ifdef`, `#ifndef`, `#elif`, `#else`, `#endif`
- Expression evaluation: `defined`, `!`, `&&`, `||`, `()`

## In Progress Features

### Types
- Pointers: `*`, `&`
- Arrays and pointer arithmetic
- Characters and strings
- `void`, `sizeof`, and dynamic memory allocation
- Structures (`struct`, `.`, `->`)

### Optimisation
- Register allocation
  - Graph colouring
  - Register coalescing

### Preprocessor
- Macro expansion and function-like macros
- `#define`, `#undef`
- `#include`
- Full C preprocessor expression evaluation

## Unplanned Features

A line must be drawn somewhere, and it is therefore unlikely that the following important C language features will be implemented:
- Function pointers
- Variable-length argument lists
- `typedef`
- Type qualifiers like `const`

## Build and Installation

### Requirements

- Linux environment (WSL is fine)
- opam (>= 2.0)
- OCaml (via opam, >= 4.14)
- make
- GNU compiler suite (for C preprocessor and linker)

On Ubuntu, all requirements can be installed with `sudo apt install opam build-essential`

### Setup

It's recommended to create a new opam local switch in the project directory, which will install all required dependencies in an isolated environment:

```bash
git clone https://github.com/joshuanunn/charr.git
cd charr
opam switch create . -y
eval $(opam env)
opam install . --deps-only
make
```

### Testing

Check that the compiler executable works using `charr --help` or run the full regression test suite using `make test`.

## Compilation Overview

`charr` handles preprocessing and the source-to-assembly stages of compilation (highlighted); assembling and linking are delegated to the system toolchain.

<picture>
  <source media="(prefers-color-scheme: dark)" srcset="assets/toolchain-dark.svg">
  <img alt="C source (.c) is compiled by charr to assembly (.s), assembled to an object file (.o) and linked into an executable" src="assets/toolchain-light.svg" width="300">
</picture>

Within `charr`, each stage takes the output of the previous one:

| Stage | Produces |
| --- | --- |
| Preprocessing | Source with comments removed, defines applied and conditionals resolved |
| Lexing | Tokens |
| Parsing | AST |
| Semantic analysis | Typed AST |
| IR generation | IR |
| Optimisation | Optimised IR |
| Code generation | Assembly IR |
| Emission | x86-64 assembly (`.s`) |

The [browser tool](https://charr.dev) allows you to explore each of these outputs in a tabbed interface.

## Acknowledgements

Charr is inspired by the book [Writing a C Compiler](https://nostarch.com/writing-c-compiler) by Nora Sandler, and its regression tests are derived from the book's accompanying test suite (see [Third-party Content](#third-party-content)).

## License

This software is released under the MIT license [MIT](LICENSE). See [Third-party Content](#third-party-content) for details of third-party content that is not covered by this license.

## Third-party Content

This project includes third-party content that is not covered by this repository's MIT License:

- Test cases derived from [github.com/nlsandler/writing-a-c-compiler-tests](https://github.com/nlsandler/writing-a-c-compiler-tests), licensed under the MIT License. See [test/tests/LICENSE.third_party](test/tests/LICENSE.third_party) for details.
- Logo files `web/GitHub_Invertocat_Black.svg` and `web/GitHub_Invertocat_White.svg` are GitHub, Inc. trademarks/assets and are used as a link to this project's GitHub repository in accordance with [GitHub's brand guidelines](https://brand.github.com/foundations/logo).

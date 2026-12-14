#cs 361- programming language concepts and Paradigm 

This repository contains coursework, lecture slide implementations, and verified test outputs for **CS 361**, organized by programming paradigm and language.

---

## Repository Structure

```text
CS-361/
├── sml/                              # Functional Programming (Standard ML)
│   ├── slide_examples.sml            # All functions & expressions from the SML slides
│   ├── sml_work.sml                  # Complete SML code with automated test evaluations
│   └── test_output.txt               # Verified SMLNJ compiler & test execution log
├── prolog/                           # Logic Programming (SWI-Prolog)
│   ├── prolog_work.pl                # All facts, rules & test queries from the Prolog slides
│   └── test_output.txt               # Verified SWI-Prolog execution log
├── javaFactorialandFibonacci.java    # Java recursion implementations
├── pythonfactorialandFibonacci.py    # Python recursion implementations
├── tailFib.py                        # Tail-recursive Fibonacci in Python
└── README.md                         # Project documentation & testing instructions
```

---

## Sections & Test Coverage

### 1. Functional Programming — Standard ML (`sml/`)
Implements all examples from the Functional Programming lecture slides using **Standard ML of New Jersey (SMLNJ)**:
* **Core Features:** Value bindings, arithmetic/boolean operators, type inference, and tuple indexing (`#1`, `#2`, `#3`).
* **Recursion & Pattern Matching:** `factorial`, `gcd`, and pattern-matched definitions (`fact`, `reverse_pm`).
* **List Operations:** `hd`, `tl`, `::` (cons), `@` (append), `concat`, `length`, `doubleall`, and polymorphic `reverse1` (supporting non-equality types such as `real`).
* **Higher-Order & Curried Functions:** `apply`, `exp`, curried `exp1`, and partially instantiated functions (`pow3`, `pow10`).
* **Proof of Testing:** Full execution output is saved in [`sml/test_output.txt`](sml/test_output.txt).

### 2. Logic Programming — Prolog (`prolog/`)
Implements all knowledge bases, rules, and queries from the Predicate Logic & Prolog lecture slides using **SWI-Prolog**:
* **Propositional & Predicate Rules:** Horn clause deduction and family relationship rules (`p/2`, `g/2`).
* **Knowledge Bases & Closed-World Assumption:** `likes/2`, `speaks/2`, and `talkswith/2` (verifying both positive matches and expected failures).
* **Arithmetic & Recursion:** Piecewise definitions (`f/2`, `g_func/2`) and recursive predicates (`factorial/2`, `fib/2`).
* **List Processing:** Custom recursive definitions for `my_member/2` and `my_append/3` tested across empty and non-empty lists.
* **Proof of Testing:** Full query evaluation output (`true`/`false`) is saved in [`prolog/test_output.txt`](prolog/test_output.txt).

---

## How to Reproduce Tests

### Prerequisites
* **SML:** `smlnj` (`sudo apt-get install smlnj`)
* **Prolog:** `swi-prolog` (`sudo apt-get install swi-prolog`)

### Run SML Tests
```bash
cd sml
sml < sml_work.sml
```

### Run Prolog Tests
```bash
cd prolog
swipl -q -s prolog_work.pl
```

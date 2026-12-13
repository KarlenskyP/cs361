# CS 361: SML and Prolog Homework

### All SML and Prolog code from the lecture slides and automated tests with logged results as proof
### Karlensky Prussien

## SML (`sml/`)

| File | Topic |
|------|-------|
| `01_basics.sml` | values, functions, recursion, eager evaluation |
| `02_tuples.sml` | tuples and projections |
| `03_lists.sml` | lists: concat, length, doubleall, reverse |
| `04_pattern_matching.sml` | pattern-matching reverse and factorial |
| `05_higher_order.sml` | apply/map, tupled vs. curried functions |
| `06_datatypes.sml` | `Nat` datatype with plus and times |
| `07_binary_trees.sml` | binary trees, lookup, traversals, expression evaluator, insert |
| `test_all.sml` | runs every SML test |

## Prolog (`prolog/`)

| File | Topic |
|------|-------|
| `01_likes.pl` | facts and queries |
| `02_socrates.pl` | modus ponens with variables |
| `03_propositional.pl` | propositional logic program |
| `04_family.pl` | parents and grandparents |
| `05_functions.pl` | functions as relations: f, g, factorial, fib |
| `06_talkswith.pl` | unification, evaluation, backtracking |
| `07_lists.pl` | member, append, list built-ins |
| `08_cut_bsort.pl` | the cut and bubble sort |
| `test_all.pl` | runs every Prolog test |

## Run the tests

From the repo root:

    cd sml && sml test_all.sml < /dev/null && cd ..
    swipl -q -g run_tests -t halt prolog/test_all.pl

## Testing

Each function is tested with the slide examples, edge cases (empty lists, zero, expected failures), and cross-checks against built-ins or independent definitions over many inputs (for example `bsort` vs `msort` on all 120 permutations of 1..5).

| Language | Result |
|----------|--------|
| SML | 147 passed, 0 failed |
| Prolog | 18/18 tests passed |

Full output is in [`ProofResults/`](ProofResults/).

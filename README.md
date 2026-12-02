# Truncated First-Row-Ones Legendre Determinants and Two Conjectures of Zhi-Wei Sun (OEIS A372409)

Complete, self-contained Lean 4 resolution of both conjectures proposed by Zhi-Wei Sun in
[OEIS A372409](https://oeis.org/A372409) (April 29, 2024), together with the universal relation
$\det T(p) = -2 \det S(p)$ and a standalone AMS LaTeX paper.

## Main Results

For $n \ge 2$, let $a(n)$ (`OeisA372409.a`) be the determinant of the $(n - 1) \times (n - 1)$
matrix obtained from the Jacobi-symbol matrix $\bigl[\bigl(\frac{i - j}{2n + 1}\bigr)\bigr]_{0 < i, j < n}$
by replacing every entry of the first row with $1$. For a prime $p > 3$, let $S(p)$ and $T(p)$ be
the matrices obtained from $\bigl[\bigl(\frac{i + j}{p}\bigr)\bigr]_{1 \le i, j \le (p - 3)/2}$ and
$\bigl[\bigl(\frac{i + j}{p}\bigr)\bigr]_{0 \le i, j \le (p - 3)/2}$ by replacing the first row with
$1$ (`detS`, `detT`), let $M_p$ and $M_p^+$ be the parent $((p + 1)/2) \times ((p + 1)/2)$
first-row-ones matrices (`detMp`, `detMpPlus`), and let $h(-p)$ (`classNum p`) be the number of
reduced positive definite binary quadratic forms of discriminant $-p$ (the class number of
$\mathbb{Q}(\sqrt{-p})$ when $p \equiv 3 \pmod{4}$). We establish:

1. **`OeisA372409.a_prime`** (Sun's Conjecture 1): For every $n > 1$ such that $p = 2n + 1$ is
   prime, $a(n) = \lfloor(p - 2)/3\rfloor (-1)^{(p + 3)/4}$ if $p \equiv 1 \pmod{4}$, and
   $a(n) = \lfloor(p - 2)/3\rfloor (-1)^{(h(-p) + 1)/2}$ if $p \equiv 3 \pmod{4}$.
2. **`OeisA372409.detS_prime`** (Sun's Conjecture 2) and **`OeisA372409.oeis_a372409`**: For every
   prime $p > 3$, $\det S(p) = 2^{(p - 5)/2} s(p)$, where $s(p) = (-1)^{(p + 3)/4}$ if
   $p \equiv 1 \pmod{4}$ and $s(p) = (-1)^{(h(-p) - 1)/2}$ if $p \equiv 3 \pmod{4}$.
3. **`OeisA372409.detT_eq_neg_two_mul_detS`** and **`OeisA372409.detT_prime`**: For every prime
   $p > 3$, $\det T(p) = -2 \det S(p) = -2^{(p - 3)/2} s(p)$ (correcting a missing factor of $2$ in
   the equality $\det S(p) = -\det T(p)$ printed in OEIS A372409).
4. **`OeisA372409.detMp_prime`** and **`OeisA372409.detMpPlus_prime`**: Self-contained unified
   cyclotomic-Cauchy proofs of the parent evaluations $\det M_p = \delta_p$ and
   $\det M_p^+ = 2^{(p - 1)/2} \delta_p$ of Wang and Wu (2022, 2025), along with first-principles
   proofs of Gauss reduction, Dirichlet's class number formula, the Gauss-sum sign, and Mordell's
   congruence.

All theorems use strictly standard axioms `[propext, Classical.choice, Quot.sound]` (zero `sorry`,
zero custom axioms, zero `decide` tactic or `native_decide`, zero `maxHeartbeats` overrides) and
eight fine-grained Mathlib imports.

## Repository Layout

- `Challenge.lean` — concise human-auditable statement module (81 lines).
- `Solution.lean` — re-exports `OeisA372409` for mechanical verification by `lake comparator`.
- `OeisA372409.lean` — complete self-contained Lean 4 formalization (9,217 lines).
- `paper/oeis_a372409.tex`, `paper/oeis_a372409.pdf` — standalone 9-page AMS LaTeX paper and compiled PDF.
- `comparator.json` — `lake comparator` verification specification (7 exported theorems).
- `formalization.yaml` — structured provenance, source alignment, and AI-assistance metadata.
- `LICENSE` — Apache License 2.0.

## Verification

```bash
python3 scripts/check-lean-sources.py
ruby scripts/validate-formalization.rb
lake exe cache get
lake build
./scripts/verify-comparator.sh
```

Structured according to [PalomarTemplate](https://github.com/PalomarRegistry/PalomarTemplate)
for registration at [https://submit.palomar-registry.org/](https://submit.palomar-registry.org/).

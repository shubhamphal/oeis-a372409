module

public import Mathlib.Data.Int.Interval
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import Mathlib.NumberTheory.LegendreSymbol.JacobiSymbol

@[expose] public section

namespace OeisA372409

def a (n : ℕ) : ℤ :=
  (Matrix.of fun i j : Fin (n - 1) =>
    if i.val = 0 then (1 : ℤ) else jacobiSym ((i : ℤ) - (j : ℤ)) (2 * n + 1)).det

def detS (p : ℕ) : ℤ :=
  (Matrix.of fun i j : Fin ((p - 3) / 2) =>
    if i.val = 0 then (1 : ℤ) else jacobiSym (((i : ℤ) + 1) + ((j : ℤ) + 1)) p).det

def detT (p : ℕ) : ℤ :=
  (Matrix.of fun i j : Fin ((p - 3) / 2 + 1) =>
    if i.val = 0 then (1 : ℤ) else jacobiSym ((i : ℤ) + (j : ℤ)) p).det

def detMp (p : ℕ) : ℤ :=
  (Matrix.of fun i j : Fin ((p - 1) / 2 + 1) =>
    if i.val = 0 then (1 : ℤ) else jacobiSym ((i : ℤ) - (j : ℤ)) p).det

def detMpPlus (p : ℕ) : ℤ :=
  (Matrix.of fun i j : Fin ((p - 1) / 2 + 1) =>
    if i.val = 0 then (1 : ℤ) else jacobiSym ((i : ℤ) + (j : ℤ)) p).det

noncomputable def classNum (p : ℕ) : ℕ :=
  ((Finset.Icc (1 : ℤ) p ×ˢ Finset.Icc (-(p : ℤ)) p ×ˢ Finset.Icc (1 : ℤ) p).filter
    (fun t : ℤ × ℤ × ℤ => t.2.1 ^ 2 - 4 * t.1 * t.2.2 = -(p : ℤ) ∧ |t.2.1| ≤ t.1 ∧ t.1 ≤ t.2.2 ∧
      ((|t.2.1| = t.1 ∨ t.1 = t.2.2) → 0 ≤ t.2.1))).card

theorem detMp_prime (p : ℕ) (hp : p.Prime) (hgt : 3 < p) :
    detMp p =
      if p % 4 = 1 then (-1 : ℤ) ^ ((p - 1) / 4)
      else (-1 : ℤ) ^ ((classNum p - 1) / 2) := by
  sorry

theorem detMpPlus_prime (p : ℕ) (hp : p.Prime) (hgt : 3 < p) :
    detMpPlus p = 2 ^ ((p - 1) / 2) * detMp p := by
  sorry

theorem a_prime (n : ℕ) (hn : 1 < n) (hp : (2 * n + 1).Prime) :
    a n = (((2 * n + 1 - 2) / 3 : ℕ) : ℤ) *
      (if (2 * n + 1) % 4 = 1 then (-1 : ℤ) ^ ((2 * n + 1 + 3) / 4)
        else (-1 : ℤ) ^ ((classNum (2 * n + 1) + 1) / 2)) := by
  sorry

theorem detT_eq_neg_two_mul_detS (p : ℕ) (hp : p.Prime) (hgt : 3 < p) :
    detT p = -2 * detS p := by
  sorry

theorem detS_prime (p : ℕ) (hp : p.Prime) (hgt : 3 < p) :
    detS p = 2 ^ ((p - 5) / 2) *
      (if p % 4 = 1 then (-1 : ℤ) ^ ((p + 3) / 4)
        else (-1 : ℤ) ^ ((classNum p - 1) / 2)) := by
  sorry

theorem detT_prime (p : ℕ) (hp : p.Prime) (hgt : 3 < p) :
    detT p = -(2 ^ ((p - 3) / 2)) *
      (if p % 4 = 1 then (-1 : ℤ) ^ ((p + 3) / 4)
        else (-1 : ℤ) ^ ((classNum p - 1) / 2)) := by
  sorry

theorem oeis_a372409 :
    (∀ n : ℕ, 1 < n → (2 * n + 1).Prime →
      a n = (((2 * n + 1 - 2) / 3 : ℕ) : ℤ) *
        (if (2 * n + 1) % 4 = 1 then (-1 : ℤ) ^ ((2 * n + 1 + 3) / 4)
          else (-1 : ℤ) ^ ((classNum (2 * n + 1) + 1) / 2))) ∧
    (∀ p : ℕ, p.Prime → 3 < p →
      detS p = 2 ^ ((p - 5) / 2) *
        (if p % 4 = 1 then (-1 : ℤ) ^ ((p + 3) / 4)
          else (-1 : ℤ) ^ ((classNum p - 1) / 2))) := by
  sorry

end OeisA372409

end

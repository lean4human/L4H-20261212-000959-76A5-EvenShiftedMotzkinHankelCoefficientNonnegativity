import Mathlib

open scoped BigOperators

def wishpool_target_prop : Prop :=
  let rec motzkin {R : Type} [CommRing R] (q : R) (m : ℕ) : R :=
    match m with
    | 0 => 1
    | r + 1 =>
        motzkin q r +
          ∑ a : Fin r,
            q ^ (a.val + 1) * motzkin q a.val * motzkin q (r - a.val - 1)
  termination_by m
  decreasing_by all_goals omega
  ∀ k n : ℕ, 0 < k → 0 < n →
    let hankel : Matrix (Fin n) (Fin n) (Polynomial ℤ) :=
      Matrix.of fun i j => motzkin (Polynomial.X : Polynomial ℤ) (i.val + j.val + 2 * k)
    ∀ d : ℕ, 0 ≤ Polynomial.coeff (Matrix.det hankel) d

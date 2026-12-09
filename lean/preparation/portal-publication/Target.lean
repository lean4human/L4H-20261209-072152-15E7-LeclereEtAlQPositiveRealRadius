import Mathlib.Algebra.ContinuedFractions.Computation.Basic
import Mathlib.Analysis.Complex.Basic
import Mathlib.RingTheory.LaurentSeries
import Mathlib.Topology.Algebra.InfiniteSum.Real

open Filter
open scoped BigOperators

/-- The q-integer evaluated at a formal Laurent series parameter. -/
noncomputable def QRealRadius.qInteger (q : LaurentSeries ℚ) (a : ℕ) : LaurentSeries ℚ :=
  ∑ j ∈ Finset.range a, q ^ j

/-- Evaluate a finite regular continued fraction by Han–Pedon equation (2.3).
    Inverting the parameter at each step alternates q and its reciprocal. -/
noncomputable def QRealRadius.eval (q : LaurentSeries ℚ) : List ℕ → LaurentSeries ℚ
  | [] => 0
  | a :: tail =>
      qInteger q a + (if tail.isEmpty then 0 else q ^ a / eval q⁻¹ tail)

/-- For positive x, the first n digits of its regular continued fraction,
    stopping at the final digit when the expansion is finite. -/
noncomputable def QRealRadius.digits (x : ℝ) (n : ℕ) : List ℕ :=
  (List.range n).filterMap fun j =>
    (GenContFract.IntFractPair.stream x j).map fun digit => digit.b.toNat

/-- The stabilized Laurent coefficients specify an integral power series. -/
def QRealRadius.IsDeformation (x : ℝ) (a : ℕ → ℤ) : Prop :=
  ∀ k : ℤ, ∀ᶠ n in atTop,
    (eval (HahnSeries.single (1 : ℤ) (1 : ℚ)) (digits x n)).coeff k =
      if k < 0 then 0 else (a k.toNat : ℚ)

/-- The q-power series of every positive real converges absolutely on the
    open disk of radius (3 - sqrt 5) / 2. -/
def wishpool_target_prop : Prop :=
  ∀ x : ℝ, 0 < x → ∃ a : ℕ → ℤ, QRealRadius.IsDeformation x a ∧
    ∀ z : ℂ, ‖z‖ < (3 - Real.sqrt 5) / 2 →
      Summable (fun n : ℕ => ‖(a n : ℂ) * z ^ n‖)

import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.InnerProductSpace.SingularValues
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
import Mathlib.Combinatorics.SimpleGraph.Extremal.Turan

open scoped BigOperators

/-- The sum of real powers of the nonzero singular values, with multiplicity. -/
noncomputable def NikiforovConjecture442.schattenPow {n : ℕ}
    (p : ℝ) (A : Matrix (Fin n) (Fin n) ℂ) : ℝ :=
  ∑ i ∈ (Matrix.toEuclideanLin A).singularValues.support,
    ((Matrix.toEuclideanLin A).singularValues i) ^ p

/-- The Schatten norm for the positive real exponents used in the conjecture. -/
noncomputable def NikiforovConjecture442.schattenNorm {n : ℕ}
    (p : ℝ) (A : Matrix (Fin n) (Fin n) ℂ) : ℝ :=
  NikiforovConjecture442.schattenPow p A ^ (1 / p)

/-- Nonempty parts partition the shared row and column index set. -/
def NikiforovConjecture442.rPartite {n : ℕ}
    (r : ℕ) (A : Matrix (Fin n) (Fin n) ℂ) : Prop :=
  ∃ c : Fin n → Fin r, Function.Surjective c ∧ ∀ i j, c i = c j → A i j = 0

/-- The complex adjacency matrix of the balanced Turán graph. -/
noncomputable def NikiforovConjecture442.turanMatrix (n r : ℕ) : Matrix (Fin n) (Fin n) ℂ :=
  (SimpleGraph.turanGraph n r).adjMatrix ℂ

/-- One permutation relabels both indices of the Turán adjacency matrix. -/
def NikiforovConjecture442.isTuranModulus {n : ℕ}
    (r : ℕ) (A : Matrix (Fin n) (Fin n) ℂ) : Prop :=
  ∃ e : Equiv.Perm (Fin n), ∀ i j,
    (‖A i j‖ : ℂ) = NikiforovConjecture442.turanMatrix n r (e i) (e j)

open NikiforovConjecture442

/-- Nikiforov's Conjecture 4.42, including both directions of the equality criterion. -/
def wishpool_target_prop : Prop :=
  ∀ (p : ℝ), 2 < p → ∀ (n r : ℕ), 2 ≤ r → r ≤ n →
    ∀ A : Matrix (Fin n) (Fin n) ℂ,
      (∀ i j, ‖A i j‖ ≤ 1) → rPartite r A →
        schattenNorm p A ≤ schattenNorm p (turanMatrix n r) ∧
          (schattenNorm p A = schattenNorm p (turanMatrix n r) ↔ isTuranModulus r A)

import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog
import Mathlib.Data.Nat.Choose.Basic
import Mathlib.Data.List.Sublists
import Mathlib.Data.Fintype.Pi

open scoped BigOperators

/-- Number of index masks that project the input word y onto x. -/
def deletionEmbeddingCount {m n : ℕ} (x : Fin m → Bool) (y : Fin n → Bool) : ℕ :=
  ((List.ofFn y).sublists.filter (fun s => s = List.ofFn x)).length

/-- The posterior Shannon entropy in bits (equations (1)–(3)). -/
noncomputable def deletionEntropyBits (n : ℕ) {m : ℕ} (x : Fin m → Bool) : ℝ :=
  (∑ y : Fin n → Bool,
    Real.negMulLog ((deletionEmbeddingCount x y : ℝ) /
      ((Nat.choose n m * 2 ^ (n - m) : ℕ) : ℝ))) / Real.log 2

/-- The positional autocorrelation coefficient κ² (equation (11)). -/
def deletionKappa2 {m : ℕ} (x : Fin m → Bool) : ℕ :=
  ∑ r : Fin m, ∑ s : Fin m,
    if x r = x s then
      Nat.choose (r.val + s.val) r.val *
        Nat.choose (2 * m - 2 - r.val - s.val) (m - 1 - r.val)
    else 0

/-- The finite-length inverse ordering proposed in Section V. -/
def wishpool_target_prop : Prop :=
  ∀ m n : ℕ, 1 ≤ m → m < n →
    ∀ u v : Fin m → Bool,
      deletionKappa2 v < deletionKappa2 u →
        deletionEntropyBits n u ≤ deletionEntropyBits n v

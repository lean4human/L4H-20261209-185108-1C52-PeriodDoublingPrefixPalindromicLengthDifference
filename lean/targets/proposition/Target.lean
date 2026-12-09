import Mathlib

/-- The period-doubling substitution, with `false` for a and `true` for b. -/
def periodDoublingSubstitution (b : Bool) : List Bool := [false, !b]

/-- Iterate a substitution, extending it to a finite word by concatenation. -/
def periodDoublingIterate {A : Type*} (substitution : A → List A) :
    ℕ → List A → List A
  | 0, word => word
  | n + 1, word => (periodDoublingIterate substitution n word).flatMap substitution

/-- The zero-based letters of the fixed point beginning with a. -/
def periodDoublingLetter (n : ℕ) : Bool :=
  (periodDoublingIterate periodDoublingSubstitution (n + 1) [false])[n]?.getD false

/-- The finite word `w` admits a factorization into `k` nonempty palindromes. -/
def periodDoublingPalFactors {A : Type*} (w : List A) (k : ℕ) : Prop :=
  ∃ pieces : List (List A), pieces.flatten = w ∧ pieces.length = k ∧
    ∀ p ∈ pieces, p ≠ [] ∧ List.Palindrome p

/-- The minimum number of nonempty palindrome factors of `w`. -/
noncomputable def periodDoublingPalLength {A : Type*} (w : List A) : ℕ := by
  classical
  have existsFactorization : ∃ k, periodDoublingPalFactors w k := by
    refine ⟨w.length, w.map (fun a => [a]), ?_, by simp, ?_⟩
    · induction w with
      | nil => rfl
      | cons a w ih => simpa using congrArg (List.cons a) ih
    · intro p hp
      obtain ⟨a, _, rfl⟩ := List.mem_map.mp hp
      exact ⟨by simp, List.Palindrome.singleton a⟩
  exact Nat.find existsFactorization

/-- The set of infinite subsequences obtained from all binary-kernel addresses. -/
def periodDoublingTwoKernel {A : Type*} (f : ℕ → A) : Set (ℕ → A) :=
  {g | ∃ e r : ℕ, r < 2 ^ e ∧ g = fun n => f (2 ^ e * n + r)}

/-- Frid–Laborde–Peltomäki, Conjecture 17, in its binary-kernel form. -/
def wishpool_target_prop : Prop :=
  let P : ℕ → ℕ := fun n =>
    periodDoublingPalLength (List.ofFn (fun i : Fin n => periodDoublingLetter i))
  ¬ (periodDoublingTwoKernel (fun n => (P (n + 1) : ℤ) - (P n : ℤ))).Finite

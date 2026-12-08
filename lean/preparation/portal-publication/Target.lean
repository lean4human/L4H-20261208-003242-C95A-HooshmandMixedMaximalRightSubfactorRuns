import Mathlib.Algebra.Group.Pointwise.Set.Basic
import Mathlib.Basic.Finite.Defs

open scoped Pointwise

/-- Every new choice avoids the right translates from all earlier choices. -/
def HooshmandProblem214b.Greedy {G : Type*} [Group G] {ι : Type*} [LT ι]
    (A : Set G) (run : ι → G) : Prop :=
  ∀ ⦃i j : ι⦄, i < j → run j ∉ (A⁻¹ * A) * {run i}

/-- The right translates of the left difference set by the choices cover the group. -/
def HooshmandProblem214b.Covers {G : Type*} [Group G] {ι : Type*}
    (A : Set G) (run : ι → G) : Prop :=
  ∀ x : G, ∃ i : ι, x ∈ (A⁻¹ * A) * {run i}

/-- The finite run stops at its first covering index, counting from zero. -/
def HooshmandProblem214b.FiniteRun {G : Type*} [Group G]
    (A : Set G) (N : ℕ) (run : Fin (N + 1) → G) : Prop :=
  HooshmandProblem214b.Greedy A run ∧ HooshmandProblem214b.Covers A run ∧
    ∀ n : Fin (N + 1), n.val < N →
      ∃ x : G, ∀ i ≤ n, x ∉ (A⁻¹ * A) * {run i}

/-- An infinite run is legal and no finite prefix covers the group. -/
def HooshmandProblem214b.InfiniteRun {G : Type*} [Group G]
    (A : Set G) (run : ℕ → G) : Prop :=
  HooshmandProblem214b.Greedy A run ∧
    ∀ n : ℕ, ∃ x : G, ∀ i ≤ n, x ∉ (A⁻¹ * A) * {run i}

/-- Hooshmand, Problem 2.14(b). The covering infinite run also answers the ordinary
infinite-run version of the question. -/
def wishpool_target_prop : Prop :=
  ∃ (G : Type), Exists (fun [_groupInstance : Group G] =>
    Infinite G ∧
    ∃ A : Set G, A.Nonempty ∧
      (∃ N : ℕ, ∃ finiteRun : Fin (N + 1) → G,
        HooshmandProblem214b.FiniteRun A N finiteRun) ∧
      (∃ infiniteRun : ℕ → G,
        HooshmandProblem214b.InfiniteRun A infiniteRun ∧
        HooshmandProblem214b.Covers A infiniteRun))

-- trureturing-ref: 5946c2135a8058501e3e5253290a7f766ae1443c
import Target
import D5.S3.Arith.Additive.HooshmandProblem214b

/-- Use the stronger upstream infinite witness in the frozen target's order. -/
private theorem infiniteRunOfUpstream {G : Type*} [Group G] {A : Set G} {run : ℕ → G}
    (h : D5.S3.Arith.Additive.HooshmandProblem214b.InfiniteMaximalRSFA A run) :
    HooshmandProblem214b.InfiniteRun A run ∧ HooshmandProblem214b.Covers A run := by
  obtain ⟨_, greedy, covers, prefixes⟩ := h
  exact ⟨⟨greedy, prefixes⟩, covers⟩

theorem wishpool_solution : wishpool_target_prop := by
  obtain ⟨G, group, infinite, _, A, nonempty, ⟨finiteRun, finite⟩, ⟨infiniteRun, maximal⟩⟩ :=
    D5.S3.Arith.Additive.HooshmandProblem214b.result
  exact ⟨G, group, infinite, A, nonempty, ⟨1, finiteRun, finite⟩,
    ⟨infiniteRun, infiniteRunOfUpstream maximal⟩⟩

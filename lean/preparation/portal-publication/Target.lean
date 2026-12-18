import Mathlib

open scoped BigOperators

/-- Each vertex receives nonnegative weights over the palette with total weight one. -/
def GoddardXu.isFractionalColoring {m a k : ℕ}
    (f : Fin m × Fin a → Fin k → ℝ) : Prop :=
  (∀ v j, 0 ≤ f v j) ∧ ∀ v, ∑ j, f v j = 1

/-- The overlap of a vertex with its neighbors, summed over the palette. -/
noncomputable def GoddardXu.vertexDefect {m a k : ℕ}
    (f : Fin m × Fin a → Fin k → ℝ) (v : Fin m × Fin a) : ℝ :=
  ∑ w ∈ (SimpleGraph.completeEquipartiteGraph m a).neighborFinset v,
    ∑ j, min (f v j) (f w j)

/-- The proposed value `(⌈m / k⌉ - 1) * a` for positive `m` and `k`. -/
noncomputable def GoddardXu.conjecturedDefect (m a k : ℕ) : ℝ :=
  ((((m + k - 1) / k - 1) * a : ℕ) : ℝ)

/-- Goddard–Xu, arXiv:1702.01442v2, Conjecture 2.
The two clauses give a coloring at the proposed bound and a lower bound for every coloring. -/
def wishpool_target_prop : Prop :=
  ∀ (m a k : ℕ), 0 < m → 0 < a → 0 < k →
    (∃ f : Fin m × Fin a → Fin k → ℝ,
      GoddardXu.isFractionalColoring f ∧
        ∀ v, GoddardXu.vertexDefect f v ≤ GoddardXu.conjecturedDefect m a k) ∧
    (∀ f : Fin m × Fin a → Fin k → ℝ,
      GoddardXu.isFractionalColoring f →
        ∃ v, GoddardXu.conjecturedDefect m a k ≤ GoddardXu.vertexDefect f v)

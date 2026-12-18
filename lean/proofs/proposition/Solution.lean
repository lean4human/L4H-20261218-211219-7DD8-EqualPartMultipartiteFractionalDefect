import Target

private noncomputable def f7DD8 : Fin 4 × Fin 2 → Fin 3 → ℝ
  | (0, _), 0 => 0
  | (0, _), 1 => 1
  | (0, _), 2 => 0
  | (1, 0), 0 => 1
  | (1, 0), 1 => 0
  | (1, 0), 2 => 0
  | (1, 1), 0 => 0
  | (1, 1), 1 => 0
  | (1, 1), 2 => 1
  | (2, _), 0 => 0
  | (2, _), 1 => 1 / 4
  | (2, _), 2 => 3 / 4
  | (3, _), 0 => 3 / 4
  | (3, _), 1 => 1 / 4
  | (3, _), 2 => 0

private lemma f7DD8_isFractionalColoring : GoddardXu.isFractionalColoring f7DD8 := by
  constructor
  · intro ⟨p, r⟩ j
    fin_cases p <;> fin_cases r <;> fin_cases j <;> norm_num [f7DD8]
  · intro ⟨p, r⟩
    fin_cases p <;> fin_cases r <;> norm_num [Fin.sum_univ_three, f7DD8]

private lemma f7DD8_defect_lt (v : Fin 4 × Fin 2) :
    GoddardXu.vertexDefect f7DD8 v < GoddardXu.conjecturedDefect 4 2 3 := by
  have hconj : GoddardXu.conjecturedDefect 4 2 3 = 2 := by
    norm_num [GoddardXu.conjecturedDefect]
  rw [hconj]
  rcases v with ⟨p, r⟩
  unfold GoddardXu.vertexDefect
  have hfilt : (SimpleGraph.completeEquipartiteGraph 4 2).neighborFinset (p, r) =
      Finset.filter (fun w => (SimpleGraph.completeEquipartiteGraph 4 2).Adj (p, r) w) Finset.univ := by
    ext w
    simp [SimpleGraph.mem_neighborFinset]
  rw [hfilt]
  fin_cases p <;> fin_cases r <;>
    simp [Finset.sum_filter, Fintype.sum_prod_type, Fin.sum_univ_four, Fin.sum_univ_two,
      Fin.sum_univ_three, SimpleGraph.completeEquipartiteGraph, f7DD8] <;>
    norm_num

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  have h2 := (h 4 2 3 (by decide) (by decide) (by decide)).2 f7DD8 f7DD8_isFractionalColoring
  rcases h2 with ⟨v, hv⟩
  exact not_lt_of_ge hv (f7DD8_defect_lt v)

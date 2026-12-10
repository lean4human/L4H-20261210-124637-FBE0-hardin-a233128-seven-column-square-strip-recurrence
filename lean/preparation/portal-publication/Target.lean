import Mathlib

private def hardinA233128Prior {height : ℕ} (f : Fin height → Fin 7 → Fin 6)
    (i : Fin height) (j : Fin 7) (colour : Fin 6) : Prop :=
  ∃ r k, (r < i ∨ r = i ∧ k < j) ∧ f r k = colour

-- The two flags record whether colours 1 and 2 were seen before this array.
private def hardinA233128Normal {height : ℕ} (seen : Bool × Bool)
    (f : Fin height → Fin 7 → Fin 6) : Prop :=
  ∀ i j,
    ((f i j = 2 ∨ f i j = 3 ∨ f i j = 4) →
      seen.1 = true ∨ hardinA233128Prior f i j 1) ∧
    (f i j = 3 → seen.2 = true ∨ hardinA233128Prior f i j 2)

private def hardinA233128Legal {height : ℕ} (A : Fin height × Fin 7 → Fin 6) : Prop :=
  (∃ i : Fin height, i.val = 0 ∧ A (i, 0) = 0) ∧
    (∀ (i : Fin height) (j : Fin 6),
      A (i, j.castSucc) ≠ A (i, j.succ) ∧
      (A (i, j.castSucc)).val + (A (i, j.succ)).val ≠ 5) ∧
    (∀ (i : Fin height) (hi : i.val + 1 < height) (j : Fin 7),
      A (i, j) ≠ A (⟨i.val + 1, hi⟩, j) ∧
      (A (i, j)).val + (A (⟨i.val + 1, hi⟩, j)).val ≠ 5) ∧
    hardinA233128Normal (false, false) (fun i j => A (i, j))

noncomputable def hardinA233128Count (height : ℕ) : ℕ := by
  classical
  exact (Finset.univ.filter (fun A : Fin height × Fin 7 → Fin 6 =>
    hardinA233128Legal A)).card

-- The shift makes the smallest height on the right equal to 1.
def wishpool_target_prop : Prop :=
  ∀ n : ℕ,
    (hardinA233128Count (n + 15) : ℤ) =
      7168 * hardinA233128Count (n + 14)
      - 19070976 * hardinA233128Count (n + 13)
      + 26086473728 * hardinA233128Count (n + 12)
      - 21081846972416 * hardinA233128Count (n + 11)
      + 10809917287956480 * hardinA233128Count (n + 10)
      - 3649692508960587776 * hardinA233128Count (n + 9)
      + 824336623994081902592 * hardinA233128Count (n + 8)
      - 124561639357723747287040 * hardinA233128Count (n + 7)
      + 12414326720213201465638912 * hardinA233128Count (n + 6)
      - 792885332473813431379558400 * hardinA233128Count (n + 5)
      + 31062140009178282014900486144 * hardinA233128Count (n + 4)
      - 704387882353381376417601683456 * hardinA233128Count (n + 3)
      + 8398185226512019784915658735616 * hardinA233128Count (n + 2)
      - 40564819207303340847894502572032 * hardinA233128Count (n + 1)

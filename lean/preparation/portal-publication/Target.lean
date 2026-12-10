import Mathlib

/-- Legal entries on consecutive positions within a row. -/
def Hardin233156.rowLegal {k : ℕ} (r : Fin k → Fin 3) : Prop :=
  ∀ (j : Fin k) (h : j.val + 1 < k),
    (r j).val + (r ⟨j.val + 1, h⟩).val ≠ 2

/-- Legal entries along the antidiagonal bonds between consecutive rows. -/
def Hardin233156.compatible {k : ℕ} (r s : Fin k → Fin 3) : Prop :=
  ∀ (j : Fin k) (h : j.val + 1 < k),
    (r ⟨j.val + 1, h⟩).val + (s j).val ≠ 2

private instance hardin233156DecidableRowLegal {k : ℕ} (r : Fin k → Fin 3) :
    Decidable (Hardin233156.rowLegal r) :=
  inferInstanceAs (Decidable (∀ _ _, _))

private instance hardin233156DecidableCompatible {k : ℕ} (r s : Fin k → Fin 3) :
    Decidable (Hardin233156.compatible r s) :=
  inferInstanceAs (Decidable (∀ _ _, _))

def Hardin233156.legal {k n : ℕ} (f : Fin n × Fin k → Fin 3) : Prop :=
  (∀ i, Hardin233156.rowLegal (fun j => f (i, j))) ∧
  (∀ (i : Fin n) (h : i.val + 1 < n),
    Hardin233156.compatible (fun j => f (i, j)) (fun j => f (⟨i.val + 1, h⟩, j)))

private instance hardin233156DecidableLegal {k n : ℕ} (f : Fin n × Fin k → Fin 3) :
    Decidable (Hardin233156.legal f) :=
  inferInstanceAs (Decidable (_ ∧ _))

/-- Count all labelled three-row arrays of width k satisfying the two bond conditions. -/
def Hardin233156.count (k : ℕ) : ℕ :=
  (Finset.univ.filter (fun f : Fin 3 × Fin k → Fin 3 => Hardin233156.legal f)).card

/-- The index shift m = n + 5 gives exactly the widths m greater than four. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, (Hardin233156.count (n + 5) : ℤ) =
    5 * (Hardin233156.count (n + 4) : ℤ) - 2 * (Hardin233156.count (n + 3) : ℤ)

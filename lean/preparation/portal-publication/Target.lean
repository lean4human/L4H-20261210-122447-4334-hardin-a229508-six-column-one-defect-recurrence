import Mathlib

/-- Count equal-colour bonds specified by pairs of column indices. -/
private def hardin229508BondDefects {q k : ℕ} (edges : Finset (Fin k × Fin k))
    (r t : Fin k → Fin q) : ℕ :=
  (edges.filter fun e => r e.1 = t e.2).card

private def hardin229508TailDefects {q k : ℕ} (H V : Finset (Fin k × Fin k)) :
    (Fin k → Fin q) → List (Fin k → Fin q) → ℕ
  | _, [] => 0
  | r, t :: ts =>
    hardin229508BondDefects V r t + hardin229508BondDefects H t t +
      hardin229508TailDefects H V t ts

private def hardin229508Defects {q k : ℕ} (H V : Finset (Fin k × Fin k)) :
    List (Fin k → Fin q) → ℕ
  | [] => 0
  | r :: rs => hardin229508BondDefects H r r + hardin229508TailDefects H V r rs

/-- The upper and lower columns of each diagonal bond between successive rows. -/
private def hardin229508Between (k : ℕ) : Finset (Fin k × Fin k) :=
  Finset.univ.filter fun e => e.2.val = e.1.val + 1 ∨ e.1.val = e.2.val + 1

private def hardin229508Canonical {C : Type*} [LT C] {k : ℕ} (f : C → Fin k) : Prop :=
  ∀ i b, b < f i → ∃ j, j < i ∧ f j = b

private instance hardin229508CanonicalDecidable {n k : ℕ} :
    DecidablePred fun f : Fin n × Fin k → Fin 3 =>
      @hardin229508Canonical (Fin n × Fin k)
        (LinearOrder.lift' finProdFinEquiv finProdFinEquiv.injective).toLT 3 f :=
  fun _ => by unfold hardin229508Canonical; infer_instance

/-- Count six-column arrays with exactly one equal-colour diagonal bond.
The lifted order by finProdFinEquiv reads the cells row by row. -/
def hardin229508Count (n : ℕ) : ℕ :=
  (Finset.univ.filter fun f : Fin n × Fin 6 → Fin 3 =>
    hardin229508Defects ∅ (hardin229508Between 6) (List.ofFn fun i j => f (i, j)) = 1 ∧
    (@hardin229508Canonical (Fin n × Fin 6)
      (LinearOrder.lift' finProdFinEquiv finProdFinEquiv.injective).toLT 3 f)).card

/-- OEIS A229508, first FORMULA line, with index t + 14. -/
def wishpool_target_prop : Prop :=
  ∀ t : ℕ,
    (hardin229508Count (t + 14) : ℤ) =
      50 * hardin229508Count (t + 13) - 715 * hardin229508Count (t + 12)
      + 324 * hardin229508Count (t + 11) + 50175 * hardin229508Count (t + 10)
      - 180630 * hardin229508Count (t + 9) - 940491 * hardin229508Count (t + 8)
      + 4556250 * hardin229508Count (t + 7) + 2329155 * hardin229508Count (t + 6)
      - 27398736 * hardin229508Count (t + 5) + 13286025 * hardin229508Count (t + 4)
      + 47829690 * hardin229508Count (t + 3) - 43046721 * hardin229508Count (t + 2)

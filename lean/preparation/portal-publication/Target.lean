import Mathlib.Data.Set.Card
import Mathlib.Data.List.Range
import Mathlib.Data.List.GetD
import Mathlib.RingTheory.PowerSeries.Basic

/-- The entry at position `i` exceeds every earlier entry. -/
def ZhouYuArrow3213.IsLtrMax (p : List ℕ) (i : ℕ) : Prop :=
  ∀ j < i, p.getD j 0 < p.getD i 0

instance (p : List ℕ) (i : ℕ) : Decidable (ZhouYuArrow3213.IsLtrMax p i) := by
  unfold ZhouYuArrow3213.IsLtrMax
  infer_instance

/-- Cut before each left-to-right maximum and read each block as a cycle. -/
def ZhouYuArrow3213.hat (p : List ℕ) (x : ℕ) : ℕ :=
  let i := p.idxOf x
  if i + 1 < p.length ∧ ¬ ZhouYuArrow3213.IsLtrMax p (i + 1) then
    p.getD (i + 1) 0
  else
    p.getD (Nat.findGreatest (ZhouYuArrow3213.IsLtrMax p) i) 0

/-- Select `k` increasing values in `p`, with subsequence `ν` and inverse Foata arrows `H`. -/
def ZhouYuArrow3213.Contains (ν : List ℕ) (H : List (ℕ × ℕ)) (k : ℕ)
    (p : List ℕ) : Prop :=
  ∃ x : ℕ → ℕ,
    (∀ i, 1 ≤ i → i < k → x i < x (i + 1)) ∧
    (∀ i, 1 ≤ i → i ≤ k → x i ∈ p) ∧
    (ν.map x).Sublist p ∧
    ∀ bc ∈ H, ZhouYuArrow3213.hat p (x bc.1) = x bc.2

/-- The number of permutations of `[n]` avoiding `(32; 1 → 3)`. -/
noncomputable def ZhouYuArrow3213.count (n : ℕ) : ℕ :=
  ({p : List ℕ | p.Perm (List.range' 1 n) ∧
    ¬ ZhouYuArrow3213.Contains [3, 2] [(1, 3)] 3 p} : Set (List ℕ)).ncard

/-- The ordinary generating function of the avoidance counts. -/
noncomputable def ZhouYuArrow3213.series : PowerSeries ℤ :=
  PowerSeries.mk fun n => (ZhouYuArrow3213.count n : ℤ)

noncomputable def ZhouYuArrow3213.cubic (G : PowerSeries ℤ) : PowerSeries ℤ :=
  let X : PowerSeries ℤ := PowerSeries.X
  1 + (3 * X - 2) * G + (1 - X) * (1 - 2 * X) * G ^ 2 + X ^ 3 * G ^ 3

/-- The cubic enumeration of the class posed in Zhou and Yu, arXiv:2609.29392v1, §7. -/
def wishpool_target_prop : Prop :=
  ZhouYuArrow3213.cubic ZhouYuArrow3213.series = 0 ∧
    ∀ G : PowerSeries ℤ, PowerSeries.constantCoeff G = 1 →
      PowerSeries.coeff 1 G = 1 → ZhouYuArrow3213.cubic G = 0 →
        G = ZhouYuArrow3213.series

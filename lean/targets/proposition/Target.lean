import Mathlib.Data.List.GetD
import Mathlib.Data.Set.Card
import Mathlib.RingTheory.PowerSeries.Basic

open PowerSeries

/-- The image of a label in a one-line permutation of `[n]`. -/
def ArcherLaudone.image (p : List ℕ) (x : ℕ) : ℕ :=
  p.getD (x - 1) 0

/-- Read the cycle of `m` starting at `m`, stopping before the first return. -/
def ArcherLaudone.cycleFrom (p : List ℕ) (m : ℕ) : List ℕ :=
  m :: ((List.range p.length).map fun i => (ArcherLaudone.image p)^[i + 1] m).takeWhile (· ≠ m)

/-- Write each cycle from its largest label, in increasing order of those labels. -/
def ArcherLaudone.theta (p : List ℕ) : List ℕ :=
  ((List.range' 1 p.length).filter fun m =>
    decide (∀ y ∈ ArcherLaudone.cycleFrom p m, y ≤ m)).flatMap (ArcherLaudone.cycleFrom p)

/-- A classical occurrence is a subsequence of distinct values in the order of the pattern. -/
def ArcherLaudone.contains (σ p : List ℕ) : Prop :=
  ∃ x : ℕ → ℕ,
    (∀ i, 1 ≤ i → i < σ.length → x i < x (i + 1)) ∧
    (∀ i, 1 ≤ i → i ≤ σ.length → x i ∈ p) ∧
    (σ.map x).Sublist p

/-- Size-`n` avoiders fixed by the third iterate. -/
def ArcherLaudone.fixedAvoiders (n : ℕ) (σ : List ℕ) : Set (List ℕ) :=
  {p | p.Perm (List.range' 1 n) ∧
    ¬ ArcherLaudone.contains σ p ∧ (ArcherLaudone.theta^[3]) p = p}

/-- The ordinary generating series, including the empty permutation in degree zero. -/
noncomputable def ArcherLaudone.series (σ : List ℕ) : PowerSeries ℤ :=
  PowerSeries.mk fun n => ((ArcherLaudone.fixedAvoiders n σ).ncard : ℤ)

/-- Archer–Laudone Conjecture 5.6, the explicit formula for the third iterate. -/
def wishpool_target_prop : Prop :=
  ∀ σ ∈ ({[2, 3, 1], [3, 1, 2]} : Set (List ℕ)),
    ArcherLaudone.series σ * (1 - X - X ^ 2 - 2 * X ^ 3) = 1

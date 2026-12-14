import RoundedPrices

/-! Two certificates for the range of a finite table. A partition certifies adjacent intervals.
A histogram needs only lower bounds on the observed counts for distinct keys. -/
namespace EdenPrices

structure Slice where
  first : ℕ
  stop : ℕ
  lo : ℤ
  hi : ℤ

/-- Validate nonempty adjacent intervals [first,stop) and their declared bounds. -/
def cover (lo hi : ℤ) (n : ℕ) : ℕ → List Slice → Bool
  | start, [] => start == n
  | start, s :: rest =>
    decide (s.first = start ∧ start < s.stop ∧ s.stop ≤ n ∧
      lo ≤ s.lo ∧ s.lo ≤ s.hi ∧ s.hi ≤ hi) && cover lo hi n s.stop rest

def OnSlices {n : ℕ} (f : Fin n → ℤ) (slices : List Slice) : Prop :=
  ∀ s ∈ slices, ∀ i : Fin n, s.first ≤ i.val → i.val < s.stop → s.lo ≤ f i ∧ f i ≤ s.hi

theorem bounds_of_cover {lo hi : ℤ} {n start : ℕ} {slices : List Slice} {f : Fin n → ℤ}
    (checked : cover lo hi n start slices = true) (data : OnSlices f slices)
    (i : Fin n) (le : start ≤ i.val) : lo ≤ f i ∧ f i ≤ hi := by
  induction slices generalizing start with
  | nil =>
    simp [cover] at checked
    omega
  | cons s rest ih =>
    simp only [cover, Bool.and_eq_true, decide_eq_true_eq] at checked
    by_cases inside : i.val < s.stop
    · obtain ⟨hl,hu⟩ := data s (by simp) i (by omega) inside
      omega
    · exact ih checked.2 (fun t ht ↦ data t (List.mem_cons_of_mem _ ht)) (by omega)

variable {σ α : Type} [Fintype σ] [DecidableEq α]

/-- A key may account for up to the number of rows that actually carry it. -/
def CountsAtLeast (f : σ → α) (bins : List (α × ℕ)) : Prop :=
  ∀ p ∈ bins, p.2 ≤ (Finset.univ.filter (fun i ↦ f i = p.1)).card

def validBins (n : ℕ) (accept : α → Bool) (bins : List (α × ℕ)) : Bool :=
  decide (bins.map Prod.fst).Nodup && (bins.map Prod.snd).sum == n &&
    bins.all (fun p ↦ accept p.1)

theorem covered_card {f : σ → α} {bins : List (α × ℕ)}
    (distinct : (bins.map Prod.fst).Nodup) (data : CountsAtLeast f bins) :
    (bins.map Prod.snd).sum ≤
      (Finset.univ.filter (fun i ↦ f i ∈ bins.map Prod.fst)).card := by
  classical
  induction bins with
  | nil => simp
  | cons p rest ih =>
    simp only [List.map_cons, List.nodup_cons] at distinct
    have parts : (Finset.univ.filter (fun i ↦ f i ∈ (p :: rest).map Prod.fst)) =
        (Finset.univ.filter (fun i ↦ f i = p.1)) ∪
        (Finset.univ.filter (fun i ↦ f i ∈ rest.map Prod.fst)) := by
      ext i
      simp only [List.map_cons, List.mem_cons, Finset.mem_union, Finset.mem_filter,
        Finset.mem_univ, true_and]
    have disjoint : Disjoint (Finset.univ.filter (fun i ↦ f i = p.1))
        (Finset.univ.filter (fun i ↦ f i ∈ rest.map Prod.fst)) := by
      refine Finset.disjoint_left.mpr ?_
      intro i eq mem
      exact distinct.1 ((Finset.mem_filter.mp eq).2 ▸ (Finset.mem_filter.mp mem).2)
    rw [parts, Finset.card_union_of_disjoint disjoint, List.map_cons, List.sum_cons]
    exact Nat.add_le_add (data p (by simp))
      (ih distinct.2 (fun q hq ↦ data q (List.mem_cons_of_mem _ hq)))

theorem all_of_bins {f : σ → α} {bins : List (α × ℕ)} {accept : α → Bool}
    (checked : validBins (Fintype.card σ) accept bins = true)
    (data : CountsAtLeast f bins) (i : σ) : accept (f i) = true := by
  simp only [validBins, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq,
    List.all_eq_true] at checked
  have bound := covered_card checked.1.1 data
  rw [checked.1.2] at bound
  have all := Finset.eq_univ_of_card _ (le_antisymm (Finset.card_le_univ _) bound)
  have mem := (Finset.mem_filter.mp (all.symm ▸ Finset.mem_univ i :
    i ∈ Finset.univ.filter (fun j ↦ f j ∈ bins.map Prod.fst))).2
  obtain ⟨p,hp,e⟩ := List.mem_map.mp mem
  rw [← e]
  exact checked.2 p hp

end EdenPrices

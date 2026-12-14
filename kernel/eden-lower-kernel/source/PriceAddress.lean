import PriceSlices
import SparsePrices
import Final13

/-! Address arithmetic and per-key witnesses for the 13-row checker. -/
namespace EdenPrices

open EdenFinal EdenInternal

theorem counts_of_injections {σ α : Type} [Fintype σ] [DecidableEq α]
    {f : σ → α} {bins : List (α × ℕ)}
    (witnesses : ∀ p ∈ bins, ∃ rows : Fin p.2 → σ, Function.Injective rows ∧
      ∀ j, f (rows j) = p.1) : CountsAtLeast f bins := by
  intro p hp
  obtain ⟨rows, inj, value⟩ := witnesses p hp
  let fiber := Finset.univ.filter (fun i ↦ f i = p.1)
  let into : Fin p.2 → fiber :=
    fun j ↦ ⟨rows j, Finset.mem_filter.mpr ⟨Finset.mem_univ _, value j⟩⟩
  have one : Function.Injective into := fun _ _ e ↦ inj (congrArg Subtype.val e)
  simpa only [Fintype.card_fin, Fintype.card_coe] using Fintype.card_le_of_injective into one

def cell13 (word : Fin 13448351) (mask : Fin 8) : Cells :=
  ⟨8*word.val + mask.val, by omega⟩

def rank13 (i : Cells) : ℕ := key (i.val / 8) ⟨i.val % 8, by omega⟩

theorem cell_rank (word : Fin 13448351) (mask : Fin 8) :
    rank13 (cell13 word mask) = key word.val mask := by
  unfold rank13 cell13 key
  dsimp
  omega

theorem earlier13 (i j : Fin 13448351) (m n : Fin 8)
    (step : j.val < i.val ∨ (i.val = j.val ∧ m < n)) :
    rank13 (cell13 j n) < rank13 (cell13 i m) := by
  rw [cell_rank, cell_rank]
  exact key_decreases step

def oStart (word : Fin 2376500) (mask : Fin 8) : Starts13 :=
  ⟨8*word.val + mask.val, by omega⟩

def gStart (word : Fin 749793) (mask : Fin 8) : Starts13 :=
  ⟨8*(2376500+word.val) + mask.val, by omega⟩

theorem start_o (word : Fin 2376500) (mask : Fin 8) :
    start13 (oStart word mask) = cell13 ⟨10322058+word.val, by omega⟩ mask := by
  apply Fin.ext
  simp only [start13, oStart, cell13]
  omega

theorem start_g (word : Fin 749793) (mask : Fin 8) :
    start13 (gStart word mask) = cell13 ⟨12698558+word.val, by omega⟩ mask := by
  apply Fin.ext
  simp only [start13, gStart, cell13]
  omega

/-- All starts are checked by traversing all eight masks in O and G. -/
theorem starts_of_og {P : Starts13 → Prop}
    (ho : ∀ w m, P (oStart w m)) (hg : ∀ w m, P (gStart w m)) (s : Starts13) : P s := by
  let m : Fin 8 := ⟨s.val % 8, by omega⟩
  by_cases h : s.val / 8 < 2376500
  · have eq : oStart ⟨s.val/8, h⟩ m = s := by
      apply Fin.ext
      simp only [oStart, m]
      omega
    rw [← eq]
    exact ho _ _
  · have eq : gStart ⟨s.val/8 - 2376500, by omega⟩ m = s := by
      apply Fin.ext
      simp only [gStart, m]
      omega
    rw [← eq]
    exact hg _ _

end EdenPrices

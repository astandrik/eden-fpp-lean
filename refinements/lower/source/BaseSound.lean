import BaseBridge

/-! Comparison with the signed scanner. The sole rate parameter is matched
against the imported definition by reflexivity in each concrete build. -/

namespace EdenBaseFast
open EdenLower (Word Good riseAt firstTip lastTip atRim)
open EdenLower.IntScan (ITables good_rise good_east_step good_firstTip
  good_lastTip valid_iff vert)
open Quinn
open EdenLower.IntScan.Blocks (addrMSB wordMSB tableMSB Bases)

variable {k n : ℕ} {x : Word k} {rate : ℤ}

/-- This equality of formulae is discharged by reflexivity for the rate in IntegerCost. -/
def RateOK (r : ℤ) : Prop :=
  ∀ (g f R : ITables) (k : ℕ) (x : Word k),
    cost6 g f R k x (EdenLower.cut k) =
      (∑ j, EdenLower.IntScan.row g k x j) + f k x - r * g k x / 10000000 +
        carry6 R k x + 2 * vert g k x (atRim k) (EdenLower.cut k)

theorem read_ok (g : Data) (hk : k < 6) (hx : Good x) :
    pad6 (tableMSB g) k x = g k (addrMSB x) := pad_good6 _ hk hx

theorem digit_nat (hx : Good x) {j : ℕ} (hj : j < 6+k) :
    digit k (addrMSB x) j = EdenLower.digit x j := by
  rw [EdenLower.digit, dif_pos hj]
  exact digit_addr hx ⟨j, hj⟩

theorem lifted_ok (hx : Good x) (j : Fin (6+k)) (hj : x j = 0) :
    addrMSB (riseAt k x j 1) = lifted k (addrMSB x) - stride k j.val := by
  let y : Word k := fun i ↦ min (EdenLower.cut k) (x i + 1)
  have he : lifted k (addrMSB x) = addrMSB y := by
    apply encode_ok
    intro i
    rw [digit_addr hx i, cut_ok]
  have hp : 1 ≤ EdenLower.cut k := by unfold EdenLower.cut; split <;> decide
  have hy : y j = 1 := by simp [y, hj, min_eq_right hp]
  change addrMSB (Function.update y j 0) = _
  rw [edit_le _ _ (Nat.zero_le _), hy, he, Nat.sub_zero, one_mul]

theorem descent_ok (g : Data) (hx : Good x) (j : Fin (6+k)) (t m : ℕ) (hm : m ≤ x j) :
    descent g k (addrMSB x) (stride k j.val) (x j) (g k (addrMSB x)) t m =
      EdenLower.IntScan.Blocks.down (tableMSB g) x j t m := by
  induction m with
  | zero => rfl
  | succ m ih =>
    rw [descent, EdenLower.IntScan.Blocks.down, ih (by omega)]
    unfold tableMSB
    rw [edit_ok hx j m hm]

theorem descent_full (g : Data) (hk : k < 6) (hx : Good x) (j : Fin (6+k)) (t : ℕ) :
    descent g k (addrMSB x) (stride k j.val) (x j) (g k (addrMSB x)) t (x j) =
      vert (pad6 (tableMSB g)) k x j t := by
  rw [descent_ok g hx j t _ le_rfl]
  exact EdenLower.IntScan.Blocks.vertical_eq (tableMSB g) hk hx j t

theorem east_ok (g : Data) (hk : k < 6) (hx : Good x) (j : Fin (6+k)) :
    (if x j = 0 then
      (100 * g k (lifted k (addrMSB x) - stride k j.val) + 58) / 59 - g k (addrMSB x)
    else
      let delta := g k (addrMSB x - stride k j.val) - g k (addrMSB x)
      if x j = EdenLower.cut k then max 0 delta else delta) =
    EdenLower.IntScan.east (pad6 (tableMSB g)) k x j := by
  rw [EdenLower.IntScan.east, read_ok g hk hx]
  split
  next hj => rw [read_ok g hk (good_rise x j 1), lifted_ok hx j hj]
  next hj =>
    have hm : x j - 1 < x j := by omega
    rw [read_ok g hk (good_east_step x hx j hj), edit_ok hx j _ hm,
      show x j - (x j - 1) = 1 by omega, one_mul]

theorem row_ok (g : Data) (hk : k < 6) (hx : Good x) (j : Fin (6+k)) :
    row g k (addrMSB x) (lifted k (addrMSB x)) (g k (addrMSB x)) j.val =
      EdenLower.IntScan.row (pad6 (tableMSB g)) k x j := by
  unfold row EdenLower.IntScan.row
  dsimp only
  rw [digit_addr hx j, cut_ok, east_ok g hk hx j]
  congr 1
  · congr 1
    split
    next hj => rw [digit_nat hx (by omega : j.val+1 < 6+k), descent_full g hk hx j]
    next => rfl
  · split
    next hj => rw [digit_nat hx (by omega : j.val-1 < 6+k), descent_full g hk hx j]
    next => rfl

theorem sumRows_eq (g : Data) (k n up : ℕ) (v : ℤ) (len : ℕ) :
    sumRows g k n up v len = ∑ j ∈ Finset.range len, row g k n up v j := by
  induction len with
  | zero => simp [sumRows]
  | succ len ih => rw [sumRows, ih, Finset.sum_range_succ]

theorem sumRows_ok (g : Data) (hk : k < 6) (hx : Good x) :
    sumRows g k (addrMSB x) (lifted k (addrMSB x)) (g k (addrMSB x)) (6+k) =
      ∑ j, EdenLower.IntScan.row (pad6 (tableMSB g)) k x j := by
  rw [sumRows_eq, Finset.sum_range]
  exact Finset.sum_congr rfl (fun j _ ↦ row_ok g hk hx j)

theorem base_ok (hr : RateOK rate) (g f R : Data) (hk : k < 6) (hx : Good x) :
    base rate g f R k (addrMSB x) =
      cost6 (pad6 (tableMSB g)) (pad6 (tableMSB f)) (pad6 (tableMSB R)) k x (EdenLower.cut k) := by
  rw [base, hr, EdenLower.IntScan.Blocks.vert_cut _ hx, mul_zero, add_zero, carry6,
    read_ok g hk hx, read_ok f hk hx, read_ok R hk hx, sumRows_ok g hk hx]

theorem baseWord_ok (hr : RateOK rate) (g f R u : Data) (hk : k < 6) (hn : n < count k) :
    baseWord rate g f R u k n =
      EdenLower.IntScan.Blocks.baseWord (tableMSB g) (tableMSB f) (tableMSB R) (tableMSB u)
        k (wordMSB k n) := by
  rw [baseWord, EdenLower.IntScan.Blocks.baseWord, valid_ok hk hn]
  split
  next hv =>
    have hx := (valid_iff _).mp hv
    have he := EdenLower.IntScan.Blocks.addrMSB_wordMSB (k := k) (n := n) (by rwa [← count_ok])
    have h := base_ok hr g f R hk hx
    rw [he] at h
    apply Bool.eq_iff_iff.mpr
    rw [beq_iff_eq, decide_eq_true_eq, tableMSB, he, h]
  next => rfl

theorem first_ok (k : ℕ) : first k = addrMSB (firstTip k) := by
  apply encode_ok
  intro i
  rw [cut_ok]
  rfl

theorem last_ok (k : ℕ) : last k = addrMSB (lastTip k) := by
  apply encode_ok
  intro i
  rw [cut_ok]
  rfl

theorem tip_ok (hr : RateOK rate) (g f R : Data) (hk : k < 6) :
    tip rate g f R k =
      Quinn.tip6 (pad6 (tableMSB g)) (pad6 (tableMSB f)) (pad6 (tableMSB R)) k := by
  rw [tip, first_ok, last_ok, Quinn.tip6, base_ok hr g f R hk (good_firstTip k),
    read_ok g hk (good_lastTip k)]

theorem bases_ok (hr : RateOK rate) (g f R u : Data) (hk : k < 6)
    (test : ∀ i < count k, baseWord rate g f R u k i = true) :
    Bases (tableMSB g) (tableMSB f) (tableMSB R) (tableMSB u) k := by
  intro x hx
  have hn : addrMSB x < count k := by
    rw [count_ok]
    exact EdenLower.IntScan.Blocks.addrMSB_lt hx.1
  have he := (baseWord_ok hr g f R u hk hn).symm.trans (test _ hn)
  rw [EdenLower.IntScan.Blocks.wordMSB_addrMSB hx.1, EdenLower.IntScan.Blocks.baseWord,
    if_pos ((valid_iff _).mpr hx), decide_eq_true_eq] at he
  exact he

end EdenBaseFast

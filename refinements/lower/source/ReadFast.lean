import ReadPermute

/-! Equivalent lower-allocation implementation for regular reversals. -/
namespace EdenReads

theorem repeat_add (stride x n m : Nat) :
    repeatAt stride x (n+m) =
      repeatAt stride x n ||| (repeatAt stride x m <<< (80*stride*n)) := by
  induction n with
  | zero => simp [repeatAt]
  | succ n ih =>
    rw [Nat.succ_add,repeatAt,ih,repeatAt,Nat.shiftLeft_or_distrib,← Nat.shiftLeft_add,
      Nat.mul_succ,Nat.or_assoc]

def copies (stride x : Nat) : Nat → Nat → Nat
  | 0,n => repeatAt stride x n
  | r+1,n =>
    if n < 2 then repeatAt stride x n else
    let m := n / 2
    let a := copies stride x r m
    let b := a ||| (a <<< (80*stride*m))
    if n%2 = 0 then b else x ||| (b <<< (80*stride))

theorem copies_eq (stride x r n : Nat) : copies stride x r n = repeatAt stride x n := by
  induction r generalizing n with
  | zero => rfl
  | succ r ih =>
    rw [copies]
    split
    · rfl
    · dsimp only
      rw [ih,← repeat_add]
      split
      · congr 1; omega
      · rw [← repeatAt]
        congr 1
        omega

def powers (B stride x : Nat) : Nat → Nat
  | 0 => x
  | w+1 => copies (stride*B^w) (powers B stride x w) 4 B

theorem powers_eq (B stride x w : Nat) : powers B stride x w = repeatPower B stride x w := by
  induction w with
  | zero => rfl
  | succ w ih => rw [powers,copies_eq,ih,repeatPower]

def fastSwap (B w a b delta : Nat) : Hop :=
  let lo := B^a
  let hi := B^b
  let row := (1 <<< (80*lo))-1
  let inner := powers B (B*lo) row (b-a-1)
  let diagonal := copies (hi+lo) inner 4 (B-delta) <<< (80*(lo*delta))
  let outer := powers B (B*hi) diagonal (w-1-b)
  ⟨(hi-lo)*delta,outer,true⟩

def swaps (B w : Nat) : List Hop :=
  (List.range (w/2)).flatMap fun a ↦
    (List.range (B-1)).map fun d ↦ fastSwap B w a (w-1-a) (d+1)

theorem swaps_eq (B w : Nat) : swaps B w = revOps B w := by
  simp only [swaps,revOps,swapDigits,fastSwap,swapDiff,powers_eq,copies_eq]

def Hop.disjoint (s : Hop) := s.both && (s.mask &&& (s.mask <<< (80*s.d))) == 0

def Hop.exchange (s : Hop) (x : Nat) :=
  let z := (x ^^^ (x >>> (80*s.d))) &&& s.mask
  x ^^^ (z ||| (z <<< (80*s.d)))

theorem exchange_eq {s : Hop} (ok : s.disjoint = true) (x : Nat) : s.exchange x = s.step x := by
  simp only [Hop.disjoint,Bool.and_eq_true,beq_iff_eq] at ok
  apply Nat.eq_of_testBit_eq
  intro i
  have E := congrArg (fun z : Nat ↦ z.testBit i) ok.2
  simp only [Nat.testBit_and,Nat.testBit_shiftLeft,Nat.zero_testBit] at E
  simp only [Hop.exchange,Hop.step,choose,ok.1,if_true,Nat.testBit_and,Nat.testBit_xor,
    Nat.testBit_or,Nat.testBit_shiftLeft,Nat.testBit_shiftRight]
  by_cases h : i ≥ 80*s.d
  · rw [Nat.add_sub_of_le h]
    simp only [decide_eq_true h,Bool.true_and] at E ⊢
    revert E
    generalize x.testBit (i-80*s.d) = a
    generalize x.testBit i = b
    generalize x.testBit (80*s.d+i) = c
    generalize s.mask.testBit i = u
    generalize s.mask.testBit (i-80*s.d) = v
    cases a <;> cases b <;> cases c <;> cases u <;> cases v <;> decide
  · simp [h]

def applySwaps (xs : List Hop) (x : Nat) :=
  xs.foldl (fun z s ↦ s.exchange z) x

theorem applySwaps_eq {xs : List Hop} (ok : xs.all Hop.disjoint = true) (x : Nat) :
    applySwaps xs x = route xs x := by
  induction xs generalizing x with
  | nil => rfl
  | cons s xs ih =>
    rw [List.all_cons,Bool.and_eq_true] at ok
    change applySwaps xs (s.exchange x) = route xs (s.step x)
    rw [exchange_eq ok.1,ih ok.2]

def fastPerm (B w x : Nat) := trim (B^w) (applySwaps (swaps B w) x)
def disjTest (B w : Nat) := (swaps B w).all Hop.disjoint

theorem fastPerm_eq {B w : Nat} (ok : disjTest B w = true) (x : Nat) :
    fastPerm B w x = permute B w x := by
  rw [fastPerm,applySwaps_eq ok,swaps_eq]
  rfl

end EdenReads
#print axioms EdenReads.fastPerm_eq

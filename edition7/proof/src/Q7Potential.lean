import Q7Expected
import Q7Split

/-! Exact open-wall accounting. Prefixes for the left input are in
nearest-first order. Both exposed ends remain in the identity. -/
noncomputable section
open OAI.PlanarFPP EdenRect Finset
namespace EdenQuad.Phys
set_option autoImplicit false
set_option maxHeartbeats 5000000
set_option maxRecDepth 16000

variable {T L i : ℕ} {f : Field} {x y z : ℤ}
variable {G : Rule} {I J : Two} {E : Row → Two} {v η : ℝ}

theorem seg_eq (f : Field) (a : ℤ) (n : ℕ) :
    seg f a n = (List.range n).map (fun k : ℕ ↦ f (a + (k:ℤ))) := by
  unfold seg
  generalize List.range n = l
  induction l with
  | nil => rfl
  | cons i l ih =>
    change f (a + (i:ℤ)) :: _ = _
    rw [List.map_cons]
    exact congrArg (List.cons _) ih

theorem seg_nil (f : Field) (a : ℤ) : seg f a 0 = [] := rfl

theorem seg_cons (f : Field) (a : ℤ) (n : ℕ) :
    seg f a (n+1) = f a :: seg f (a+1) n := by
  rw [seg_eq,List.range_succ_eq_map,List.map_cons,List.map_map,seg_eq]
  simp only [Nat.cast_zero,add_zero]
  congr 1
  refine List.map_congr_left ?_
  intro k _
  simp only [Function.comp_apply, Nat.cast_succ]
  exact congrArg f (by omega)

theorem seg_snoc (f : Field) (a : ℤ) (n : ℕ) :
    seg f a (n+1) = seg f a n ++ [f (a+n)] := by
  simp only [seg_eq,List.range_succ,List.map_append,List.map_singleton]

theorem seg_add (f : Field) (a : ℤ) (m n : ℕ) :
    seg f a (m+n) = seg f a m ++ seg f (a+m) n := by
  simp only [seg_eq,List.range_add,List.map_append,List.map_map]
  congr 1
  refine List.map_congr_left ?_
  intro k _
  simp [Function.comp_apply,add_assoc]

theorem seg_update_of_out (f : Field) (a : ℤ) (n : ℕ) (r : Row)
    (ne : ∀ k : ℕ, k<n → a+k ≠ y) :
    seg (Function.update f y r) a n = seg f a n := by
  rw [seg_eq,seg_eq]
  apply List.map_congr_left
  intro k hk
  exact Function.update_of_ne (ne k (List.mem_range.mp hk)) _ _

def pos (T i : ℕ) := -(T:ℤ)+i

def west (T : ℕ) (f : Field) (i : ℕ) := seg f (-(T:ℤ)) i

def rest (T : ℕ) (f : Field) (i : ℕ) := seg f (pos T i) (2*T+1-i)

def potential (G : Rule) (T : ℕ) (f : Field) :=
  price G (seg f (-(T:ℤ)) (2*T+1))

theorem pos_succ (T i : ℕ) : pos T (i+1) = pos T i + 1 := by
  simp [pos,add_assoc]

theorem west_succ (T : ℕ) (f : Field) (i : ℕ) :
    west T f (i+1) = west T f i ++ [f (pos T i)] := seg_snoc ..

theorem rest_cons (f : Field) (hi : i ≤ 2*T) :
    rest T f i = f (pos T i) :: rest T f (i+1) := by
  unfold rest
  rw [show 2*T+1-i = (2*T+1-(i+1))+1 by omega,seg_cons,pos_succ]

theorem list_at (f : Field) (hi : i ≤ 2*T) :
    seg f (-(T:ℤ)) (2*T+1) = west T f i ++ f (pos T i) :: rest T f (i+1) := by
  rw [← rest_cons f hi]
  have h := seg_add f (-(T:ℤ)) i (2*T+1-i)
  rw [show i+(2*T+1-i) = 2*T+1 by omega] at h
  exact h

theorem list_set (f : Field) (hi : i ≤ 2*T) (k : Row) :
    seg (Function.update f (pos T i) k) (-(T:ℤ)) (2*T+1) =
      west T f i ++ k :: rest T f (i+1) := by
  rw [list_at _ hi,Function.update_self]
  unfold west rest
  rw [seg_update_of_out _ _ _ _ (by intro u h; unfold pos; omega),
      seg_update_of_out _ _ _ _ (by intro u _; unfold pos; omega)]

theorem gain_at (glue : Glue G I) (f : Field) (hi : i ≤ 2*T) (k : Row) :
    increment (potential G T) f (pos T i) k =
      both G (west T f i).reverse (rest T f (i+1)) (inc G I (f (pos T i)) k) := by
  unfold increment potential
  rw [list_set f hi,list_at f hi,gain glue]

def flow (G : Rule) (J : Two) (T : ℕ) (f : Field) (i : ℕ) :=
  both G (west T f i).reverse (rest T f i) J

def leftEdge (G : Rule) (E : Row → Two) (T : ℕ) (f : Field) (i : ℕ) :=
  both G (west T f i).reverse (rest T f (i+1)) (E (f (pos T i)))

def rightEdge (G : Rule) (E : Row → Two) (T : ℕ) (f : Field) (i : ℕ) :=
  both G (rest T f (i+1)) (west T f i).reverse (E (f (pos T i)))

theorem local_balance (glue : Glue G I) (ac : Accounting G I J E v)
    (f : Field) (hi : i ≤ 2*T) :
    leftEdge G E T f i + rightEdge G E T f i =
      4 * horizontal (potential G T) f (pos T i) -
      2 * (flow G J T f i - flow G J T f (i+1)) := by
  unfold leftEdge rightEdge flow horizontal increment potential
  rw [rest_cons f hi,west_succ,List.reverse_append,List.reverse_singleton,
    List.singleton_append,list_set f hi,list_at f hi]
  exact balance glue ac _ _ _

theorem local_pair (glue : Glue G I) (E : Row → Two) (f : Field) (hi : i < 2*T) :
    cut G I E T f i = leftEdge G E T f i + rightEdge G E T f (i+1) +
      4 * interior (potential G T) f (pos T i) := by
  let a := f (pos T i)
  let b := f (pos T (i+1))
  let l := (west T f i).reverse
  let r := rest T f (i+2)
  have split : rest T f (i+1) = b :: r := rest_cons f (by omega)
  have more : (west T f (i+1)).reverse = a :: l := by simp [west_succ,a,l]
  have first : leftEdge G E T f i = both G l (b :: r) (E a) := by
    rw [leftEdge,split]
  have second : rightEdge G E T f (i+1) = both G r (a :: l) (E b) := by
    rw [rightEdge,more]
  have right : rest T f (i+2) = seg f (pos T i + 2) (2*T-(i+1)) := by
    unfold rest pos
    congr 1 <;> omega
  have cc : cut G I E T f i = both G l r (contact G I E a b) := by
    unfold cut
    dsimp only [a,b,l,r]
    rw [right,pos_succ]
    rfl
  have inc1 : increment (potential G T) f (pos T i) =
      fun k ↦ both G l (b :: r) (inc G I a k) := by
    funext k
    rw [gain_at glue f (by omega),split]
  have inc2 : increment (potential G T) f (pos T (i+1)) =
      fun k ↦ both G r (a :: l) (inc G I b k) := by
    funext k
    rw [gain_at glue f (by omega),inc_swap glue,more]
  rw [cc,first,second,show contact G I E a b = fun x y ↦ part G I E a b x y + part G I E b a y x from rfl,both_add,flip G l r (part G I E b a),face,face,
    interior,← pos_succ,incoming,incoming,inc1,inc2]
  change _ = _ + 4 * (vertical a b _ + vertical b a _)
  ring

theorem account (n : ℕ) (l r h j c u : ℕ → ℝ) (q : ℝ)
    (first : j 0 = 2*q) (last : j (n+1) = 0)
    (split : ∀ i ≤ n, l i + r i = 4*h i - 2*(j i - j (i+1)))
    (join : ∀ i < n, c i = l i + r (i+1) + 4*u i) :
    4 * ((∑ i ∈ range (n+1), h i) + ∑ i ∈ range n, u i) =
      4*q + l n + r 0 + ∑ i ∈ range n, c i := by
  have a := sum_congr (s₁ := range (n+1)) rfl
    (fun i hi ↦ split i (Nat.lt_succ_iff.mp (mem_range.mp hi)))
  have b := sum_congr (s₁ := range n) rfl (fun i hi ↦ join i (mem_range.mp hi))
  rw [sum_add_distrib,sum_sub_distrib,← mul_sum,← mul_sum,sum_range_sub',
      first,last,sum_range_succ l,sum_range_succ' r] at a
  rw [sum_add_distrib,sum_add_distrib,← mul_sum] at b
  linarith only [a,b]

theorem identity (growth : Growth G) (glue : Glue G I) (ac : Accounting G I J E v)
    (T : ℕ) (f : Field) :
    4 * energy (potential G T) T f =
      4*v + leftEdge G E T f (2*T) + rightEdge G E T f 0 + Total G I E T f := by
  apply account (2*T) (leftEdge G E T f) (rightEdge G E T f)
    (fun i ↦ horizontal (potential G T) f (pos T i)) (flow G J T f)
    (cut G I E T f) (fun i ↦ interior (potential G T) f (pos T i)) v
  · rw [flow,rest_cons f (Nat.zero_le _)]
    exact leftCurrent growth ac _ _
  · rw [flow,west_succ,List.reverse_append,List.reverse_singleton,List.singleton_append,
        rest,Nat.sub_self,seg_nil]
    exact rightCurrent growth ac _ _
  · exact fun _ h ↦ local_balance glue ac f h
  · exact fun _ h ↦ local_pair glue E f h

theorem pos_valid (h : i ≤ 2*T) : inside T (pos T i) := by
  unfold pos inside
  omega

end EdenQuad.Phys
#print axioms EdenQuad.Phys.local_balance
#print axioms EdenQuad.Phys.local_pair
#print axioms EdenQuad.Phys.identity

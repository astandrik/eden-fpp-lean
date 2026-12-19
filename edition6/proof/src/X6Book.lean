import X6Image

/-! Kernel verification of all 828 catalogue polynomials in consecutive batches.
Every cache has a pointwise connection to the mathematical masses. -/
namespace Signed1184.Book
open Arithmetic1184 Poly Scan Finset
set_option autoImplicit false
set_option maxHeartbeats 0
set_option maxRecDepth 30000
set_option exponentiation.threshold 262144

def seeds : List (List (List Int)) := [[[0, 42019904598000000000000, 1334944956095000165440272, 16864145888019983577865133, 94301443860077507307821306, 329098318426467594772962139, 933109432690610237843847900, 2816122044193059966739116173, 7562665399708124699466616053, 9039879664976365247043847771, 9710133787066606765207959644, 9898027683576359450906222955, 9977324854740588633283582481, 9998665050504976264664706295, 9999957973267945379971830831, 10000000000000000000000000000, 10000000000000000000000000000], [0, 0, 270292009650051072, 1106253961719499255, 8301483007699637682714615, 49106684536065797362861285, 144545568188537769641377331, 338667177317690400794132032, 1337302522470129139627187100, 1647203686157901621228763633, 1803501126904593859901983179, 1841562001486149557310325455, 1844410899808494369021231674, 1846461645289222109611816675, 1846461648885140939406110401, 1846461647540456000000000000, 1846461647540456000000000000], [0, 0, -6856226736282947513, -2968136094494823251, -934342695636111751268182, -6817186260214759458670812, -6912347094166118428491531, -13870282268409694519000147, -50324437218874220496422772, -323786655747511086312486815, -442638711894546732703703595, -473966103851091633755260372, -485191585405015023644438394, -489644988232605090559283811, -489644995110965738152198085, -489644990172427000000000000, -489644990172427000000000000]],
 [[0, 42019904598000000000000, 1334944929665000165440272, 16864145890129983577865133, 72993733209999507307821306, 198292899754309594772962139, 560303822997148237843847900, 1924497335662289966739116173, 6020850682655926699466616053, 8506641615176061247043847771, 9516647339433914765207959644, 9888192510273771450906222955, 9979319396194832633283582481, 9998665049797602264664706295, 9999957972798733379971830831, 10000000000000000000000000000, 10000000000000000000000000000], [0, 0, -128871990349948928, 1468157961719499255, 11452382623131637682714615, 31069172500977797362861285, 79546708279107769641377331, 196851038936426400794132032, 949189759993701139627187100, 1505387547776637621228763633, 1738502266995163859901983179, 1823524489451061557310325455, 1847561799423926369021231674, 1846461645651126109611816675, 1846461648485976939406110401, 1846461647540456000000000000, 1846461647540456000000000000], [0, 0, -7619628736282947513, -1596758094494823251, -617477408408111751268182, -4640821627900759458670812, -7310089744492118428491531, -8732507754739694519000147, -53695248496770220496422772, -257437680583287086312486815, -450227110812280732703703595, -498077846456597633755260372, -492441054434701023644438394, -489644988698547090559283811, -489644995001701738152198085, -489644990172427000000000000, -489644990172427000000000000]],
 [[0, 42019904598000000000000, 1334944944908000165440272, 16864145583131983577865133, 86337378227908507307821306, 362131440330995594772962139, 1176750686467503237843847900, 3061444896641251966739116173, 6938555153536578699466616053, 8823249341232920247043847771, 9637868566959480765207959644, 9913662623086036450906222955, 9983135854670911633283582481, 9998665055055092264664706295, 9999957980095402379971830831, 10000000000000000000000000000, 10000000000000000000000000000], [0, 0, 234606009650051072, 588292961719499255, -997270729113362317285385, 3920314610262797362861285, 100663539857221769641377331, 367282570873394400794132032, 1138189924315071139627187100, 1584002278737774621228763633, 1770405082974389859901983179, 1835807792417076557310325455, 1846461647547052369021231674, 1846461647527241109611816675, 1846461647540455939406110401, 1846461647540456000000000000, 1846461647540456000000000000], [0, 0, -2354020736282947513, -3988622094494823251, -1604580434836111751268182, -8455422594313759458670812, -16614757522216118428491531, -33277658588957694519000147, -82210029796898220496422772, -312588431742782086312486815, -455936450456300732703703595, -488748393804100633755260372, -489644990302672023644438394, -489644990171751090559283811, -489644990172426738152198085, -489644990172427000000000000, -489644990172427000000000000]]]

def token (a c e : ℤ) :=
  ((seeds.getD a.toNat []).getD c.toNat []).getD (min 16 (e+8).toNat) 0

def validTokens : Bool :=
  channels.all fun a ↦ channels.all fun c ↦ (span (-18) 51).all fun e ↦
    token a c e == ext a c e

theorem valid_tokens : validTokens = true := by decide +kernel

theorem tok (a c e : ℤ) (ha : 0 ≤ a) (ha' : a < 3) (hc : 0 ≤ c) (hc' : c < 3)
    (hl : -18 ≤ e) (hr : e ≤ 32) : token a c e = ext a c e := by
  have H := valid_tokens
  simp only [validTokens, List.all_eq_true, beq_iff_eq] at H
  have mem (k : ℤ) (p : 0 ≤ k) (q : k < 3) : k ∈ channels := by
    unfold channels span
    exact List.mem_map.mpr ⟨k.toNat,List.mem_range.mpr (by omega),by omega⟩
  exact H a (mem a ha ha') c (mem c hc hc') e (List.mem_map.mpr
    ⟨(e+18).toNat,List.mem_range.mpr (by omega),by omega⟩)

def cached (a p i : ℤ) := token a (i%3) (i/3-p)

theorem cached_eq (a p i : ℤ) (ha : 0 ≤ a) (ha' : a < 3) (hp : -10 ≤ p)
    (hp' : p ≤ 15) (hi : -9 ≤ i) (hi' : i ≤ 68) :
    cached a p i = incoming p a i :=
  tok _ _ _ ha ha' (by omega) (by omega) (by omega) (by omega)

def dot : List ℤ → List ℤ → ℤ → ℤ
  | [],_,z => z
  | _::_,[],z => z
  | x::xs,y::ys,z => dot xs ys (z+x*y)

theorem dot_eq (idx row : List ℤ) (f : Vec) (z : ℤ) :
    dot row (idx.map f) z = (idx.zip row).foldl (fun s ij ↦ s + ij.2 * f ij.1) z := by
  induction idx generalizing row z with
  | nil => cases row <;> rfl
  | cons i xs ih =>
    cases row with
    | nil => rfl
    | cons a as => exact ih as (z+a*f i)

def sample (u : ℕ) (p a i : ℤ) :=
  if i < -9 then 0
  else if 21 ≤ i then if i%3=0 then b * cached a p i else 0
  else dot ((K u).getD (sites.idxOf i) []) (sites.map (cached a p)) 0

theorem sample_eq (u : ℕ) (p a i : ℤ) (ha : 0 ≤ a) (ha' : a < 3)
    (hp : -10 ≤ p) (hp' : p ≤ 15) (hi' : i ≤ 68) :
    sample u p a i = g u p a i := by
  unfold sample g site
  split
  · rfl
  · have e : sites.map (cached a p) = sites.map (incoming p a) := by
      apply List.map_congr_left
      intro j hj
      have c : sites.all (fun x ↦ decide (-9 ≤ x ∧ x ≤ 68)) = true := by decide +kernel
      have ok := of_decide_eq_true (List.all_eq_true.mp c j hj)
      exact cached_eq a p j ha ha' hp hp' ok.1 ok.2
    split
    · rename_i h
      rw [cached_eq a p i ha ha' hp hp' (by omega) hi']
    · rw [e,dot_eq]
      rfl

def joint (f : Vec) (k : ℕ) (h : Bool) :=
  let m : ℤ := ((k/3:ℕ):ℤ)-3
  let a : ℤ := ((k%3:ℕ):ℤ)
  let val := mass a (f (3*m)-f (3*(m-1))) (f (3*m+1)) (f (3*m+2))
  (val.toNat + (if h then 2^143-1 else 0)) >>> 143

def basis (i : ℕ) := sample (shape (13+i)) (threshold (13+i)) (mark (13+i))

theorem joint_eq (up : Bool) (k t : ℕ) (hk : k < 78) :
    (joint (basis t) k up : ℤ) = if up then high t k else low t k := by
  have eq (j : ℤ) (hj : j ≤ 68) :
      basis t j = g (shape (13+t)) (threshold (13+t)) (mark (13+t)) j :=
    sample_eq _ _ _ _ (mark_range _).1 (mark_range _).2 (threshold_range _).1
      (threshold_range _).2 hj
  let m : ℤ := ((k/3:ℕ):ℤ)-3
  have hs : joint (basis t) k up =
      ((row t k).toNat + (if up then 2^143-1 else 0)) >>> 143 := by
    simp only [joint]
    rw [eq (3*m) (by unfold m;omega),eq (3*(m-1)) (by unfold m;omega),
      eq (3*m+1) (by unfold m;omega),eq (3*m+2) (by unfold m;omega)]
    rfl
  rw [hs,Nat.shiftRight_eq_div_pow]
  have hn := (row_range t k hk).1
  cases up <;> unfold high low unit <;> simp <;> omega

def piece (start n a : ℕ) (up : Bool) : ℤ :=
  encode 23680 n fun i ↦
    encode 160 26 fun k ↦ (joint (basis (start+i)) (3*(25-k)+a) up : ℤ)

theorem piece_eq (start n a : ℕ) (up : Bool) (ha : a < 3) :
    piece start n a up = bank (phase up a start) n := by
  rw [piece,encode_eq,bank]
  refine sum_congr rfl fun i _ ↦ ?_
  apply congrArg₂ (· * ·)
  · rw [encode_eq]
    refine sum_bij' (fun k _ ↦ 25-k) (fun k _ ↦ 25-k) ?_ ?_ ?_ ?_ ?_
    · intro k hk; simp only [mem_range] at *; omega
    · intro k hk; simp only [mem_range] at *; omega
    · intro k hk; simp only [mem_range] at *; omega
    · intro k hk; simp only [mem_range] at *; omega
    · intro k hk
      have h := mem_range.mp hk
      dsimp
      rw [show 25-(25-k) = k by omega]
      rw [joint_eq up (3*(25-k)+a) (start+i) (by omega)]
      rfl
  · rw [show (23680:ℕ)=160*148 by decide,pow_mul]
    unfold radix
    rw [pow_mul]

structure Leaf where
  l₀ : ℤ
  l₁ : ℤ
  l₂ : ℤ
  h₀ : ℤ
  h₁ : ℤ
  h₂ : ℤ
  deriving DecidableEq

def make (start n : ℕ) : Leaf :=
  ⟨piece start n 0 false,piece start n 1 false,piece start n 2 false,
   piece start n 0 true,piece start n 1 true,piece start n 2 true⟩
def Leaf.ink (x : Leaf) : Ink :=
  ⟨fun u c ↦ if u then (if c = 0 then x.h₀ else if c = 1 then x.h₁ else x.h₂)
    else (if c = 0 then x.l₀ else if c = 1 then x.l₁ else x.l₂)⟩

theorem leaf_eq {start n : ℕ} {x : Leaf} (ok : make start n = x) : Valid start n x.ink := by
  subst x
  intro u a ha
  rcases show a = 0 ∨ a = 1 ∨ a = 2 by omega with rfl | rfl | rfl
  all_goals cases u <;> exact piece_eq _ _ _ _ (by decide)

def append (A B : Ink) (n : ℕ) : Ink :=
  ⟨fun u c ↦ A.data u c + (B.data u c <<< (23680*n))⟩

theorem valid_append {a n m : ℕ} {X Y : Ink}
    (hx : Valid a n X) (hy : Valid (a+n) m Y) : Valid a (n+m) (append X Y n) := by
  intro u c hc
  change X.data u c + (Y.data u c <<< (23680*n)) = _
  rw [hx u c hc,hy u c hc,Int.shiftLeft_eq]
  unfold bank
  rw [sum_range_add,sum_mul]
  congr 1
  refine sum_congr rfl fun i _ ↦ ?_
  rw [show 23680*n = 160*(148*n) by omega,pow_mul 2,
      Nat.mul_add 148,pow_add,mul_assoc,mul_comm (radix ^ (148 * i))]
  simp only [phase,← Nat.add_assoc]
  rfl

end Signed1184.Book
#print axioms Signed1184.Book.valid_tokens
#print axioms Signed1184.Book.sample_eq
#print axioms Signed1184.Book.joint_eq
#print axioms Signed1184.Book.piece_eq
#print axioms Signed1184.Book.leaf_eq
#print axioms Signed1184.Book.valid_append

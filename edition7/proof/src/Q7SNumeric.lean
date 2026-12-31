import Std

/-! A small computational interface for the lower comparison.
Inputs are all ordinary natural numbers. The mathematical checks are carried
out after importing this interface. -/
namespace EdenSeven
set_option autoImplicit false
set_option maxRecDepth 60000
set_option exponentiation.threshold 30000000

abbrev Four := Fin 4 → Int
abbrev Atlas := Fin 4 → Nat
def quad {α : Type} (a b c d : α) (s : Fin 4) : α :=
  if s.val < 2 then (if s.val=0 then a else b) else if s.val=2 then c else d

def node (x n y : Nat) := x + (y <<< (256*n))
def pack (shift : Nat) : List Nat → Nat
  | [] => 0
  | x :: xs => x + (pack shift xs <<< shift)

def put (bits : Nat) (v : List Nat) := pack bits v
def span (w a n : Nat) := ((a <<< (w*n))-a) / ((1 <<< w)-1)
def nLanes : Nat := 154*416
def ones : Nat := span 256 1 nLanes
def bias : Nat := span 256 (1 <<< 255) nLanes
def unit : Int := 2^94
def field (w x i : Nat) := (x >>> (w*i)) % 2^w
def select (bits n x : Nat) := x &&& span 256 (2^bits-1) n
def screen (mask : Nat) (p : Int) := ((p+bias).toNat &&& mask) == mask
def measure (b x : Four) : Int :=
  (b 0*x 0+b 1*x 1)+(b 2*x 2+b 3*x 3)

def panel (d : Nat) (b : Int) (x : Atlas) : Four := fun c ↦
  (((x c % 2^256 : Nat):Int) - b) * (span 256 1 (39-d) : Int) +
  (((x c:Int) - b * (span 256 1 (69+d) : Int)) <<< (256*(39-d)))

def price (g : Int) (b u : Four) : Nat :=
  select 97 nLanes ((unit*g+measure b u+bias).toNat >>> 94)

structure Chart where
  bank : Four
  head : Int
  high : Int

structure Cut where
  row : Atlas
  a : Nat
  b : Nat
  sel : Nat

def caps (d : Nat) (r : Cut) : Atlas := fun c ↦ select 96 (69+d) (r.row c)
def small (r : Cut) : Int := r.a % 2^95
def big (r : Cut) : Int := r.b % 2^95
def marks (r : Cut) : Int := r.sel &&& ones
def col (d : Nat) (r : Cut) (i : Nat) : Int :=
  (field 256 (caps d r ⟨i%4,by omega⟩) (i/4) : Int) - 2^95

def combine (rs : List Cut) (f : Cut → Int) : Int :=
  (rs.map fun r ↦ f r * marks r).sum

def against (b : Chart) (priceL : Nat) (d : Nat) (r : Cut) : Int :=
  small r * b.high + big r * (priceL:Int) - measure b.bank (panel d (2^95) (caps d r))

def allow (b : Chart) (priceR : Nat) (rs : List Cut) (mask : Nat) : Bool :=
  screen mask ((priceR:Int)-combine rs small) && screen mask (b.high-combine rs big)

def column (b : Chart) (d : Nat) (rs : List Cut) (i : Nat) (x : Atlas) : Int :=
  unit * (100000*(ones:Int)+combine rs (fun r ↦ col d r i)) -
    measure b.bank (panel 0 (2^95) x)

def checkLeft (b : Chart) (p d mask : Nat) (rs : List Cut) : Bool :=
  rs.all fun r ↦ screen mask (against b p d r)

def checkRight (b : Chart) (d mask : Nat) (rs : List Cut)
    (start : Nat) (inputs : List Atlas) : Bool :=
  (inputs.zipIdx start).all fun v ↦ screen mask (column b d rs v.2 v.1)

end EdenSeven

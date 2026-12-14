import WideFields
import WideOps

/-! Parallel checks over 640-bit words. Bits 0..77 of each group describe
a single target in the old frame. A zero target requires zero rates. -/
namespace WideGeo

abbrev item (x i : Nat) := Wide.Width.lane 639 x i
abbrev rep (n x : Nat) := Wide.Width.splat 639 n x
abbrev m65 : Nat := 36893488147419103231
abbrev m78 : Nat := 2^78-1
abbrev m640 : Nat := 2^640-1

def fields (n x pos width : Nat) := (x >>> pos) &&& rep n (2^width-1)
def core (n s : Nat) := fields n s 24 65
def special (n s j : Nat) := fields n s (89+65*j) 65

/-- All four masks of one word, with fifteen bits between consecutive masks. -/
def pack (n s : Nat) :=
  core n s ||| (special n s 0 <<< 80) ||| (special n s 1 <<< 160) ||| (special n s 2 <<< 240)

def mux (n g p x y : Nat) :=
  y ^^^ ((x ^^^ y) &&& (m640 * fields n g p 1))

/-- For inputs smaller than 2^78, lane-wise nonzero indicators, at each low bit. -/
def hit (n x : Nat) := fields n (x + rep n (2^79-1)) 79 1

def exchange (n x k mask : Nat) :=
  let keys := Wide.splat (8*n) mask
  ((x &&& keys) <<< k) ||| ((x >>> k) &&& keys)

def reflect (n x : Nat) :=
  let a := exchange n x 1 12296327999322933930
  let b := exchange n a 2 7377796799593760358
  exchange n b 8 135124483509043230 ||| (b &&& Wide.splat (8*n) 2161991736144691680) |||
    (x &&& Wide.splat (8*n) 4504149450301441)

/-- Mask before the left shift and after the right shift to isolate each 13-bit row. -/
def roll (n x k : Nat) :=
  let low := ((1 <<< k) - 1) * 4504149450301441
  let high := m65 - low
  ((x &&& Wide.splat (8*n) (high >>> k)) <<< k) |||
    ((x >>> (13-k)) &&& Wide.splat (8*n) low)

/-- Simultaneous alignment of the four masks. Every group has its own frame. -/
def align (n g x : Nat) :=
  let a := mux n g 82 (reflect n x) x
  let b := mux n g 78 (roll n a 1) a
  let c := mux n g 79 (roll n b 2) b
  let d := mux n g 80 (roll n c 4) c
  mux n g 81 (roll n d 8) d

def need (n g t : Nat) :=
  let x := align n g (pack n t)
  mux n g 83 x ((x &&& Wide.splat (8*n) m65) <<< 13)

/-- For tag j, zero is unused, one selects the base including the arrival,
and the three copy codes select the shifted extra masks. -/
def allow (n g j common a b c : Nat) :=
  let p := 84+3*j
  mux n g (p+2) c (mux n g (p+1) (mux n g p b a) (mux n g p common (rep n m78)))

def support (n s t g : Nat) :=
  let v := fields n g 0 78
  let common := (core n s <<< 13) ||| v
  let a := special n s 0 <<< 13
  let b := special n s 1 <<< 13
  let c := special n s 2 <<< 13
  let supplied := common ||| (allow n g 0 common a b c <<< 80) |||
    (allow n g 1 common a b c <<< 160) ||| (allow n g 2 common a b c <<< 240)
  let request := need n g t &&& (m640 * hit n v)
  ((request &&& supplied) == request)

def east (n g : Nat) := fields n g 0 65
def west (n g : Nat) := fields n g 26 52
def north (n g : Nat) := roll n (fields n g 13 65) 12
def south (n g : Nat) := roll n (fields n g 13 65) 1

def ordinaryVec (n s g : Nat) :=
  let x := core n s
  hit n (east n g &&& x) + hit n (west n g &&& x) +
    hit n (north n g &&& x) + hit n (south n g &&& x)

def extraVec (n s g : Nat) :=
  let arms := east n g ||| west n g ||| north n g ||| south n g
  hit n (special n s 0 &&& arms) + 2 * hit n (special n s 1 &&& arms) +
    4 * hit n (special n s 2 &&& arms)

def distinct (n s : Nat) :=
  let x := core n s
  let a := special n s 0
  let b := special n s 1
  let c := special n s 2
  ((x &&& (a ||| b ||| c)) ||| (a &&& (b ||| c)) ||| (b &&& c)) == 0

def leader (n s : Nat) := hit n (fields n s 24 13) == Wide.Width.ones 639 n

/-- Seed has no transverse displacement. -/
def flat (s : Nat) := (base s &&& 4504149450301441) == base s

/-- Excludes more than one target in the same lane. -/
def single (n g : Nat) :=
  let v := fields n g 0 78
  (v &&& (v + rep n (2^79-1))) == 0

def check (n src dst group : Nat) : Bool :=
  single n group && distinct n src &&
  (hit n (fields n group 0 13) == fields n group 83 1) &&
  (ordinaryVec n src group == fields n group 95 3) &&
  (extraVec n src group == fields n group 98 3) &&
  support n src dst group

end WideGeo

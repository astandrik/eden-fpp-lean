import UpperTable

/-! Compact finite labels and fast natural-number projection for three 13-bit lanes.
The kernel test uses only arithmetic, bit operations, comparisons and Boolean logic. -/
open EdenUpper OAI.PlanarFPP
namespace EdenBits

def label (i : ℕ) : Label := (⟨i/13%5, Nat.mod_lt _ (by decide)⟩,↑(i%13))

def sites (s : ℕ) : Finset Label :=
  ((Finset.range 39).filter fun i ↦ s.testBit i).image label

def direction (i : ℕ) : Step :=
  match i with
  | 0 => .east
  | 1 => .west
  | 2 => .north
  | _ => .south

def slot (a : ℕ) : Slot := ⟨label (a/4),direction (a%4)⟩

def frame (v : ℕ) : Frame := ⟨↑(v%13),decide (13 ≤ v)⟩

def present (s a : ℕ) : Bool := ((s >>> (a/4)) % 2 == 1)
def leader (s : ℕ) : Bool := (s % 8192 != 0)
def flat (s : ℕ) : Bool := ((s &&& 67117057) == s)

/-- Swap the selected bits with those k places higher. Other bits are discarded. -/
def exchange (x k mask : ℕ) : ℕ := ((x &&& mask) <<< k) ||| ((x >>> k) &&& mask)

/-- Mirror all three rows simultaneously. In each lane keep bit 0 and reverse bits
1 to 12, by reversing each nibble then interchanging the outer two nibbles. -/
def reflect3 (x : ℕ) : ℕ :=
  let a := exchange x 1 183229565610
  let b := exchange a 2 109937739366
  exchange b 8 2013511710 ||| (b &&& 32216187360) ||| (x &&& 67117057)

/-- In each 13-bit lane the lowest k positions receive the wraparound part. -/
def rotate3 (x k : ℕ) : ℕ :=
  let low := ((1 <<< k) - 1) * 67117057
  let high := 549755813887 - low
  ((x <<< k) &&& high) ||| ((x >>> (13-k)) &&& low)

def aligned (t v : ℕ) : ℕ :=
  rotate3 (if 13 ≤ v then reflect3 t else t) (v%13)

/-- Bit in the enlarged source mask with one extra lane for the leading advance. -/
def arrival (a : ℕ) : ℕ :=
  let i := a / 4
  let k := (i / 13 % 5) * 13
  match a%4 with
  | 0 => k + i%13
  | 1 => k + 26 + i%13
  | 2 => k + 13 + (i+1)%13
  | _ => k + 13 + (i+12)%13

def transfer (s t d a v : ℕ) : Bool :=
  let needed := aligned t v <<< 13
  let haveMask := (((s % 549755813888) <<< 13) ||| (1 <<< arrival a)) <<< (13*d)
  ((needed &&& haveMask) == needed)

end EdenBits

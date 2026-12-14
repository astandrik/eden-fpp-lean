import ReadRoute

/-! Compact untrusted bitmasks, one bit per lane. The original validator checks the
expanded masks in full, so soundness is independent of the decompressor. -/
namespace EdenReads

def blocks (stride : Nat) : Nat → Nat → Nat
  | 0, c => c
  | k+1, c =>
    let z := blocks stride k c
    z ||| (z <<< (stride * 2^k))

def spread : Nat → Nat → Nat → Nat
  | 0, _, x => x
  | j+1, k, x =>
    let d := 2^j
    let mask := blocks (80*d) (k+1) ((1 <<< d)-1)
    spread j (k+1) ((x ||| (x <<< (79*d))) &&& mask)

def inflate (p : Nat) (s : Hop) : Hop :=
  {s with mask := spread p 0 s.mask * (2^80 - 1)}

def compact (p table q out : Nat) (xs : List Hop) :=
  check p table q out (xs.map (inflate p))

theorem compact_checked {p table q out : Nat} {xs : List Hop}
    (ok : compact p table q out xs = true) (i : Nat) (hi : i < 2^p) :
    lane q i < 2^p ∧ lane out i = lane table (lane q i) :=
  checked (xs := xs.map (inflate p)) ok i hi

/-- Select a prefix from a padded table, with explicit recovery of the original
domain. The caller checks all padding addresses too, repeating any valid query. -/
theorem compact_prefix {p table q out : Nat} {xs : List Hop} {len : Nat}
    (ok : compact p table q out xs = true) (padded : len ≤ 2^p)
    (i : Nat) (hi : i < len) : lane out i = lane table (lane q i) :=
  (compact_checked ok i (Nat.lt_of_lt_of_le hi padded)).2

end EdenReads
#check EdenReads.compact_checked
#print axioms EdenReads.compact_checked
#print axioms EdenReads.compact_prefix

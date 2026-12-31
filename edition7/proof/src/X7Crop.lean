import X7GateMask
namespace Raw1329.Gates
set_option autoImplicit false
set_option maxRecDepth 12000
set_option maxHeartbeats 2000000
set_option exponentiation.threshold 22000000

def clip (x a n : Nat) : Nat := if n < 875 then (x >>> (23680*a)) % 2^(23680*n) else x

theorem clip_flag {v a n t s : Nat}
    (hs : s < 98) (hn : a+n ≤ 875) (ht : t < n) (hit : member v s (a+t)) :
    (clip (mask v 0 875) a n).testBit (160*(148*t+(25+s))+159) = true := by
  have h := flag (a := 0) (n := 875) (t := a+t) (v := v) hs (by decide)
    (by omega) (by rwa [Nat.zero_add])
  rw [clip]
  split
  · rw [Nat.testBit_mod_two_pow,Nat.testBit_shiftRight,decide_eq_true (by omega),Bool.true_and]
    rwa [show 23680*a+(160*(148*t+(25+s))+159)=160*(148*(a+t)+(25+s))+159 by omega]
  · have : a = 0 := by omega
    simpa only [this,Nat.zero_add] using h

end Raw1329.Gates
#print axioms Raw1329.Gates.clip_flag

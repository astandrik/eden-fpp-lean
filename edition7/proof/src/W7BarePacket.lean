import W7BareMask1
import W7BareMask2
import W7BareMask3
import W7BareMask4
import W7BareMask5
import W7BareMask6
import W7BareMask7
import W7BareMask8
import W7BareMask9
import W7BareMask10
import W7BareSlide0
import W7BareSlide1
import W7BareSlide2
import W7BareSlide3
import W7BareSlide4
import W7BareSlide5
import W7BareSlide6
import W7BareSlide7
import W7BareSlide8

/- Numerical definitions for the justinehler #1329 upper witness. Local changes:
omit the optional oriented bond terms and use verified packed projections.
The bridge validates every computation against the mathematical source. -/
set_option autoImplicit false
set_option maxRecDepth 60000
set_option maxHeartbeats 0
set_option exponentiation.threshold 22000000

namespace Serial1329
namespace Fast1329
open Arithmetic1329 Packed1329
def choice (n : Nat) (a : Sig) (F : Nat → Sig) (u : Nat) := if u = n then a else F u
def realK (u : Nat) := site u packed
def realF (u : Nat) := stationary originalView packed u
def switch (t : Int) (u : Nat) (new : Sig) (old : Int → Nat → Sig) (v : Int) (w : Nat) : Sig :=
  if v=t ∧ w=u then new else old v w
def selectK0 := choice 0 cacheK0 realK
def selectK1 := choice 1 cacheK1 selectK0
def selectK2 := choice 2 cacheK2 selectK1
def selectK3 := choice 3 cacheK3 selectK2
def selectK4 := choice 4 cacheK4 selectK3
def selectK5 := choice 5 cacheK5 selectK4
def selectK6 := choice 6 cacheK6 selectK5
def selectK7 := choice 7 cacheK7 selectK6
def selectK8 := choice 8 cacheK8 selectK7
def selectK9 := choice 9 cacheK9 selectK8
def selectK10 := choice 10 cacheK10 selectK9
def liveK := selectK10
def selectB0 := choice 0 cacheB0 stationaryP
def selectB1 := choice 1 cacheB1 selectB0
def selectB2 := choice 2 cacheB2 selectB1
def selectB3 := choice 3 cacheB3 selectB2
def selectB4 := choice 4 cacheB4 selectB3
def selectB5 := choice 5 cacheB5 selectB4
def selectB6 := choice 6 cacheB6 selectB5
def selectB7 := choice 7 cacheB7 selectB6
def selectB8 := choice 8 cacheB8 selectB7
def selectB9 := choice 9 cacheB9 selectB8
def selectB10 := choice 10 cacheB10 selectB9
def liveB := selectB10
def selectL0 := choice 0 cacheL0 realF
def selectL1 := choice 1 cacheL1 selectL0
def selectL2 := choice 2 cacheL2 selectL1
def selectL3 := choice 3 cacheL3 selectL2
def selectL4 := choice 4 cacheL4 selectL3
def selectL5 := choice 5 cacheL5 selectL4
def selectL6 := choice 6 cacheL6 selectL5
def selectL7 := choice 7 cacheL7 selectL6
def selectL8 := choice 8 cacheL8 selectL7
def selectL9 := choice 9 cacheL9 selectL8
def selectL10 := choice 10 cacheL10 selectL9
def liveL := selectL10
def liveMove0 := switch 1 0 activeShift1_0 (changed packed)
def liveMove1 := switch 1 2 activeShift1_2 liveMove0
def liveMove2 := switch 1 4 activeShift1_4 liveMove1
def liveMove3 := switch 1 6 activeShift1_6 liveMove2
def liveMove4 := switch 1 8 activeShift1_8 liveMove3
def liveMove5 := switch 1 9 activeShift1_9 liveMove4
def liveMove6 := switch 1 10 activeShift1_10 liveMove5
def liveMove7 := switch 2 1 activeShift2_1 liveMove6
def liveMove8 := switch 2 5 activeShift2_5 liveMove7
def liveMove9 := switch 3 3 activeShift3_3 liveMove8
def liveMove10 := switch 4 7 activeShift4_7 liveMove9
def liveMove11 := switch 5 7 activeShift5_7 liveMove10
def liveMove12 := switch 6 7 activeShift6_7 liveMove11
def liveMove13 := switch 7 7 activeShift7_7 liveMove12
def liveMove14 := switch 8 7 activeShift8_7 liveMove13
def liveMove15 := switch 9 7 activeShift9_7 liveMove14
def liveMove16 := switch 10 7 activeShift10_7 liveMove15
def liveMove17 := switch 11 7 activeShift11_7 liveMove16
def liveMove18 := switch 12 7 activeShift12_7 liveMove17
def liveMove19 := switch 13 7 activeShift13_7 liveMove18
def liveMove20 := switch 14 7 activeShift14_7 liveMove19
def liveMove21 := switch 15 7 activeShift15_7 liveMove20
def liveMove22 := switch 16 7 activeShift16_7 liveMove21
def liveMove23 := switch 17 7 activeShift17_7 liveMove22
def liveMove24 := switch 18 7 activeShift18_7 liveMove23
def liveMove25 := switch 19 7 activeShift19_7 liveMove24
def liveMove26 := switch 20 7 activeShift20_7 liveMove25
def allMoves := liveMove26
def actions (t : Int) (u : Nat) :=
  if t ≤ 0 then liveB u else allMoves t u
def packet (d u v : Nat) := blended (centerPart liveL liveB actions)
  (centerSite liveK) (centerFree liveB) d u v

end Fast1329
end Serial1329

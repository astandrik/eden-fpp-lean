import X6Stones

namespace Raw1184.Chunks
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000

def reduced (x a n : Nat) : Int :=
  Int.ofNat ((x >>> (23680*a)) &&& ((1 <<< (23680*n))-1))

def piece (a n : Nat) : Ink := Leaf.ink
  ⟨reduced Stone.stripe0 a n,reduced Stone.stripe1 a n,reduced Stone.stripe2 a n,
   reduced Stone.stripe3 a n,reduced Stone.stripe4 a n,reduced Stone.stripe5 a n⟩
def block0_408 : Ink := piece 0 408
def block408_420 : Ink := piece 408 420
def block0_204 : Ink := piece 0 204
def block204_204 : Ink := piece 204 204
def block408_204 : Ink := piece 408 204
def block612_216 : Ink := piece 612 216
def block0_96 : Ink := piece 0 96
def block96_108 : Ink := piece 96 108
def block204_96 : Ink := piece 204 96
def block300_108 : Ink := piece 300 108
def block408_96 : Ink := piece 408 96
def block504_108 : Ink := piece 504 108
def block612_108 : Ink := piece 612 108
def block720_108 : Ink := piece 720 108
def block0_48 : Ink := piece 0 48
def block48_48 : Ink := piece 48 48
def block96_48 : Ink := piece 96 48
def block144_60 : Ink := piece 144 60
def block204_48 : Ink := piece 204 48
def block252_48 : Ink := piece 252 48
def block300_48 : Ink := piece 300 48
def block348_60 : Ink := piece 348 60
def block408_48 : Ink := piece 408 48
def block456_48 : Ink := piece 456 48
def block504_48 : Ink := piece 504 48
def block552_60 : Ink := piece 552 60
def block612_48 : Ink := piece 612 48
def block660_60 : Ink := piece 660 60
def block720_48 : Ink := piece 720 48
def block768_60 : Ink := piece 768 60
end Raw1184.Chunks
#print axioms Raw1184.Chunks.piece

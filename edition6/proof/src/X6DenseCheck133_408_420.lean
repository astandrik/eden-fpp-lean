import X6Dense133S
import X6Chunks

namespace Raw1184.F133
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
def cross408_420_v83 : Int := photo Chunks.block408_420 2 (val 62 c83)
def cross408_420_p1 : Nat := credit 420 ((((((Raw1184.tiled 4 Shapes.m620) <<< 23680) ||| ((Shapes.m641 ||| ((Raw1184.tiled 2 Shapes.m644) <<< 23680)) <<< 284160)) ||| ((((Raw1184.tiled 2 Shapes.m620) ||| (((Raw1184.tiled 3 Shapes.m644) <<< 71040) <<< 47360)) ||| (((Shapes.m620 ||| (Shapes.m644 <<< 23680)) ||| (Shapes.m620 <<< 47360)) <<< 189440)) <<< 378880)) ||| ((((Shapes.m620 ||| (((Raw1184.tiled 6 Shapes.m620) <<< 94720) <<< 23680)) ||| ((((Raw1184.tiled 3 Shapes.m644) ||| ((Raw1184.tiled 3 Shapes.m620) <<< 71040)) <<< 142080) <<< 260480)) ||| ((((Raw1184.tiled 9 Shapes.m620) <<< 71040) ||| (((Raw1184.tiled 7 Shapes.m620) ||| (Shapes.m620 <<< 213120)) <<< 331520)) <<< 544640)) <<< 663040)) ||| ((((((Raw1184.tiled 10 Shapes.m620) ||| ((Shapes.m620 <<< 23680) <<< 236800)) ||| ((Shapes.m620 <<< 47360) <<< 284160)) ||| (((Shapes.m620 ||| (((Raw1184.tiled 2 Shapes.m620) <<< 47360) <<< 23680)) ||| (((Shapes.m620 <<< 23680) ||| ((Shapes.m620 <<< 47360) <<< 47360)) <<< 118400)) <<< 402560)) ||| ((((Shapes.m620 <<< 47360) ||| ((Shapes.m620 ||| (((Raw1184.tiled 2 Shapes.m620) <<< 23680) <<< 23680)) <<< 142080)) ||| (((Shapes.m620 <<< 23680) ||| ((Shapes.m620 ||| (Shapes.m620 <<< 639360)) <<< 94720)) <<< 236800)) <<< 639360)) <<< 1847040)) cross408_420_v83
def cross408_420_v80 : Int := photo Chunks.block408_420 2 (val 62 c80)
def cross408_420_p3 : Nat := credit 420 (((Raw1184.tiled 12 Shapes.m583) ||| (Shapes.m583 <<< 307840)) ||| (((Raw1184.tiled 7 Shapes.m583) ||| ((Raw1184.tiled 31 Shapes.m583) <<< 189440)) <<< 355200)) cross408_420_v80
def cross408_420_v75 : Int := photo Chunks.block408_420 2 (val 62 c75)
def cross408_420_p4 : Nat := credit 420 ((((Raw1184.tiled 21 Shapes.m267) ||| (((Raw1184.tiled 33 Shapes.m237) ||| ((Raw1184.tiled 33 Shapes.m207) <<< 781440)) <<< 497280)) ||| ((((Raw1184.tiled 33 Shapes.m177) ||| ((Raw1184.tiled 33 Shapes.m147) <<< 781440)) ||| (((Raw1184.tiled 33 Shapes.m117) ||| ((Raw1184.tiled 33 Shapes.m89) <<< 781440)) <<< 1562880)) <<< 2060160)) ||| ((((Raw1184.tiled 33 Shapes.m71) ||| (((Raw1184.tiled 33 Shapes.m59) ||| ((Raw1184.tiled 33 Shapes.m48) <<< 781440)) <<< 781440)) ||| ((((Raw1184.tiled 33 Shapes.m37) ||| ((Raw1184.tiled 33 Shapes.m28) <<< 781440)) ||| (((Raw1184.tiled 33 Shapes.m19) ||| ((Raw1184.tiled 3 Shapes.m12) <<< 781440)) <<< 1562880)) <<< 2344320)) <<< 5185920)) cross408_420_v75
def cross408_420_v74 : Int := photo Chunks.block408_420 2 (val 62 c74)
def cross408_420_p5 : Nat := credit 420 ((((Raw1184.tiled 21 Shapes.m383) ||| (((Raw1184.tiled 33 Shapes.m347) ||| ((Raw1184.tiled 33 Shapes.m318) <<< 781440)) <<< 497280)) ||| ((((Raw1184.tiled 33 Shapes.m289) ||| ((Raw1184.tiled 33 Shapes.m261) <<< 781440)) ||| (((Raw1184.tiled 33 Shapes.m231) ||| ((Raw1184.tiled 33 Shapes.m201) <<< 781440)) <<< 1562880)) <<< 2060160)) ||| ((((Raw1184.tiled 33 Shapes.m171) ||| (((Raw1184.tiled 33 Shapes.m141) ||| ((Raw1184.tiled 33 Shapes.m111) <<< 781440)) <<< 781440)) ||| ((((Raw1184.tiled 33 Shapes.m83) ||| ((Raw1184.tiled 33 Shapes.m67) <<< 781440)) ||| (((Raw1184.tiled 33 Shapes.m55) ||| ((Raw1184.tiled 3 Shapes.m44) <<< 781440)) <<< 1562880)) <<< 2344320)) <<< 5185920)) cross408_420_v74
def cross408_420_rates (i : Nat) : Nat := (if i < 4 then (if i < 2 then (if i < 1 then 0 else cross408_420_p1) else (if i < 3 then 0 else cross408_420_p3)) else (if i < 6 then (if i < 5 then cross408_420_p4 else cross408_420_p5) else 0))
theorem cross408_420_h0 : take 0 4 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true := by decide +kernel
theorem cross408_420_h4 : take 4 4 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true := by decide +kernel
theorem cross408_420_h8 : take 8 4 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true := by decide +kernel
theorem cross408_420_h12 : take 12 4 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true := by decide +kernel
theorem cross408_420_h16 : take 16 4 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true := by decide +kernel
theorem cross408_420_h20 : take 20 4 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true := by decide +kernel
theorem cross408_420_h24 : take 24 4 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true := by decide +kernel
theorem cross408_420_h28 : take 28 4 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true := by decide +kernel
theorem cross408_420_h32 : take 32 4 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true := by decide +kernel
theorem cross408_420_h36 : take 36 4 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true := by decide +kernel
theorem cross408_420_h40 : take 40 4 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true := by decide +kernel
theorem cross408_420_h44 : take 44 4 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true := by decide +kernel
theorem cross408_420_h48 : take 48 6 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true := by decide +kernel
theorem cross408_420_h54 : take 54 6 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true := by decide +kernel
theorem cross408_420_h60 : take 60 6 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true := by decide +kernel
theorem cross408_420_h66 : take 66 5 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true := by decide +kernel
theorem cross408_420_h71 : take 71 4 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true := by decide +kernel
theorem cross408_420_h75 : take 75 5 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true := by decide +kernel
theorem cross408_420_h80 : take 80 4 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true := by decide +kernel
theorem cross408_420_h84 : take 84 6 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true := by decide +kernel
theorem cross408_420_h90 : take 90 4 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true := by decide +kernel
theorem cross408_420_h94 : take 94 6 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true := by decide +kernel
theorem cross408_420_h100 : take 100 19 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true := by decide +kernel
theorem cross408_420_h119 : take 119 40 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true := by decide +kernel
theorem cross408_420_h4_12 : Raw1184.take 4 8 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true :=
  Raw1184.join (a := 4) (n := 4) (m := 4) cross408_420_h4 cross408_420_h8
theorem cross408_420_h0_12 : Raw1184.take 0 12 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true :=
  Raw1184.join (a := 0) (n := 4) (m := 8) cross408_420_h0 cross408_420_h4_12
theorem cross408_420_h16_24 : Raw1184.take 16 8 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true :=
  Raw1184.join (a := 16) (n := 4) (m := 4) cross408_420_h16 cross408_420_h20
theorem cross408_420_h12_24 : Raw1184.take 12 12 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true :=
  Raw1184.join (a := 12) (n := 4) (m := 8) cross408_420_h12 cross408_420_h16_24
theorem cross408_420_h0_24 : Raw1184.take 0 24 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true :=
  Raw1184.join (a := 0) (n := 12) (m := 12) cross408_420_h0_12 cross408_420_h12_24
theorem cross408_420_h28_36 : Raw1184.take 28 8 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true :=
  Raw1184.join (a := 28) (n := 4) (m := 4) cross408_420_h28 cross408_420_h32
theorem cross408_420_h24_36 : Raw1184.take 24 12 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true :=
  Raw1184.join (a := 24) (n := 4) (m := 8) cross408_420_h24 cross408_420_h28_36
theorem cross408_420_h40_48 : Raw1184.take 40 8 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true :=
  Raw1184.join (a := 40) (n := 4) (m := 4) cross408_420_h40 cross408_420_h44
theorem cross408_420_h36_48 : Raw1184.take 36 12 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true :=
  Raw1184.join (a := 36) (n := 4) (m := 8) cross408_420_h36 cross408_420_h40_48
theorem cross408_420_h24_48 : Raw1184.take 24 24 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true :=
  Raw1184.join (a := 24) (n := 12) (m := 12) cross408_420_h24_36 cross408_420_h36_48
theorem cross408_420_h0_48 : Raw1184.take 0 48 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true :=
  Raw1184.join (a := 0) (n := 24) (m := 24) cross408_420_h0_24 cross408_420_h24_48
theorem cross408_420_h54_66 : Raw1184.take 54 12 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true :=
  Raw1184.join (a := 54) (n := 6) (m := 6) cross408_420_h54 cross408_420_h60
theorem cross408_420_h48_66 : Raw1184.take 48 18 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true :=
  Raw1184.join (a := 48) (n := 6) (m := 12) cross408_420_h48 cross408_420_h54_66
theorem cross408_420_h71_80 : Raw1184.take 71 9 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true :=
  Raw1184.join (a := 71) (n := 4) (m := 5) cross408_420_h71 cross408_420_h75
theorem cross408_420_h66_80 : Raw1184.take 66 14 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true :=
  Raw1184.join (a := 66) (n := 5) (m := 9) cross408_420_h66 cross408_420_h71_80
theorem cross408_420_h48_80 : Raw1184.take 48 32 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true :=
  Raw1184.join (a := 48) (n := 18) (m := 14) cross408_420_h48_66 cross408_420_h66_80
theorem cross408_420_h84_94 : Raw1184.take 84 10 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true :=
  Raw1184.join (a := 84) (n := 6) (m := 4) cross408_420_h84 cross408_420_h90
theorem cross408_420_h80_94 : Raw1184.take 80 14 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true :=
  Raw1184.join (a := 80) (n := 4) (m := 10) cross408_420_h80 cross408_420_h84_94
theorem cross408_420_h100_159 : Raw1184.take 100 59 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true :=
  Raw1184.join (a := 100) (n := 19) (m := 40) cross408_420_h100 cross408_420_h119
theorem cross408_420_h94_159 : Raw1184.take 94 65 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true :=
  Raw1184.join (a := 94) (n := 6) (m := 59) cross408_420_h94 cross408_420_h100_159
theorem cross408_420_h80_159 : Raw1184.take 80 79 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true :=
  Raw1184.join (a := 80) (n := 14) (m := 65) cross408_420_h80_94 cross408_420_h94_159
theorem cross408_420_h48_159 : Raw1184.take 48 111 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true :=
  Raw1184.join (a := 48) (n := 32) (m := 79) cross408_420_h48_80 cross408_420_h80_159
theorem cross408_420_h0_159 : Raw1184.take 0 159 (Segment.test entry cross408_420_rates Chunks.block408_420 420 2) = true :=
  Raw1184.join (a := 0) (n := 48) (m := 111) cross408_420_h0_48 cross408_420_h48_159
end Raw1184.F133
#print axioms Raw1184.F133.cross408_420_h0_159

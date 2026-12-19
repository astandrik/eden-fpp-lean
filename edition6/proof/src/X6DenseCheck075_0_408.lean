import X6Dense075S
import X6Chunks

namespace Raw1184.F75
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 21000000
def cross0_408_v89 : Int := photo Chunks.block0_408 0 (val 62 c89)
def cross0_408_p0 : Nat := credit 408 ((((((Raw1184.tiled 3 Shapes.m532) <<< 284160) ||| ((((Raw1184.tiled 3 Shapes.m577) ||| ((Raw1184.tiled 3 Shapes.m579) <<< 71040)) ||| (((Raw1184.tiled 3 Shapes.m532) <<< 497280) <<< 142080)) <<< 426240)) ||| (((((Raw1184.tiled 3 Shapes.m577) ||| ((Raw1184.tiled 3 Shapes.m579) <<< 71040)) <<< 71040) ||| ((((Raw1184.tiled 3 Shapes.m532) <<< 497280) ||| (((Raw1184.tiled 3 Shapes.m577) <<< 71040) <<< 568320)) <<< 213120)) <<< 1136640)) ||| (((((Raw1184.tiled 3 Shapes.m579) ||| (((Raw1184.tiled 3 Shapes.m532) <<< 497280) <<< 71040)) ||| ((((Raw1184.tiled 3 Shapes.m577) <<< 71040) ||| ((Raw1184.tiled 3 Shapes.m579) <<< 142080)) <<< 639360)) ||| ((((Raw1184.tiled 3 Shapes.m532) ||| (((Raw1184.tiled 3 Shapes.m577) <<< 71040) <<< 71040)) ||| (((Raw1184.tiled 3 Shapes.m579) ||| ((Raw1184.tiled 3 Shapes.m532) <<< 568320)) <<< 213120)) <<< 1349760)) <<< 2060160)) ||| ((((((Raw1184.tiled 3 Shapes.m577) ||| ((Raw1184.tiled 3 Shapes.m579) <<< 71040)) ||| (((Raw1184.tiled 3 Shapes.m532) ||| ((Raw1184.tiled 3 Shapes.m579) <<< 213120)) <<< 639360)) ||| ((((Raw1184.tiled 3 Shapes.m532) ||| (((Raw1184.tiled 3 Shapes.m579) <<< 142080) <<< 71040)) ||| ((((Raw1184.tiled 3 Shapes.m532) <<< 497280) ||| (((Raw1184.tiled 3 Shapes.m579) <<< 142080) <<< 568320)) <<< 284160)) <<< 1420800)) ||| (((((Raw1184.tiled 3 Shapes.m532) <<< 497280) ||| ((Shapes.m571 ||| (Shapes.m571 <<< 47360)) <<< 710400)) ||| ((((Raw1184.tiled 3 Shapes.m532) ||| (Shapes.m532 <<< 663040)) ||| (((Raw1184.tiled 3 Shapes.m532) ||| ((Raw1184.tiled 3 Shapes.m532) <<< 639360)) <<< 781440)) <<< 1278720)) <<< 2486400)) <<< 4333440)) cross0_408_v89
def cross0_408_p1 : Nat := credit 408 ((((((Raw1184.tiled 3 Shapes.m532) ||| (((Raw1184.tiled 6 Shapes.m532) <<< 497280) <<< 71040)) ||| (((Raw1184.tiled 3 Shapes.m532) <<< 71040) <<< 710400)) ||| ((((Raw1184.tiled 6 Shapes.m532) ||| (((Raw1184.tiled 3 Shapes.m532) <<< 71040) <<< 142080)) ||| ((((Raw1184.tiled 6 Shapes.m532) <<< 497280) ||| (((Raw1184.tiled 3 Shapes.m532) <<< 71040) <<< 639360)) <<< 284160)) <<< 1349760)) ||| (((((Raw1184.tiled 6 Shapes.m532) <<< 497280) ||| (((Raw1184.tiled 3 Shapes.m532) ||| (((Raw1184.tiled 6 Shapes.m532) <<< 497280) <<< 71040)) <<< 710400)) ||| ((((Raw1184.tiled 3 Shapes.m532) <<< 71040) ||| (((Raw1184.tiled 6 Shapes.m532) ||| ((Raw1184.tiled 3 Shapes.m532) <<< 213120)) <<< 639360)) <<< 1420800)) <<< 2415360)) ||| ((((((Raw1184.tiled 6 Shapes.m532) ||| (((Raw1184.tiled 3 Shapes.m532) <<< 71040) <<< 142080)) ||| (((Raw1184.tiled 6 Shapes.m532) <<< 497280) <<< 284160)) ||| ((((Raw1184.tiled 3 Shapes.m532) ||| (((Raw1184.tiled 6 Shapes.m532) <<< 497280) <<< 71040)) ||| ((((Raw1184.tiled 3 Shapes.m532) <<< 71040) ||| (((Raw1184.tiled 6 Shapes.m532) <<< 497280) <<< 142080)) <<< 710400)) <<< 994560)) ||| (((((Raw1184.tiled 3 Shapes.m532) <<< 71040) ||| (((Raw1184.tiled 6 Shapes.m532) ||| (((Raw1184.tiled 3 Shapes.m532) <<< 71040) <<< 142080)) <<< 639360)) ||| ((((Raw1184.tiled 6 Shapes.m532) <<< 497280) ||| ((Shapes.m532 ||| (Shapes.m532 <<< 47360)) <<< 710400)) <<< 923520)) <<< 2486400)) <<< 5256960)) cross0_408_v89
def cross0_408_v80 : Int := photo Chunks.block0_408 0 (val 62 c80)
def cross0_408_p2 : Nat := credit 408 ((Shapes.m532 <<< 9400960) ||| ((Shapes.m532 ||| (Shapes.m532 <<< 94720)) <<< 9495680)) cross0_408_v80
def cross0_408_p3 : Nat := credit 408 (((Raw1184.tiled 2 Shapes.m532) <<< 9448320) ||| ((Shapes.m532 <<< 118400) <<< 9495680)) cross0_408_v80
def cross0_408_rates (i : Nat) : Nat := (if i < 5 then (if i < 2 then (if i < 1 then cross0_408_p0 else cross0_408_p1) else (if i < 3 then cross0_408_p2 else (if i < 4 then cross0_408_p3 else 0))) else 0)
theorem cross0_408_h0 : take 0 68 (Segment.test entry cross0_408_rates Chunks.block0_408 408 0) = true := by decide +kernel
theorem cross0_408_h68 : take 68 5 (Segment.test entry cross0_408_rates Chunks.block0_408 408 0) = true := by decide +kernel
theorem cross0_408_h73 : take 73 4 (Segment.test entry cross0_408_rates Chunks.block0_408 408 0) = true := by decide +kernel
theorem cross0_408_h77 : take 77 5 (Segment.test entry cross0_408_rates Chunks.block0_408 408 0) = true := by decide +kernel
theorem cross0_408_h82 : take 82 4 (Segment.test entry cross0_408_rates Chunks.block0_408 408 0) = true := by decide +kernel
theorem cross0_408_h86 : take 86 4 (Segment.test entry cross0_408_rates Chunks.block0_408 408 0) = true := by decide +kernel
theorem cross0_408_h90 : take 90 5 (Segment.test entry cross0_408_rates Chunks.block0_408 408 0) = true := by decide +kernel
theorem cross0_408_h95 : take 95 4 (Segment.test entry cross0_408_rates Chunks.block0_408 408 0) = true := by decide +kernel
theorem cross0_408_h99 : take 99 6 (Segment.test entry cross0_408_rates Chunks.block0_408 408 0) = true := by decide +kernel
theorem cross0_408_h105 : take 105 14 (Segment.test entry cross0_408_rates Chunks.block0_408 408 0) = true := by decide +kernel
theorem cross0_408_h119 : take 119 40 (Segment.test entry cross0_408_rates Chunks.block0_408 408 0) = true := by decide +kernel
theorem cross0_408_h0_73 : Raw1184.take 0 73 (Segment.test entry cross0_408_rates Chunks.block0_408 408 0) = true :=
  Raw1184.join (a := 0) (n := 68) (m := 5) cross0_408_h0 cross0_408_h68
theorem cross0_408_h77_86 : Raw1184.take 77 9 (Segment.test entry cross0_408_rates Chunks.block0_408 408 0) = true :=
  Raw1184.join (a := 77) (n := 5) (m := 4) cross0_408_h77 cross0_408_h82
theorem cross0_408_h73_86 : Raw1184.take 73 13 (Segment.test entry cross0_408_rates Chunks.block0_408 408 0) = true :=
  Raw1184.join (a := 73) (n := 4) (m := 9) cross0_408_h73 cross0_408_h77_86
theorem cross0_408_h0_86 : Raw1184.take 0 86 (Segment.test entry cross0_408_rates Chunks.block0_408 408 0) = true :=
  Raw1184.join (a := 0) (n := 73) (m := 13) cross0_408_h0_73 cross0_408_h73_86
theorem cross0_408_h90_99 : Raw1184.take 90 9 (Segment.test entry cross0_408_rates Chunks.block0_408 408 0) = true :=
  Raw1184.join (a := 90) (n := 5) (m := 4) cross0_408_h90 cross0_408_h95
theorem cross0_408_h86_99 : Raw1184.take 86 13 (Segment.test entry cross0_408_rates Chunks.block0_408 408 0) = true :=
  Raw1184.join (a := 86) (n := 4) (m := 9) cross0_408_h86 cross0_408_h90_99
theorem cross0_408_h105_159 : Raw1184.take 105 54 (Segment.test entry cross0_408_rates Chunks.block0_408 408 0) = true :=
  Raw1184.join (a := 105) (n := 14) (m := 40) cross0_408_h105 cross0_408_h119
theorem cross0_408_h99_159 : Raw1184.take 99 60 (Segment.test entry cross0_408_rates Chunks.block0_408 408 0) = true :=
  Raw1184.join (a := 99) (n := 6) (m := 54) cross0_408_h99 cross0_408_h105_159
theorem cross0_408_h86_159 : Raw1184.take 86 73 (Segment.test entry cross0_408_rates Chunks.block0_408 408 0) = true :=
  Raw1184.join (a := 86) (n := 13) (m := 60) cross0_408_h86_99 cross0_408_h99_159
theorem cross0_408_h0_159 : Raw1184.take 0 159 (Segment.test entry cross0_408_rates Chunks.block0_408 408 0) = true :=
  Raw1184.join (a := 0) (n := 86) (m := 73) cross0_408_h0_86 cross0_408_h86_159
end Raw1184.F75
#print axioms Raw1184.F75.cross0_408_h0_159

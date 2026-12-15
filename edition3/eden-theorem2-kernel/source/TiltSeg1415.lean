import TiltDB
import TiltImport
import Zone0707
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1415

private noncomputable def pk5660 : Packet EdenMoment.prices 5660 Bundle0707.v4 :=
  witness% EdenMoment.prices 5660 Zone707.valid4 Bundle0707.v4
private theorem check5660 : test 5660 Bundle0707.v4 (EdenMoment.prices 5660) pk5660.result = true := by decide +kernel
theorem ok5660 : Done EdenMoment.prices 5660 := ⟨Bundle0707.v4,pk5660,check5660⟩

private noncomputable def pk5661 : Packet EdenMoment.prices 5661 Bundle0707.v5 :=
  witness% EdenMoment.prices 5661 Zone707.valid5 Bundle0707.v5
private theorem check5661 : test 5661 Bundle0707.v5 (EdenMoment.prices 5661) pk5661.result = true := by decide +kernel
theorem ok5661 : Done EdenMoment.prices 5661 := ⟨Bundle0707.v5,pk5661,check5661⟩

private noncomputable def pk5662 : Packet EdenMoment.prices 5662 Bundle0707.v6 :=
  witness% EdenMoment.prices 5662 Zone707.valid6 Bundle0707.v6
private theorem check5662 : test 5662 Bundle0707.v6 (EdenMoment.prices 5662) pk5662.result = true := by decide +kernel
theorem ok5662 : Done EdenMoment.prices 5662 := ⟨Bundle0707.v6,pk5662,check5662⟩

private noncomputable def pk5663 : Packet EdenMoment.prices 5663 Bundle0707.v7 :=
  witness% EdenMoment.prices 5663 Zone707.valid7 Bundle0707.v7
private theorem check5663 : test 5663 Bundle0707.v7 (EdenMoment.prices 5663) pk5663.result = true := by decide +kernel
theorem ok5663 : Done EdenMoment.prices 5663 := ⟨Bundle0707.v7,pk5663,check5663⟩
theorem ready : Complete prices 5660 5664 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5660) (EdenMoment.single ok5661)) (EdenMoment.merge (EdenMoment.single ok5662) (EdenMoment.single ok5663)))
end TiltSeg1415
#print axioms TiltSeg1415.ready

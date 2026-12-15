import TiltDB
import TiltImport
import Zone0332
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0665

private noncomputable def pk2660 : Packet EdenMoment.prices 2660 Bundle0332.v4 :=
  witness% EdenMoment.prices 2660 Zone332.valid4 Bundle0332.v4
private theorem check2660 : test 2660 Bundle0332.v4 (EdenMoment.prices 2660) pk2660.result = true := by decide +kernel
theorem ok2660 : Done EdenMoment.prices 2660 := ⟨Bundle0332.v4,pk2660,check2660⟩

private noncomputable def pk2661 : Packet EdenMoment.prices 2661 Bundle0332.v5 :=
  witness% EdenMoment.prices 2661 Zone332.valid5 Bundle0332.v5
private theorem check2661 : test 2661 Bundle0332.v5 (EdenMoment.prices 2661) pk2661.result = true := by decide +kernel
theorem ok2661 : Done EdenMoment.prices 2661 := ⟨Bundle0332.v5,pk2661,check2661⟩

private noncomputable def pk2662 : Packet EdenMoment.prices 2662 Bundle0332.v6 :=
  witness% EdenMoment.prices 2662 Zone332.valid6 Bundle0332.v6
private theorem check2662 : test 2662 Bundle0332.v6 (EdenMoment.prices 2662) pk2662.result = true := by decide +kernel
theorem ok2662 : Done EdenMoment.prices 2662 := ⟨Bundle0332.v6,pk2662,check2662⟩

private noncomputable def pk2663 : Packet EdenMoment.prices 2663 Bundle0332.v7 :=
  witness% EdenMoment.prices 2663 Zone332.valid7 Bundle0332.v7
private theorem check2663 : test 2663 Bundle0332.v7 (EdenMoment.prices 2663) pk2663.result = true := by decide +kernel
theorem ok2663 : Done EdenMoment.prices 2663 := ⟨Bundle0332.v7,pk2663,check2663⟩
theorem ready : Complete prices 2660 2664 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2660) (EdenMoment.single ok2661)) (EdenMoment.merge (EdenMoment.single ok2662) (EdenMoment.single ok2663)))
end TiltSeg0665
#print axioms TiltSeg0665.ready

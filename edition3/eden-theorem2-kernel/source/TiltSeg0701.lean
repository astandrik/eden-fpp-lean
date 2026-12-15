import TiltDB
import TiltImport
import Zone0350
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0701

private noncomputable def pk2804 : Packet EdenMoment.prices 2804 Bundle0350.v4 :=
  witness% EdenMoment.prices 2804 Zone350.valid4 Bundle0350.v4
private theorem check2804 : test 2804 Bundle0350.v4 (EdenMoment.prices 2804) pk2804.result = true := by decide +kernel
theorem ok2804 : Done EdenMoment.prices 2804 := ⟨Bundle0350.v4,pk2804,check2804⟩

private noncomputable def pk2805 : Packet EdenMoment.prices 2805 Bundle0350.v5 :=
  witness% EdenMoment.prices 2805 Zone350.valid5 Bundle0350.v5
private theorem check2805 : test 2805 Bundle0350.v5 (EdenMoment.prices 2805) pk2805.result = true := by decide +kernel
theorem ok2805 : Done EdenMoment.prices 2805 := ⟨Bundle0350.v5,pk2805,check2805⟩

private noncomputable def pk2806 : Packet EdenMoment.prices 2806 Bundle0350.v6 :=
  witness% EdenMoment.prices 2806 Zone350.valid6 Bundle0350.v6
private theorem check2806 : test 2806 Bundle0350.v6 (EdenMoment.prices 2806) pk2806.result = true := by decide +kernel
theorem ok2806 : Done EdenMoment.prices 2806 := ⟨Bundle0350.v6,pk2806,check2806⟩

private noncomputable def pk2807 : Packet EdenMoment.prices 2807 Bundle0350.v7 :=
  witness% EdenMoment.prices 2807 Zone350.valid7 Bundle0350.v7
private theorem check2807 : test 2807 Bundle0350.v7 (EdenMoment.prices 2807) pk2807.result = true := by decide +kernel
theorem ok2807 : Done EdenMoment.prices 2807 := ⟨Bundle0350.v7,pk2807,check2807⟩
theorem ready : Complete prices 2804 2808 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2804) (EdenMoment.single ok2805)) (EdenMoment.merge (EdenMoment.single ok2806) (EdenMoment.single ok2807)))
end TiltSeg0701
#print axioms TiltSeg0701.ready

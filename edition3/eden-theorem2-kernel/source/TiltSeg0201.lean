import TiltDB
import TiltImport
import Zone0100
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0201

private noncomputable def pk804 : Packet EdenMoment.prices 804 Bundle0100.v4 :=
  witness% EdenMoment.prices 804 Zone100.valid4 Bundle0100.v4
private theorem check804 : test 804 Bundle0100.v4 (EdenMoment.prices 804) pk804.result = true := by decide +kernel
theorem ok804 : Done EdenMoment.prices 804 := ⟨Bundle0100.v4,pk804,check804⟩

private noncomputable def pk805 : Packet EdenMoment.prices 805 Bundle0100.v5 :=
  witness% EdenMoment.prices 805 Zone100.valid5 Bundle0100.v5
private theorem check805 : test 805 Bundle0100.v5 (EdenMoment.prices 805) pk805.result = true := by decide +kernel
theorem ok805 : Done EdenMoment.prices 805 := ⟨Bundle0100.v5,pk805,check805⟩

private noncomputable def pk806 : Packet EdenMoment.prices 806 Bundle0100.v6 :=
  witness% EdenMoment.prices 806 Zone100.valid6 Bundle0100.v6
private theorem check806 : test 806 Bundle0100.v6 (EdenMoment.prices 806) pk806.result = true := by decide +kernel
theorem ok806 : Done EdenMoment.prices 806 := ⟨Bundle0100.v6,pk806,check806⟩

private noncomputable def pk807 : Packet EdenMoment.prices 807 Bundle0100.v7 :=
  witness% EdenMoment.prices 807 Zone100.valid7 Bundle0100.v7
private theorem check807 : test 807 Bundle0100.v7 (EdenMoment.prices 807) pk807.result = true := by decide +kernel
theorem ok807 : Done EdenMoment.prices 807 := ⟨Bundle0100.v7,pk807,check807⟩
theorem ready : Complete prices 804 808 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok804) (EdenMoment.single ok805)) (EdenMoment.merge (EdenMoment.single ok806) (EdenMoment.single ok807)))
end TiltSeg0201
#print axioms TiltSeg0201.ready

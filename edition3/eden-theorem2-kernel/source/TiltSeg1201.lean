import TiltDB
import TiltImport
import Zone0600
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1201

private noncomputable def pk4804 : Packet EdenMoment.prices 4804 Bundle0600.v4 :=
  witness% EdenMoment.prices 4804 Zone600.valid4 Bundle0600.v4
private theorem check4804 : test 4804 Bundle0600.v4 (EdenMoment.prices 4804) pk4804.result = true := by decide +kernel
theorem ok4804 : Done EdenMoment.prices 4804 := ⟨Bundle0600.v4,pk4804,check4804⟩

private noncomputable def pk4805 : Packet EdenMoment.prices 4805 Bundle0600.v5 :=
  witness% EdenMoment.prices 4805 Zone600.valid5 Bundle0600.v5
private theorem check4805 : test 4805 Bundle0600.v5 (EdenMoment.prices 4805) pk4805.result = true := by decide +kernel
theorem ok4805 : Done EdenMoment.prices 4805 := ⟨Bundle0600.v5,pk4805,check4805⟩

private noncomputable def pk4806 : Packet EdenMoment.prices 4806 Bundle0600.v6 :=
  witness% EdenMoment.prices 4806 Zone600.valid6 Bundle0600.v6
private theorem check4806 : test 4806 Bundle0600.v6 (EdenMoment.prices 4806) pk4806.result = true := by decide +kernel
theorem ok4806 : Done EdenMoment.prices 4806 := ⟨Bundle0600.v6,pk4806,check4806⟩

private noncomputable def pk4807 : Packet EdenMoment.prices 4807 Bundle0600.v7 :=
  witness% EdenMoment.prices 4807 Zone600.valid7 Bundle0600.v7
private theorem check4807 : test 4807 Bundle0600.v7 (EdenMoment.prices 4807) pk4807.result = true := by decide +kernel
theorem ok4807 : Done EdenMoment.prices 4807 := ⟨Bundle0600.v7,pk4807,check4807⟩
theorem ready : Complete prices 4804 4808 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4804) (EdenMoment.single ok4805)) (EdenMoment.merge (EdenMoment.single ok4806) (EdenMoment.single ok4807)))
end TiltSeg1201
#print axioms TiltSeg1201.ready

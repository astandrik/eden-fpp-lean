import TiltDB
import TiltImport
import Zone0015
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0030

private noncomputable def pk120 : Packet EdenMoment.prices 120 Bundle0015.v0 :=
  witness% EdenMoment.prices 120 Zone15.valid0 Bundle0015.v0
private theorem check120 : test 120 Bundle0015.v0 (EdenMoment.prices 120) pk120.result = true := by decide +kernel
theorem ok120 : Done EdenMoment.prices 120 := ⟨Bundle0015.v0,pk120,check120⟩

private noncomputable def pk121 : Packet EdenMoment.prices 121 Bundle0015.v1 :=
  witness% EdenMoment.prices 121 Zone15.valid1 Bundle0015.v1
private theorem check121 : test 121 Bundle0015.v1 (EdenMoment.prices 121) pk121.result = true := by decide +kernel
theorem ok121 : Done EdenMoment.prices 121 := ⟨Bundle0015.v1,pk121,check121⟩

private noncomputable def pk122 : Packet EdenMoment.prices 122 Bundle0015.v2 :=
  witness% EdenMoment.prices 122 Zone15.valid2 Bundle0015.v2
private theorem check122 : test 122 Bundle0015.v2 (EdenMoment.prices 122) pk122.result = true := by decide +kernel
theorem ok122 : Done EdenMoment.prices 122 := ⟨Bundle0015.v2,pk122,check122⟩

private noncomputable def pk123 : Packet EdenMoment.prices 123 Bundle0015.v3 :=
  witness% EdenMoment.prices 123 Zone15.valid3 Bundle0015.v3
private theorem check123 : test 123 Bundle0015.v3 (EdenMoment.prices 123) pk123.result = true := by decide +kernel
theorem ok123 : Done EdenMoment.prices 123 := ⟨Bundle0015.v3,pk123,check123⟩
theorem ready : Complete prices 120 124 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok120) (EdenMoment.single ok121)) (EdenMoment.merge (EdenMoment.single ok122) (EdenMoment.single ok123)))
end TiltSeg0030
#print axioms TiltSeg0030.ready

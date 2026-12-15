import TiltDB
import TiltImport
import Zone0615
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1230

private noncomputable def pk4920 : Packet EdenMoment.prices 4920 Bundle0615.v0 :=
  witness% EdenMoment.prices 4920 Zone615.valid0 Bundle0615.v0
private theorem check4920 : test 4920 Bundle0615.v0 (EdenMoment.prices 4920) pk4920.result = true := by decide +kernel
theorem ok4920 : Done EdenMoment.prices 4920 := ⟨Bundle0615.v0,pk4920,check4920⟩

private noncomputable def pk4921 : Packet EdenMoment.prices 4921 Bundle0615.v1 :=
  witness% EdenMoment.prices 4921 Zone615.valid1 Bundle0615.v1
private theorem check4921 : test 4921 Bundle0615.v1 (EdenMoment.prices 4921) pk4921.result = true := by decide +kernel
theorem ok4921 : Done EdenMoment.prices 4921 := ⟨Bundle0615.v1,pk4921,check4921⟩

private noncomputable def pk4922 : Packet EdenMoment.prices 4922 Bundle0615.v2 :=
  witness% EdenMoment.prices 4922 Zone615.valid2 Bundle0615.v2
private theorem check4922 : test 4922 Bundle0615.v2 (EdenMoment.prices 4922) pk4922.result = true := by decide +kernel
theorem ok4922 : Done EdenMoment.prices 4922 := ⟨Bundle0615.v2,pk4922,check4922⟩

private noncomputable def pk4923 : Packet EdenMoment.prices 4923 Bundle0615.v3 :=
  witness% EdenMoment.prices 4923 Zone615.valid3 Bundle0615.v3
private theorem check4923 : test 4923 Bundle0615.v3 (EdenMoment.prices 4923) pk4923.result = true := by decide +kernel
theorem ok4923 : Done EdenMoment.prices 4923 := ⟨Bundle0615.v3,pk4923,check4923⟩
theorem ready : Complete prices 4920 4924 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4920) (EdenMoment.single ok4921)) (EdenMoment.merge (EdenMoment.single ok4922) (EdenMoment.single ok4923)))
end TiltSeg1230
#print axioms TiltSeg1230.ready

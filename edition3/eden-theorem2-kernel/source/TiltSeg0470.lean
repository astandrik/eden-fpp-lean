import TiltDB
import TiltImport
import Zone0235
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0470

private noncomputable def pk1880 : Packet EdenMoment.prices 1880 Bundle0235.v0 :=
  witness% EdenMoment.prices 1880 Zone235.valid0 Bundle0235.v0
private theorem check1880 : test 1880 Bundle0235.v0 (EdenMoment.prices 1880) pk1880.result = true := by decide +kernel
theorem ok1880 : Done EdenMoment.prices 1880 := ⟨Bundle0235.v0,pk1880,check1880⟩

private noncomputable def pk1881 : Packet EdenMoment.prices 1881 Bundle0235.v1 :=
  witness% EdenMoment.prices 1881 Zone235.valid1 Bundle0235.v1
private theorem check1881 : test 1881 Bundle0235.v1 (EdenMoment.prices 1881) pk1881.result = true := by decide +kernel
theorem ok1881 : Done EdenMoment.prices 1881 := ⟨Bundle0235.v1,pk1881,check1881⟩

private noncomputable def pk1882 : Packet EdenMoment.prices 1882 Bundle0235.v2 :=
  witness% EdenMoment.prices 1882 Zone235.valid2 Bundle0235.v2
private theorem check1882 : test 1882 Bundle0235.v2 (EdenMoment.prices 1882) pk1882.result = true := by decide +kernel
theorem ok1882 : Done EdenMoment.prices 1882 := ⟨Bundle0235.v2,pk1882,check1882⟩

private noncomputable def pk1883 : Packet EdenMoment.prices 1883 Bundle0235.v3 :=
  witness% EdenMoment.prices 1883 Zone235.valid3 Bundle0235.v3
private theorem check1883 : test 1883 Bundle0235.v3 (EdenMoment.prices 1883) pk1883.result = true := by decide +kernel
theorem ok1883 : Done EdenMoment.prices 1883 := ⟨Bundle0235.v3,pk1883,check1883⟩
theorem ready : Complete prices 1880 1884 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1880) (EdenMoment.single ok1881)) (EdenMoment.merge (EdenMoment.single ok1882) (EdenMoment.single ok1883)))
end TiltSeg0470
#print axioms TiltSeg0470.ready

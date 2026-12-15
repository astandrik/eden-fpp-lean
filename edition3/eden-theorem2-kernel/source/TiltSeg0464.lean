import TiltDB
import TiltImport
import Zone0232
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0464

private noncomputable def pk1856 : Packet EdenMoment.prices 1856 Bundle0232.v0 :=
  witness% EdenMoment.prices 1856 Zone232.valid0 Bundle0232.v0
private theorem check1856 : test 1856 Bundle0232.v0 (EdenMoment.prices 1856) pk1856.result = true := by decide +kernel
theorem ok1856 : Done EdenMoment.prices 1856 := ⟨Bundle0232.v0,pk1856,check1856⟩

private noncomputable def pk1857 : Packet EdenMoment.prices 1857 Bundle0232.v1 :=
  witness% EdenMoment.prices 1857 Zone232.valid1 Bundle0232.v1
private theorem check1857 : test 1857 Bundle0232.v1 (EdenMoment.prices 1857) pk1857.result = true := by decide +kernel
theorem ok1857 : Done EdenMoment.prices 1857 := ⟨Bundle0232.v1,pk1857,check1857⟩

private noncomputable def pk1858 : Packet EdenMoment.prices 1858 Bundle0232.v2 :=
  witness% EdenMoment.prices 1858 Zone232.valid2 Bundle0232.v2
private theorem check1858 : test 1858 Bundle0232.v2 (EdenMoment.prices 1858) pk1858.result = true := by decide +kernel
theorem ok1858 : Done EdenMoment.prices 1858 := ⟨Bundle0232.v2,pk1858,check1858⟩

private noncomputable def pk1859 : Packet EdenMoment.prices 1859 Bundle0232.v3 :=
  witness% EdenMoment.prices 1859 Zone232.valid3 Bundle0232.v3
private theorem check1859 : test 1859 Bundle0232.v3 (EdenMoment.prices 1859) pk1859.result = true := by decide +kernel
theorem ok1859 : Done EdenMoment.prices 1859 := ⟨Bundle0232.v3,pk1859,check1859⟩
theorem ready : Complete prices 1856 1860 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1856) (EdenMoment.single ok1857)) (EdenMoment.merge (EdenMoment.single ok1858) (EdenMoment.single ok1859)))
end TiltSeg0464
#print axioms TiltSeg0464.ready

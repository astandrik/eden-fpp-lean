import TiltDB
import TiltImport
import Zone0230
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0460

private noncomputable def pk1840 : Packet EdenMoment.prices 1840 Bundle0230.v0 :=
  witness% EdenMoment.prices 1840 Zone230.valid0 Bundle0230.v0
private theorem check1840 : test 1840 Bundle0230.v0 (EdenMoment.prices 1840) pk1840.result = true := by decide +kernel
theorem ok1840 : Done EdenMoment.prices 1840 := ⟨Bundle0230.v0,pk1840,check1840⟩

private noncomputable def pk1841 : Packet EdenMoment.prices 1841 Bundle0230.v1 :=
  witness% EdenMoment.prices 1841 Zone230.valid1 Bundle0230.v1
private theorem check1841 : test 1841 Bundle0230.v1 (EdenMoment.prices 1841) pk1841.result = true := by decide +kernel
theorem ok1841 : Done EdenMoment.prices 1841 := ⟨Bundle0230.v1,pk1841,check1841⟩

private noncomputable def pk1842 : Packet EdenMoment.prices 1842 Bundle0230.v2 :=
  witness% EdenMoment.prices 1842 Zone230.valid2 Bundle0230.v2
private theorem check1842 : test 1842 Bundle0230.v2 (EdenMoment.prices 1842) pk1842.result = true := by decide +kernel
theorem ok1842 : Done EdenMoment.prices 1842 := ⟨Bundle0230.v2,pk1842,check1842⟩

private noncomputable def pk1843 : Packet EdenMoment.prices 1843 Bundle0230.v3 :=
  witness% EdenMoment.prices 1843 Zone230.valid3 Bundle0230.v3
private theorem check1843 : test 1843 Bundle0230.v3 (EdenMoment.prices 1843) pk1843.result = true := by decide +kernel
theorem ok1843 : Done EdenMoment.prices 1843 := ⟨Bundle0230.v3,pk1843,check1843⟩
theorem ready : Complete prices 1840 1844 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1840) (EdenMoment.single ok1841)) (EdenMoment.merge (EdenMoment.single ok1842) (EdenMoment.single ok1843)))
end TiltSeg0460
#print axioms TiltSeg0460.ready

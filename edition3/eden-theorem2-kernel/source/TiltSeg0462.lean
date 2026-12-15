import TiltDB
import TiltImport
import Zone0231
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0462

private noncomputable def pk1848 : Packet EdenMoment.prices 1848 Bundle0231.v0 :=
  witness% EdenMoment.prices 1848 Zone231.valid0 Bundle0231.v0
private theorem check1848 : test 1848 Bundle0231.v0 (EdenMoment.prices 1848) pk1848.result = true := by decide +kernel
theorem ok1848 : Done EdenMoment.prices 1848 := ⟨Bundle0231.v0,pk1848,check1848⟩

private noncomputable def pk1849 : Packet EdenMoment.prices 1849 Bundle0231.v1 :=
  witness% EdenMoment.prices 1849 Zone231.valid1 Bundle0231.v1
private theorem check1849 : test 1849 Bundle0231.v1 (EdenMoment.prices 1849) pk1849.result = true := by decide +kernel
theorem ok1849 : Done EdenMoment.prices 1849 := ⟨Bundle0231.v1,pk1849,check1849⟩

private noncomputable def pk1850 : Packet EdenMoment.prices 1850 Bundle0231.v2 :=
  witness% EdenMoment.prices 1850 Zone231.valid2 Bundle0231.v2
private theorem check1850 : test 1850 Bundle0231.v2 (EdenMoment.prices 1850) pk1850.result = true := by decide +kernel
theorem ok1850 : Done EdenMoment.prices 1850 := ⟨Bundle0231.v2,pk1850,check1850⟩

private noncomputable def pk1851 : Packet EdenMoment.prices 1851 Bundle0231.v3 :=
  witness% EdenMoment.prices 1851 Zone231.valid3 Bundle0231.v3
private theorem check1851 : test 1851 Bundle0231.v3 (EdenMoment.prices 1851) pk1851.result = true := by decide +kernel
theorem ok1851 : Done EdenMoment.prices 1851 := ⟨Bundle0231.v3,pk1851,check1851⟩
theorem ready : Complete prices 1848 1852 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1848) (EdenMoment.single ok1849)) (EdenMoment.merge (EdenMoment.single ok1850) (EdenMoment.single ok1851)))
end TiltSeg0462
#print axioms TiltSeg0462.ready

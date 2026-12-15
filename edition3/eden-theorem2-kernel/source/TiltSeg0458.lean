import TiltDB
import TiltImport
import Zone0229
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0458

private noncomputable def pk1832 : Packet EdenMoment.prices 1832 Bundle0229.v0 :=
  witness% EdenMoment.prices 1832 Zone229.valid0 Bundle0229.v0
private theorem check1832 : test 1832 Bundle0229.v0 (EdenMoment.prices 1832) pk1832.result = true := by decide +kernel
theorem ok1832 : Done EdenMoment.prices 1832 := ⟨Bundle0229.v0,pk1832,check1832⟩

private noncomputable def pk1833 : Packet EdenMoment.prices 1833 Bundle0229.v1 :=
  witness% EdenMoment.prices 1833 Zone229.valid1 Bundle0229.v1
private theorem check1833 : test 1833 Bundle0229.v1 (EdenMoment.prices 1833) pk1833.result = true := by decide +kernel
theorem ok1833 : Done EdenMoment.prices 1833 := ⟨Bundle0229.v1,pk1833,check1833⟩

private noncomputable def pk1834 : Packet EdenMoment.prices 1834 Bundle0229.v2 :=
  witness% EdenMoment.prices 1834 Zone229.valid2 Bundle0229.v2
private theorem check1834 : test 1834 Bundle0229.v2 (EdenMoment.prices 1834) pk1834.result = true := by decide +kernel
theorem ok1834 : Done EdenMoment.prices 1834 := ⟨Bundle0229.v2,pk1834,check1834⟩

private noncomputable def pk1835 : Packet EdenMoment.prices 1835 Bundle0229.v3 :=
  witness% EdenMoment.prices 1835 Zone229.valid3 Bundle0229.v3
private theorem check1835 : test 1835 Bundle0229.v3 (EdenMoment.prices 1835) pk1835.result = true := by decide +kernel
theorem ok1835 : Done EdenMoment.prices 1835 := ⟨Bundle0229.v3,pk1835,check1835⟩
theorem ready : Complete prices 1832 1836 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1832) (EdenMoment.single ok1833)) (EdenMoment.merge (EdenMoment.single ok1834) (EdenMoment.single ok1835)))
end TiltSeg0458
#print axioms TiltSeg0458.ready

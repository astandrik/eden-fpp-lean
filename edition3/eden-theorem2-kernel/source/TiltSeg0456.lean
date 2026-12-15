import TiltDB
import TiltImport
import Zone0228
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0456

private noncomputable def pk1824 : Packet EdenMoment.prices 1824 Bundle0228.v0 :=
  witness% EdenMoment.prices 1824 Zone228.valid0 Bundle0228.v0
private theorem check1824 : test 1824 Bundle0228.v0 (EdenMoment.prices 1824) pk1824.result = true := by decide +kernel
theorem ok1824 : Done EdenMoment.prices 1824 := ⟨Bundle0228.v0,pk1824,check1824⟩

private noncomputable def pk1825 : Packet EdenMoment.prices 1825 Bundle0228.v1 :=
  witness% EdenMoment.prices 1825 Zone228.valid1 Bundle0228.v1
private theorem check1825 : test 1825 Bundle0228.v1 (EdenMoment.prices 1825) pk1825.result = true := by decide +kernel
theorem ok1825 : Done EdenMoment.prices 1825 := ⟨Bundle0228.v1,pk1825,check1825⟩

private noncomputable def pk1826 : Packet EdenMoment.prices 1826 Bundle0228.v2 :=
  witness% EdenMoment.prices 1826 Zone228.valid2 Bundle0228.v2
private theorem check1826 : test 1826 Bundle0228.v2 (EdenMoment.prices 1826) pk1826.result = true := by decide +kernel
theorem ok1826 : Done EdenMoment.prices 1826 := ⟨Bundle0228.v2,pk1826,check1826⟩

private noncomputable def pk1827 : Packet EdenMoment.prices 1827 Bundle0228.v3 :=
  witness% EdenMoment.prices 1827 Zone228.valid3 Bundle0228.v3
private theorem check1827 : test 1827 Bundle0228.v3 (EdenMoment.prices 1827) pk1827.result = true := by decide +kernel
theorem ok1827 : Done EdenMoment.prices 1827 := ⟨Bundle0228.v3,pk1827,check1827⟩
theorem ready : Complete prices 1824 1828 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1824) (EdenMoment.single ok1825)) (EdenMoment.merge (EdenMoment.single ok1826) (EdenMoment.single ok1827)))
end TiltSeg0456
#print axioms TiltSeg0456.ready

import TiltDB
import TiltImport
import Zone0227
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0454

private noncomputable def pk1816 : Packet EdenMoment.prices 1816 Bundle0227.v0 :=
  witness% EdenMoment.prices 1816 Zone227.valid0 Bundle0227.v0
private theorem check1816 : test 1816 Bundle0227.v0 (EdenMoment.prices 1816) pk1816.result = true := by decide +kernel
theorem ok1816 : Done EdenMoment.prices 1816 := ⟨Bundle0227.v0,pk1816,check1816⟩

private noncomputable def pk1817 : Packet EdenMoment.prices 1817 Bundle0227.v1 :=
  witness% EdenMoment.prices 1817 Zone227.valid1 Bundle0227.v1
private theorem check1817 : test 1817 Bundle0227.v1 (EdenMoment.prices 1817) pk1817.result = true := by decide +kernel
theorem ok1817 : Done EdenMoment.prices 1817 := ⟨Bundle0227.v1,pk1817,check1817⟩

private noncomputable def pk1818 : Packet EdenMoment.prices 1818 Bundle0227.v2 :=
  witness% EdenMoment.prices 1818 Zone227.valid2 Bundle0227.v2
private theorem check1818 : test 1818 Bundle0227.v2 (EdenMoment.prices 1818) pk1818.result = true := by decide +kernel
theorem ok1818 : Done EdenMoment.prices 1818 := ⟨Bundle0227.v2,pk1818,check1818⟩

private noncomputable def pk1819 : Packet EdenMoment.prices 1819 Bundle0227.v3 :=
  witness% EdenMoment.prices 1819 Zone227.valid3 Bundle0227.v3
private theorem check1819 : test 1819 Bundle0227.v3 (EdenMoment.prices 1819) pk1819.result = true := by decide +kernel
theorem ok1819 : Done EdenMoment.prices 1819 := ⟨Bundle0227.v3,pk1819,check1819⟩
theorem ready : Complete prices 1816 1820 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1816) (EdenMoment.single ok1817)) (EdenMoment.merge (EdenMoment.single ok1818) (EdenMoment.single ok1819)))
end TiltSeg0454
#print axioms TiltSeg0454.ready

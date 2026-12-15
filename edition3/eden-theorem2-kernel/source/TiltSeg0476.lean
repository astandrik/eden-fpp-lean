import TiltDB
import TiltImport
import Zone0238
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0476

private noncomputable def pk1904 : Packet EdenMoment.prices 1904 Bundle0238.v0 :=
  witness% EdenMoment.prices 1904 Zone238.valid0 Bundle0238.v0
private theorem check1904 : test 1904 Bundle0238.v0 (EdenMoment.prices 1904) pk1904.result = true := by decide +kernel
theorem ok1904 : Done EdenMoment.prices 1904 := ⟨Bundle0238.v0,pk1904,check1904⟩

private noncomputable def pk1905 : Packet EdenMoment.prices 1905 Bundle0238.v1 :=
  witness% EdenMoment.prices 1905 Zone238.valid1 Bundle0238.v1
private theorem check1905 : test 1905 Bundle0238.v1 (EdenMoment.prices 1905) pk1905.result = true := by decide +kernel
theorem ok1905 : Done EdenMoment.prices 1905 := ⟨Bundle0238.v1,pk1905,check1905⟩

private noncomputable def pk1906 : Packet EdenMoment.prices 1906 Bundle0238.v2 :=
  witness% EdenMoment.prices 1906 Zone238.valid2 Bundle0238.v2
private theorem check1906 : test 1906 Bundle0238.v2 (EdenMoment.prices 1906) pk1906.result = true := by decide +kernel
theorem ok1906 : Done EdenMoment.prices 1906 := ⟨Bundle0238.v2,pk1906,check1906⟩

private noncomputable def pk1907 : Packet EdenMoment.prices 1907 Bundle0238.v3 :=
  witness% EdenMoment.prices 1907 Zone238.valid3 Bundle0238.v3
private theorem check1907 : test 1907 Bundle0238.v3 (EdenMoment.prices 1907) pk1907.result = true := by decide +kernel
theorem ok1907 : Done EdenMoment.prices 1907 := ⟨Bundle0238.v3,pk1907,check1907⟩
theorem ready : Complete prices 1904 1908 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1904) (EdenMoment.single ok1905)) (EdenMoment.merge (EdenMoment.single ok1906) (EdenMoment.single ok1907)))
end TiltSeg0476
#print axioms TiltSeg0476.ready

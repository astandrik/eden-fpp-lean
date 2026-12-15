import TiltDB
import TiltImport
import Zone0236
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0473

private noncomputable def pk1892 : Packet EdenMoment.prices 1892 Bundle0236.v4 :=
  witness% EdenMoment.prices 1892 Zone236.valid4 Bundle0236.v4
private theorem check1892 : test 1892 Bundle0236.v4 (EdenMoment.prices 1892) pk1892.result = true := by decide +kernel
theorem ok1892 : Done EdenMoment.prices 1892 := ⟨Bundle0236.v4,pk1892,check1892⟩

private noncomputable def pk1893 : Packet EdenMoment.prices 1893 Bundle0236.v5 :=
  witness% EdenMoment.prices 1893 Zone236.valid5 Bundle0236.v5
private theorem check1893 : test 1893 Bundle0236.v5 (EdenMoment.prices 1893) pk1893.result = true := by decide +kernel
theorem ok1893 : Done EdenMoment.prices 1893 := ⟨Bundle0236.v5,pk1893,check1893⟩

private noncomputable def pk1894 : Packet EdenMoment.prices 1894 Bundle0236.v6 :=
  witness% EdenMoment.prices 1894 Zone236.valid6 Bundle0236.v6
private theorem check1894 : test 1894 Bundle0236.v6 (EdenMoment.prices 1894) pk1894.result = true := by decide +kernel
theorem ok1894 : Done EdenMoment.prices 1894 := ⟨Bundle0236.v6,pk1894,check1894⟩

private noncomputable def pk1895 : Packet EdenMoment.prices 1895 Bundle0236.v7 :=
  witness% EdenMoment.prices 1895 Zone236.valid7 Bundle0236.v7
private theorem check1895 : test 1895 Bundle0236.v7 (EdenMoment.prices 1895) pk1895.result = true := by decide +kernel
theorem ok1895 : Done EdenMoment.prices 1895 := ⟨Bundle0236.v7,pk1895,check1895⟩
theorem ready : Complete prices 1892 1896 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1892) (EdenMoment.single ok1893)) (EdenMoment.merge (EdenMoment.single ok1894) (EdenMoment.single ok1895)))
end TiltSeg0473
#print axioms TiltSeg0473.ready

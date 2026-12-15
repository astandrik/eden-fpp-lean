import TiltDB
import TiltImport
import Zone0037
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0075

private noncomputable def pk300 : Packet EdenMoment.prices 300 Bundle0037.v4 :=
  witness% EdenMoment.prices 300 Zone37.valid4 Bundle0037.v4
private theorem check300 : test 300 Bundle0037.v4 (EdenMoment.prices 300) pk300.result = true := by decide +kernel
theorem ok300 : Done EdenMoment.prices 300 := ⟨Bundle0037.v4,pk300,check300⟩

private noncomputable def pk301 : Packet EdenMoment.prices 301 Bundle0037.v5 :=
  witness% EdenMoment.prices 301 Zone37.valid5 Bundle0037.v5
private theorem check301 : test 301 Bundle0037.v5 (EdenMoment.prices 301) pk301.result = true := by decide +kernel
theorem ok301 : Done EdenMoment.prices 301 := ⟨Bundle0037.v5,pk301,check301⟩

private noncomputable def pk302 : Packet EdenMoment.prices 302 Bundle0037.v6 :=
  witness% EdenMoment.prices 302 Zone37.valid6 Bundle0037.v6
private theorem check302 : test 302 Bundle0037.v6 (EdenMoment.prices 302) pk302.result = true := by decide +kernel
theorem ok302 : Done EdenMoment.prices 302 := ⟨Bundle0037.v6,pk302,check302⟩

private noncomputable def pk303 : Packet EdenMoment.prices 303 Bundle0037.v7 :=
  witness% EdenMoment.prices 303 Zone37.valid7 Bundle0037.v7
private theorem check303 : test 303 Bundle0037.v7 (EdenMoment.prices 303) pk303.result = true := by decide +kernel
theorem ok303 : Done EdenMoment.prices 303 := ⟨Bundle0037.v7,pk303,check303⟩
theorem ready : Complete prices 300 304 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok300) (EdenMoment.single ok301)) (EdenMoment.merge (EdenMoment.single ok302) (EdenMoment.single ok303)))
end TiltSeg0075
#print axioms TiltSeg0075.ready

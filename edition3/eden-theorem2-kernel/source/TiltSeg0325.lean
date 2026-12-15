import TiltDB
import TiltImport
import Zone0162
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0325

private noncomputable def pk1300 : Packet EdenMoment.prices 1300 Bundle0162.v4 :=
  witness% EdenMoment.prices 1300 Zone162.valid4 Bundle0162.v4
private theorem check1300 : test 1300 Bundle0162.v4 (EdenMoment.prices 1300) pk1300.result = true := by decide +kernel
theorem ok1300 : Done EdenMoment.prices 1300 := ⟨Bundle0162.v4,pk1300,check1300⟩

private noncomputable def pk1301 : Packet EdenMoment.prices 1301 Bundle0162.v5 :=
  witness% EdenMoment.prices 1301 Zone162.valid5 Bundle0162.v5
private theorem check1301 : test 1301 Bundle0162.v5 (EdenMoment.prices 1301) pk1301.result = true := by decide +kernel
theorem ok1301 : Done EdenMoment.prices 1301 := ⟨Bundle0162.v5,pk1301,check1301⟩

private noncomputable def pk1302 : Packet EdenMoment.prices 1302 Bundle0162.v6 :=
  witness% EdenMoment.prices 1302 Zone162.valid6 Bundle0162.v6
private theorem check1302 : test 1302 Bundle0162.v6 (EdenMoment.prices 1302) pk1302.result = true := by decide +kernel
theorem ok1302 : Done EdenMoment.prices 1302 := ⟨Bundle0162.v6,pk1302,check1302⟩

private noncomputable def pk1303 : Packet EdenMoment.prices 1303 Bundle0162.v7 :=
  witness% EdenMoment.prices 1303 Zone162.valid7 Bundle0162.v7
private theorem check1303 : test 1303 Bundle0162.v7 (EdenMoment.prices 1303) pk1303.result = true := by decide +kernel
theorem ok1303 : Done EdenMoment.prices 1303 := ⟨Bundle0162.v7,pk1303,check1303⟩
theorem ready : Complete prices 1300 1304 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1300) (EdenMoment.single ok1301)) (EdenMoment.merge (EdenMoment.single ok1302) (EdenMoment.single ok1303)))
end TiltSeg0325
#print axioms TiltSeg0325.ready

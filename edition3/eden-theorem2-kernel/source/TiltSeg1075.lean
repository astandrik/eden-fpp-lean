import TiltDB
import TiltImport
import Zone0537
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1075

private noncomputable def pk4300 : Packet EdenMoment.prices 4300 Bundle0537.v4 :=
  witness% EdenMoment.prices 4300 Zone537.valid4 Bundle0537.v4
private theorem check4300 : test 4300 Bundle0537.v4 (EdenMoment.prices 4300) pk4300.result = true := by decide +kernel
theorem ok4300 : Done EdenMoment.prices 4300 := ⟨Bundle0537.v4,pk4300,check4300⟩

private noncomputable def pk4301 : Packet EdenMoment.prices 4301 Bundle0537.v5 :=
  witness% EdenMoment.prices 4301 Zone537.valid5 Bundle0537.v5
private theorem check4301 : test 4301 Bundle0537.v5 (EdenMoment.prices 4301) pk4301.result = true := by decide +kernel
theorem ok4301 : Done EdenMoment.prices 4301 := ⟨Bundle0537.v5,pk4301,check4301⟩

private noncomputable def pk4302 : Packet EdenMoment.prices 4302 Bundle0537.v6 :=
  witness% EdenMoment.prices 4302 Zone537.valid6 Bundle0537.v6
private theorem check4302 : test 4302 Bundle0537.v6 (EdenMoment.prices 4302) pk4302.result = true := by decide +kernel
theorem ok4302 : Done EdenMoment.prices 4302 := ⟨Bundle0537.v6,pk4302,check4302⟩

private noncomputable def pk4303 : Packet EdenMoment.prices 4303 Bundle0537.v7 :=
  witness% EdenMoment.prices 4303 Zone537.valid7 Bundle0537.v7
private theorem check4303 : test 4303 Bundle0537.v7 (EdenMoment.prices 4303) pk4303.result = true := by decide +kernel
theorem ok4303 : Done EdenMoment.prices 4303 := ⟨Bundle0537.v7,pk4303,check4303⟩
theorem ready : Complete prices 4300 4304 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4300) (EdenMoment.single ok4301)) (EdenMoment.merge (EdenMoment.single ok4302) (EdenMoment.single ok4303)))
end TiltSeg1075
#print axioms TiltSeg1075.ready

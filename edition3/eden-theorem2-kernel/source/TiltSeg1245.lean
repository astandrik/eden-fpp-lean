import TiltDB
import TiltImport
import Zone0622
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1245

private noncomputable def pk4980 : Packet EdenMoment.prices 4980 Bundle0622.v4 :=
  witness% EdenMoment.prices 4980 Zone622.valid4 Bundle0622.v4
private theorem check4980 : test 4980 Bundle0622.v4 (EdenMoment.prices 4980) pk4980.result = true := by decide +kernel
theorem ok4980 : Done EdenMoment.prices 4980 := ⟨Bundle0622.v4,pk4980,check4980⟩

private noncomputable def pk4981 : Packet EdenMoment.prices 4981 Bundle0622.v5 :=
  witness% EdenMoment.prices 4981 Zone622.valid5 Bundle0622.v5
private theorem check4981 : test 4981 Bundle0622.v5 (EdenMoment.prices 4981) pk4981.result = true := by decide +kernel
theorem ok4981 : Done EdenMoment.prices 4981 := ⟨Bundle0622.v5,pk4981,check4981⟩

private noncomputable def pk4982 : Packet EdenMoment.prices 4982 Bundle0622.v6 :=
  witness% EdenMoment.prices 4982 Zone622.valid6 Bundle0622.v6
private theorem check4982 : test 4982 Bundle0622.v6 (EdenMoment.prices 4982) pk4982.result = true := by decide +kernel
theorem ok4982 : Done EdenMoment.prices 4982 := ⟨Bundle0622.v6,pk4982,check4982⟩

private noncomputable def pk4983 : Packet EdenMoment.prices 4983 Bundle0622.v7 :=
  witness% EdenMoment.prices 4983 Zone622.valid7 Bundle0622.v7
private theorem check4983 : test 4983 Bundle0622.v7 (EdenMoment.prices 4983) pk4983.result = true := by decide +kernel
theorem ok4983 : Done EdenMoment.prices 4983 := ⟨Bundle0622.v7,pk4983,check4983⟩
theorem ready : Complete prices 4980 4984 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4980) (EdenMoment.single ok4981)) (EdenMoment.merge (EdenMoment.single ok4982) (EdenMoment.single ok4983)))
end TiltSeg1245
#print axioms TiltSeg1245.ready

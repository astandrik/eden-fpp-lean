import TiltDB
import TiltImport
import Zone0110
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0221

private noncomputable def pk884 : Packet EdenMoment.prices 884 Bundle0110.v4 :=
  witness% EdenMoment.prices 884 Zone110.valid4 Bundle0110.v4
private theorem check884 : test 884 Bundle0110.v4 (EdenMoment.prices 884) pk884.result = true := by decide +kernel
theorem ok884 : Done EdenMoment.prices 884 := ⟨Bundle0110.v4,pk884,check884⟩

private noncomputable def pk885 : Packet EdenMoment.prices 885 Bundle0110.v5 :=
  witness% EdenMoment.prices 885 Zone110.valid5 Bundle0110.v5
private theorem check885 : test 885 Bundle0110.v5 (EdenMoment.prices 885) pk885.result = true := by decide +kernel
theorem ok885 : Done EdenMoment.prices 885 := ⟨Bundle0110.v5,pk885,check885⟩

private noncomputable def pk886 : Packet EdenMoment.prices 886 Bundle0110.v6 :=
  witness% EdenMoment.prices 886 Zone110.valid6 Bundle0110.v6
private theorem check886 : test 886 Bundle0110.v6 (EdenMoment.prices 886) pk886.result = true := by decide +kernel
theorem ok886 : Done EdenMoment.prices 886 := ⟨Bundle0110.v6,pk886,check886⟩

private noncomputable def pk887 : Packet EdenMoment.prices 887 Bundle0110.v7 :=
  witness% EdenMoment.prices 887 Zone110.valid7 Bundle0110.v7
private theorem check887 : test 887 Bundle0110.v7 (EdenMoment.prices 887) pk887.result = true := by decide +kernel
theorem ok887 : Done EdenMoment.prices 887 := ⟨Bundle0110.v7,pk887,check887⟩
theorem ready : Complete prices 884 888 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok884) (EdenMoment.single ok885)) (EdenMoment.merge (EdenMoment.single ok886) (EdenMoment.single ok887)))
end TiltSeg0221
#print axioms TiltSeg0221.ready

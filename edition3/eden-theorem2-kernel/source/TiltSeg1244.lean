import TiltDB
import TiltImport
import Zone0622
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1244

private noncomputable def pk4976 : Packet EdenMoment.prices 4976 Bundle0622.v0 :=
  witness% EdenMoment.prices 4976 Zone622.valid0 Bundle0622.v0
private theorem check4976 : test 4976 Bundle0622.v0 (EdenMoment.prices 4976) pk4976.result = true := by decide +kernel
theorem ok4976 : Done EdenMoment.prices 4976 := ⟨Bundle0622.v0,pk4976,check4976⟩

private noncomputable def pk4977 : Packet EdenMoment.prices 4977 Bundle0622.v1 :=
  witness% EdenMoment.prices 4977 Zone622.valid1 Bundle0622.v1
private theorem check4977 : test 4977 Bundle0622.v1 (EdenMoment.prices 4977) pk4977.result = true := by decide +kernel
theorem ok4977 : Done EdenMoment.prices 4977 := ⟨Bundle0622.v1,pk4977,check4977⟩

private noncomputable def pk4978 : Packet EdenMoment.prices 4978 Bundle0622.v2 :=
  witness% EdenMoment.prices 4978 Zone622.valid2 Bundle0622.v2
private theorem check4978 : test 4978 Bundle0622.v2 (EdenMoment.prices 4978) pk4978.result = true := by decide +kernel
theorem ok4978 : Done EdenMoment.prices 4978 := ⟨Bundle0622.v2,pk4978,check4978⟩

private noncomputable def pk4979 : Packet EdenMoment.prices 4979 Bundle0622.v3 :=
  witness% EdenMoment.prices 4979 Zone622.valid3 Bundle0622.v3
private theorem check4979 : test 4979 Bundle0622.v3 (EdenMoment.prices 4979) pk4979.result = true := by decide +kernel
theorem ok4979 : Done EdenMoment.prices 4979 := ⟨Bundle0622.v3,pk4979,check4979⟩
theorem ready : Complete prices 4976 4980 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4976) (EdenMoment.single ok4977)) (EdenMoment.merge (EdenMoment.single ok4978) (EdenMoment.single ok4979)))
end TiltSeg1244
#print axioms TiltSeg1244.ready

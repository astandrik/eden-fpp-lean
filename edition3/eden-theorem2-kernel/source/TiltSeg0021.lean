import TiltDB
import TiltImport
import Zone0010
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0021

private noncomputable def pk84 : Packet EdenMoment.prices 84 Bundle0010.v4 :=
  witness% EdenMoment.prices 84 Zone10.valid4 Bundle0010.v4
private theorem check84 : test 84 Bundle0010.v4 (EdenMoment.prices 84) pk84.result = true := by decide +kernel
theorem ok84 : Done EdenMoment.prices 84 := ⟨Bundle0010.v4,pk84,check84⟩

private noncomputable def pk85 : Packet EdenMoment.prices 85 Bundle0010.v5 :=
  witness% EdenMoment.prices 85 Zone10.valid5 Bundle0010.v5
private theorem check85 : test 85 Bundle0010.v5 (EdenMoment.prices 85) pk85.result = true := by decide +kernel
theorem ok85 : Done EdenMoment.prices 85 := ⟨Bundle0010.v5,pk85,check85⟩

private noncomputable def pk86 : Packet EdenMoment.prices 86 Bundle0010.v6 :=
  witness% EdenMoment.prices 86 Zone10.valid6 Bundle0010.v6
private theorem check86 : test 86 Bundle0010.v6 (EdenMoment.prices 86) pk86.result = true := by decide +kernel
theorem ok86 : Done EdenMoment.prices 86 := ⟨Bundle0010.v6,pk86,check86⟩

private noncomputable def pk87 : Packet EdenMoment.prices 87 Bundle0010.v7 :=
  witness% EdenMoment.prices 87 Zone10.valid7 Bundle0010.v7
private theorem check87 : test 87 Bundle0010.v7 (EdenMoment.prices 87) pk87.result = true := by decide +kernel
theorem ok87 : Done EdenMoment.prices 87 := ⟨Bundle0010.v7,pk87,check87⟩
theorem ready : Complete prices 84 88 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok84) (EdenMoment.single ok85)) (EdenMoment.merge (EdenMoment.single ok86) (EdenMoment.single ok87)))
end TiltSeg0021
#print axioms TiltSeg0021.ready

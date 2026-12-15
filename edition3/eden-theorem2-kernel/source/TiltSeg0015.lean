import TiltDB
import TiltImport
import Zone0007
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0015

private noncomputable def pk60 : Packet EdenMoment.prices 60 Bundle0007.v4 :=
  witness% EdenMoment.prices 60 Zone7.valid4 Bundle0007.v4
private theorem check60 : test 60 Bundle0007.v4 (EdenMoment.prices 60) pk60.result = true := by decide +kernel
theorem ok60 : Done EdenMoment.prices 60 := ⟨Bundle0007.v4,pk60,check60⟩

private noncomputable def pk61 : Packet EdenMoment.prices 61 Bundle0007.v5 :=
  witness% EdenMoment.prices 61 Zone7.valid5 Bundle0007.v5
private theorem check61 : test 61 Bundle0007.v5 (EdenMoment.prices 61) pk61.result = true := by decide +kernel
theorem ok61 : Done EdenMoment.prices 61 := ⟨Bundle0007.v5,pk61,check61⟩

private noncomputable def pk62 : Packet EdenMoment.prices 62 Bundle0007.v6 :=
  witness% EdenMoment.prices 62 Zone7.valid6 Bundle0007.v6
private theorem check62 : test 62 Bundle0007.v6 (EdenMoment.prices 62) pk62.result = true := by decide +kernel
theorem ok62 : Done EdenMoment.prices 62 := ⟨Bundle0007.v6,pk62,check62⟩

private noncomputable def pk63 : Packet EdenMoment.prices 63 Bundle0007.v7 :=
  witness% EdenMoment.prices 63 Zone7.valid7 Bundle0007.v7
private theorem check63 : test 63 Bundle0007.v7 (EdenMoment.prices 63) pk63.result = true := by decide +kernel
theorem ok63 : Done EdenMoment.prices 63 := ⟨Bundle0007.v7,pk63,check63⟩
theorem ready : Complete prices 60 64 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok60) (EdenMoment.single ok61)) (EdenMoment.merge (EdenMoment.single ok62) (EdenMoment.single ok63)))
end TiltSeg0015
#print axioms TiltSeg0015.ready

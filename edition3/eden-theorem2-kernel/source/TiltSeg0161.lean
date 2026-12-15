import TiltDB
import TiltImport
import Zone0080
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0161

private noncomputable def pk644 : Packet EdenMoment.prices 644 Bundle0080.v4 :=
  witness% EdenMoment.prices 644 Zone80.valid4 Bundle0080.v4
private theorem check644 : test 644 Bundle0080.v4 (EdenMoment.prices 644) pk644.result = true := by decide +kernel
theorem ok644 : Done EdenMoment.prices 644 := ⟨Bundle0080.v4,pk644,check644⟩

private noncomputable def pk645 : Packet EdenMoment.prices 645 Bundle0080.v5 :=
  witness% EdenMoment.prices 645 Zone80.valid5 Bundle0080.v5
private theorem check645 : test 645 Bundle0080.v5 (EdenMoment.prices 645) pk645.result = true := by decide +kernel
theorem ok645 : Done EdenMoment.prices 645 := ⟨Bundle0080.v5,pk645,check645⟩

private noncomputable def pk646 : Packet EdenMoment.prices 646 Bundle0080.v6 :=
  witness% EdenMoment.prices 646 Zone80.valid6 Bundle0080.v6
private theorem check646 : test 646 Bundle0080.v6 (EdenMoment.prices 646) pk646.result = true := by decide +kernel
theorem ok646 : Done EdenMoment.prices 646 := ⟨Bundle0080.v6,pk646,check646⟩

private noncomputable def pk647 : Packet EdenMoment.prices 647 Bundle0080.v7 :=
  witness% EdenMoment.prices 647 Zone80.valid7 Bundle0080.v7
private theorem check647 : test 647 Bundle0080.v7 (EdenMoment.prices 647) pk647.result = true := by decide +kernel
theorem ok647 : Done EdenMoment.prices 647 := ⟨Bundle0080.v7,pk647,check647⟩
theorem ready : Complete prices 644 648 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok644) (EdenMoment.single ok645)) (EdenMoment.merge (EdenMoment.single ok646) (EdenMoment.single ok647)))
end TiltSeg0161
#print axioms TiltSeg0161.ready

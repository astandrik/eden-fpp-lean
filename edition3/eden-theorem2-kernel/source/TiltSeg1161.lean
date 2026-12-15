import TiltDB
import TiltImport
import Zone0580
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1161

private noncomputable def pk4644 : Packet EdenMoment.prices 4644 Bundle0580.v4 :=
  witness% EdenMoment.prices 4644 Zone580.valid4 Bundle0580.v4
private theorem check4644 : test 4644 Bundle0580.v4 (EdenMoment.prices 4644) pk4644.result = true := by decide +kernel
theorem ok4644 : Done EdenMoment.prices 4644 := ⟨Bundle0580.v4,pk4644,check4644⟩

private noncomputable def pk4645 : Packet EdenMoment.prices 4645 Bundle0580.v5 :=
  witness% EdenMoment.prices 4645 Zone580.valid5 Bundle0580.v5
private theorem check4645 : test 4645 Bundle0580.v5 (EdenMoment.prices 4645) pk4645.result = true := by decide +kernel
theorem ok4645 : Done EdenMoment.prices 4645 := ⟨Bundle0580.v5,pk4645,check4645⟩

private noncomputable def pk4646 : Packet EdenMoment.prices 4646 Bundle0580.v6 :=
  witness% EdenMoment.prices 4646 Zone580.valid6 Bundle0580.v6
private theorem check4646 : test 4646 Bundle0580.v6 (EdenMoment.prices 4646) pk4646.result = true := by decide +kernel
theorem ok4646 : Done EdenMoment.prices 4646 := ⟨Bundle0580.v6,pk4646,check4646⟩

private noncomputable def pk4647 : Packet EdenMoment.prices 4647 Bundle0580.v7 :=
  witness% EdenMoment.prices 4647 Zone580.valid7 Bundle0580.v7
private theorem check4647 : test 4647 Bundle0580.v7 (EdenMoment.prices 4647) pk4647.result = true := by decide +kernel
theorem ok4647 : Done EdenMoment.prices 4647 := ⟨Bundle0580.v7,pk4647,check4647⟩
theorem ready : Complete prices 4644 4648 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4644) (EdenMoment.single ok4645)) (EdenMoment.merge (EdenMoment.single ok4646) (EdenMoment.single ok4647)))
end TiltSeg1161
#print axioms TiltSeg1161.ready

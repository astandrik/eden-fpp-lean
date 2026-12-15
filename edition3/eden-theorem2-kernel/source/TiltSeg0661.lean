import TiltDB
import TiltImport
import Zone0330
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0661

private noncomputable def pk2644 : Packet EdenMoment.prices 2644 Bundle0330.v4 :=
  witness% EdenMoment.prices 2644 Zone330.valid4 Bundle0330.v4
private theorem check2644 : test 2644 Bundle0330.v4 (EdenMoment.prices 2644) pk2644.result = true := by decide +kernel
theorem ok2644 : Done EdenMoment.prices 2644 := ⟨Bundle0330.v4,pk2644,check2644⟩

private noncomputable def pk2645 : Packet EdenMoment.prices 2645 Bundle0330.v5 :=
  witness% EdenMoment.prices 2645 Zone330.valid5 Bundle0330.v5
private theorem check2645 : test 2645 Bundle0330.v5 (EdenMoment.prices 2645) pk2645.result = true := by decide +kernel
theorem ok2645 : Done EdenMoment.prices 2645 := ⟨Bundle0330.v5,pk2645,check2645⟩

private noncomputable def pk2646 : Packet EdenMoment.prices 2646 Bundle0330.v6 :=
  witness% EdenMoment.prices 2646 Zone330.valid6 Bundle0330.v6
private theorem check2646 : test 2646 Bundle0330.v6 (EdenMoment.prices 2646) pk2646.result = true := by decide +kernel
theorem ok2646 : Done EdenMoment.prices 2646 := ⟨Bundle0330.v6,pk2646,check2646⟩

private noncomputable def pk2647 : Packet EdenMoment.prices 2647 Bundle0330.v7 :=
  witness% EdenMoment.prices 2647 Zone330.valid7 Bundle0330.v7
private theorem check2647 : test 2647 Bundle0330.v7 (EdenMoment.prices 2647) pk2647.result = true := by decide +kernel
theorem ok2647 : Done EdenMoment.prices 2647 := ⟨Bundle0330.v7,pk2647,check2647⟩
theorem ready : Complete prices 2644 2648 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2644) (EdenMoment.single ok2645)) (EdenMoment.merge (EdenMoment.single ok2646) (EdenMoment.single ok2647)))
end TiltSeg0661
#print axioms TiltSeg0661.ready

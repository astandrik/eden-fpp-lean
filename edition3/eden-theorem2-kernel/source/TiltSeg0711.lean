import TiltDB
import TiltImport
import Zone0355
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0711

private noncomputable def pk2844 : Packet EdenMoment.prices 2844 Bundle0355.v4 :=
  witness% EdenMoment.prices 2844 Zone355.valid4 Bundle0355.v4
private theorem check2844 : test 2844 Bundle0355.v4 (EdenMoment.prices 2844) pk2844.result = true := by decide +kernel
theorem ok2844 : Done EdenMoment.prices 2844 := ⟨Bundle0355.v4,pk2844,check2844⟩

private noncomputable def pk2845 : Packet EdenMoment.prices 2845 Bundle0355.v5 :=
  witness% EdenMoment.prices 2845 Zone355.valid5 Bundle0355.v5
private theorem check2845 : test 2845 Bundle0355.v5 (EdenMoment.prices 2845) pk2845.result = true := by decide +kernel
theorem ok2845 : Done EdenMoment.prices 2845 := ⟨Bundle0355.v5,pk2845,check2845⟩

private noncomputable def pk2846 : Packet EdenMoment.prices 2846 Bundle0355.v6 :=
  witness% EdenMoment.prices 2846 Zone355.valid6 Bundle0355.v6
private theorem check2846 : test 2846 Bundle0355.v6 (EdenMoment.prices 2846) pk2846.result = true := by decide +kernel
theorem ok2846 : Done EdenMoment.prices 2846 := ⟨Bundle0355.v6,pk2846,check2846⟩

private noncomputable def pk2847 : Packet EdenMoment.prices 2847 Bundle0355.v7 :=
  witness% EdenMoment.prices 2847 Zone355.valid7 Bundle0355.v7
private theorem check2847 : test 2847 Bundle0355.v7 (EdenMoment.prices 2847) pk2847.result = true := by decide +kernel
theorem ok2847 : Done EdenMoment.prices 2847 := ⟨Bundle0355.v7,pk2847,check2847⟩
theorem ready : Complete prices 2844 2848 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2844) (EdenMoment.single ok2845)) (EdenMoment.merge (EdenMoment.single ok2846) (EdenMoment.single ok2847)))
end TiltSeg0711
#print axioms TiltSeg0711.ready

import TiltDB
import TiltImport
import Zone0363
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0727

private noncomputable def pk2908 : Packet EdenMoment.prices 2908 Bundle0363.v4 :=
  witness% EdenMoment.prices 2908 Zone363.valid4 Bundle0363.v4
private theorem check2908 : test 2908 Bundle0363.v4 (EdenMoment.prices 2908) pk2908.result = true := by decide +kernel
theorem ok2908 : Done EdenMoment.prices 2908 := ⟨Bundle0363.v4,pk2908,check2908⟩

private noncomputable def pk2909 : Packet EdenMoment.prices 2909 Bundle0363.v5 :=
  witness% EdenMoment.prices 2909 Zone363.valid5 Bundle0363.v5
private theorem check2909 : test 2909 Bundle0363.v5 (EdenMoment.prices 2909) pk2909.result = true := by decide +kernel
theorem ok2909 : Done EdenMoment.prices 2909 := ⟨Bundle0363.v5,pk2909,check2909⟩

private noncomputable def pk2910 : Packet EdenMoment.prices 2910 Bundle0363.v6 :=
  witness% EdenMoment.prices 2910 Zone363.valid6 Bundle0363.v6
private theorem check2910 : test 2910 Bundle0363.v6 (EdenMoment.prices 2910) pk2910.result = true := by decide +kernel
theorem ok2910 : Done EdenMoment.prices 2910 := ⟨Bundle0363.v6,pk2910,check2910⟩

private noncomputable def pk2911 : Packet EdenMoment.prices 2911 Bundle0363.v7 :=
  witness% EdenMoment.prices 2911 Zone363.valid7 Bundle0363.v7
private theorem check2911 : test 2911 Bundle0363.v7 (EdenMoment.prices 2911) pk2911.result = true := by decide +kernel
theorem ok2911 : Done EdenMoment.prices 2911 := ⟨Bundle0363.v7,pk2911,check2911⟩
theorem ready : Complete prices 2908 2912 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2908) (EdenMoment.single ok2909)) (EdenMoment.merge (EdenMoment.single ok2910) (EdenMoment.single ok2911)))
end TiltSeg0727
#print axioms TiltSeg0727.ready

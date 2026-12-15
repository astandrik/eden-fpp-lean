import TiltDB
import TiltImport
import Zone0363
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0726

private noncomputable def pk2904 : Packet EdenMoment.prices 2904 Bundle0363.v0 :=
  witness% EdenMoment.prices 2904 Zone363.valid0 Bundle0363.v0
private theorem check2904 : test 2904 Bundle0363.v0 (EdenMoment.prices 2904) pk2904.result = true := by decide +kernel
theorem ok2904 : Done EdenMoment.prices 2904 := ⟨Bundle0363.v0,pk2904,check2904⟩

private noncomputable def pk2905 : Packet EdenMoment.prices 2905 Bundle0363.v1 :=
  witness% EdenMoment.prices 2905 Zone363.valid1 Bundle0363.v1
private theorem check2905 : test 2905 Bundle0363.v1 (EdenMoment.prices 2905) pk2905.result = true := by decide +kernel
theorem ok2905 : Done EdenMoment.prices 2905 := ⟨Bundle0363.v1,pk2905,check2905⟩

private noncomputable def pk2906 : Packet EdenMoment.prices 2906 Bundle0363.v2 :=
  witness% EdenMoment.prices 2906 Zone363.valid2 Bundle0363.v2
private theorem check2906 : test 2906 Bundle0363.v2 (EdenMoment.prices 2906) pk2906.result = true := by decide +kernel
theorem ok2906 : Done EdenMoment.prices 2906 := ⟨Bundle0363.v2,pk2906,check2906⟩

private noncomputable def pk2907 : Packet EdenMoment.prices 2907 Bundle0363.v3 :=
  witness% EdenMoment.prices 2907 Zone363.valid3 Bundle0363.v3
private theorem check2907 : test 2907 Bundle0363.v3 (EdenMoment.prices 2907) pk2907.result = true := by decide +kernel
theorem ok2907 : Done EdenMoment.prices 2907 := ⟨Bundle0363.v3,pk2907,check2907⟩
theorem ready : Complete prices 2904 2908 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2904) (EdenMoment.single ok2905)) (EdenMoment.merge (EdenMoment.single ok2906) (EdenMoment.single ok2907)))
end TiltSeg0726
#print axioms TiltSeg0726.ready

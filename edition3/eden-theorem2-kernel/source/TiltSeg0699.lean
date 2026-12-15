import TiltDB
import TiltImport
import Zone0349
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0699

private noncomputable def pk2796 : Packet EdenMoment.prices 2796 Bundle0349.v4 :=
  witness% EdenMoment.prices 2796 Zone349.valid4 Bundle0349.v4
private theorem check2796 : test 2796 Bundle0349.v4 (EdenMoment.prices 2796) pk2796.result = true := by decide +kernel
theorem ok2796 : Done EdenMoment.prices 2796 := ⟨Bundle0349.v4,pk2796,check2796⟩

private noncomputable def pk2797 : Packet EdenMoment.prices 2797 Bundle0349.v5 :=
  witness% EdenMoment.prices 2797 Zone349.valid5 Bundle0349.v5
private theorem check2797 : test 2797 Bundle0349.v5 (EdenMoment.prices 2797) pk2797.result = true := by decide +kernel
theorem ok2797 : Done EdenMoment.prices 2797 := ⟨Bundle0349.v5,pk2797,check2797⟩

private noncomputable def pk2798 : Packet EdenMoment.prices 2798 Bundle0349.v6 :=
  witness% EdenMoment.prices 2798 Zone349.valid6 Bundle0349.v6
private theorem check2798 : test 2798 Bundle0349.v6 (EdenMoment.prices 2798) pk2798.result = true := by decide +kernel
theorem ok2798 : Done EdenMoment.prices 2798 := ⟨Bundle0349.v6,pk2798,check2798⟩

private noncomputable def pk2799 : Packet EdenMoment.prices 2799 Bundle0349.v7 :=
  witness% EdenMoment.prices 2799 Zone349.valid7 Bundle0349.v7
private theorem check2799 : test 2799 Bundle0349.v7 (EdenMoment.prices 2799) pk2799.result = true := by decide +kernel
theorem ok2799 : Done EdenMoment.prices 2799 := ⟨Bundle0349.v7,pk2799,check2799⟩
theorem ready : Complete prices 2796 2800 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2796) (EdenMoment.single ok2797)) (EdenMoment.merge (EdenMoment.single ok2798) (EdenMoment.single ok2799)))
end TiltSeg0699
#print axioms TiltSeg0699.ready

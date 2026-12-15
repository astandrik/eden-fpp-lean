import TiltDB
import TiltImport
import Zone0361
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0722

private noncomputable def pk2888 : Packet EdenMoment.prices 2888 Bundle0361.v0 :=
  witness% EdenMoment.prices 2888 Zone361.valid0 Bundle0361.v0
private theorem check2888 : test 2888 Bundle0361.v0 (EdenMoment.prices 2888) pk2888.result = true := by decide +kernel
theorem ok2888 : Done EdenMoment.prices 2888 := ⟨Bundle0361.v0,pk2888,check2888⟩

private noncomputable def pk2889 : Packet EdenMoment.prices 2889 Bundle0361.v1 :=
  witness% EdenMoment.prices 2889 Zone361.valid1 Bundle0361.v1
private theorem check2889 : test 2889 Bundle0361.v1 (EdenMoment.prices 2889) pk2889.result = true := by decide +kernel
theorem ok2889 : Done EdenMoment.prices 2889 := ⟨Bundle0361.v1,pk2889,check2889⟩

private noncomputable def pk2890 : Packet EdenMoment.prices 2890 Bundle0361.v2 :=
  witness% EdenMoment.prices 2890 Zone361.valid2 Bundle0361.v2
private theorem check2890 : test 2890 Bundle0361.v2 (EdenMoment.prices 2890) pk2890.result = true := by decide +kernel
theorem ok2890 : Done EdenMoment.prices 2890 := ⟨Bundle0361.v2,pk2890,check2890⟩

private noncomputable def pk2891 : Packet EdenMoment.prices 2891 Bundle0361.v3 :=
  witness% EdenMoment.prices 2891 Zone361.valid3 Bundle0361.v3
private theorem check2891 : test 2891 Bundle0361.v3 (EdenMoment.prices 2891) pk2891.result = true := by decide +kernel
theorem ok2891 : Done EdenMoment.prices 2891 := ⟨Bundle0361.v3,pk2891,check2891⟩
theorem ready : Complete prices 2888 2892 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2888) (EdenMoment.single ok2889)) (EdenMoment.merge (EdenMoment.single ok2890) (EdenMoment.single ok2891)))
end TiltSeg0722
#print axioms TiltSeg0722.ready

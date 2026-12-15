import TiltDB
import TiltImport
import Zone0256
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0513

private noncomputable def pk2052 : Packet EdenMoment.prices 2052 Bundle0256.v4 :=
  witness% EdenMoment.prices 2052 Zone256.valid4 Bundle0256.v4
private theorem check2052 : test 2052 Bundle0256.v4 (EdenMoment.prices 2052) pk2052.result = true := by decide +kernel
theorem ok2052 : Done EdenMoment.prices 2052 := ⟨Bundle0256.v4,pk2052,check2052⟩

private noncomputable def pk2053 : Packet EdenMoment.prices 2053 Bundle0256.v5 :=
  witness% EdenMoment.prices 2053 Zone256.valid5 Bundle0256.v5
private theorem check2053 : test 2053 Bundle0256.v5 (EdenMoment.prices 2053) pk2053.result = true := by decide +kernel
theorem ok2053 : Done EdenMoment.prices 2053 := ⟨Bundle0256.v5,pk2053,check2053⟩

private noncomputable def pk2054 : Packet EdenMoment.prices 2054 Bundle0256.v6 :=
  witness% EdenMoment.prices 2054 Zone256.valid6 Bundle0256.v6
private theorem check2054 : test 2054 Bundle0256.v6 (EdenMoment.prices 2054) pk2054.result = true := by decide +kernel
theorem ok2054 : Done EdenMoment.prices 2054 := ⟨Bundle0256.v6,pk2054,check2054⟩

private noncomputable def pk2055 : Packet EdenMoment.prices 2055 Bundle0256.v7 :=
  witness% EdenMoment.prices 2055 Zone256.valid7 Bundle0256.v7
private theorem check2055 : test 2055 Bundle0256.v7 (EdenMoment.prices 2055) pk2055.result = true := by decide +kernel
theorem ok2055 : Done EdenMoment.prices 2055 := ⟨Bundle0256.v7,pk2055,check2055⟩
theorem ready : Complete prices 2052 2056 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2052) (EdenMoment.single ok2053)) (EdenMoment.merge (EdenMoment.single ok2054) (EdenMoment.single ok2055)))
end TiltSeg0513
#print axioms TiltSeg0513.ready

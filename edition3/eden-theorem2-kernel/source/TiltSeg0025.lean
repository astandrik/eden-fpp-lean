import TiltDB
import TiltImport
import Zone0012
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0025

private noncomputable def pk100 : Packet EdenMoment.prices 100 Bundle0012.v4 :=
  witness% EdenMoment.prices 100 Zone12.valid4 Bundle0012.v4
private theorem check100 : test 100 Bundle0012.v4 (EdenMoment.prices 100) pk100.result = true := by decide +kernel
theorem ok100 : Done EdenMoment.prices 100 := ⟨Bundle0012.v4,pk100,check100⟩

private noncomputable def pk101 : Packet EdenMoment.prices 101 Bundle0012.v5 :=
  witness% EdenMoment.prices 101 Zone12.valid5 Bundle0012.v5
private theorem check101 : test 101 Bundle0012.v5 (EdenMoment.prices 101) pk101.result = true := by decide +kernel
theorem ok101 : Done EdenMoment.prices 101 := ⟨Bundle0012.v5,pk101,check101⟩

private noncomputable def pk102 : Packet EdenMoment.prices 102 Bundle0012.v6 :=
  witness% EdenMoment.prices 102 Zone12.valid6 Bundle0012.v6
private theorem check102 : test 102 Bundle0012.v6 (EdenMoment.prices 102) pk102.result = true := by decide +kernel
theorem ok102 : Done EdenMoment.prices 102 := ⟨Bundle0012.v6,pk102,check102⟩

private noncomputable def pk103 : Packet EdenMoment.prices 103 Bundle0012.v7 :=
  witness% EdenMoment.prices 103 Zone12.valid7 Bundle0012.v7
private theorem check103 : test 103 Bundle0012.v7 (EdenMoment.prices 103) pk103.result = true := by decide +kernel
theorem ok103 : Done EdenMoment.prices 103 := ⟨Bundle0012.v7,pk103,check103⟩
theorem ready : Complete prices 100 104 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok100) (EdenMoment.single ok101)) (EdenMoment.merge (EdenMoment.single ok102) (EdenMoment.single ok103)))
end TiltSeg0025
#print axioms TiltSeg0025.ready

import TiltDB
import TiltImport
import Zone0688
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1377

private noncomputable def pk5508 : Packet EdenMoment.prices 5508 Bundle0688.v4 :=
  witness% EdenMoment.prices 5508 Zone688.valid4 Bundle0688.v4
private theorem check5508 : test 5508 Bundle0688.v4 (EdenMoment.prices 5508) pk5508.result = true := by decide +kernel
theorem ok5508 : Done EdenMoment.prices 5508 := ⟨Bundle0688.v4,pk5508,check5508⟩

private noncomputable def pk5509 : Packet EdenMoment.prices 5509 Bundle0688.v5 :=
  witness% EdenMoment.prices 5509 Zone688.valid5 Bundle0688.v5
private theorem check5509 : test 5509 Bundle0688.v5 (EdenMoment.prices 5509) pk5509.result = true := by decide +kernel
theorem ok5509 : Done EdenMoment.prices 5509 := ⟨Bundle0688.v5,pk5509,check5509⟩

private noncomputable def pk5510 : Packet EdenMoment.prices 5510 Bundle0688.v6 :=
  witness% EdenMoment.prices 5510 Zone688.valid6 Bundle0688.v6
private theorem check5510 : test 5510 Bundle0688.v6 (EdenMoment.prices 5510) pk5510.result = true := by decide +kernel
theorem ok5510 : Done EdenMoment.prices 5510 := ⟨Bundle0688.v6,pk5510,check5510⟩

private noncomputable def pk5511 : Packet EdenMoment.prices 5511 Bundle0688.v7 :=
  witness% EdenMoment.prices 5511 Zone688.valid7 Bundle0688.v7
private theorem check5511 : test 5511 Bundle0688.v7 (EdenMoment.prices 5511) pk5511.result = true := by decide +kernel
theorem ok5511 : Done EdenMoment.prices 5511 := ⟨Bundle0688.v7,pk5511,check5511⟩
theorem ready : Complete prices 5508 5512 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5508) (EdenMoment.single ok5509)) (EdenMoment.merge (EdenMoment.single ok5510) (EdenMoment.single ok5511)))
end TiltSeg1377
#print axioms TiltSeg1377.ready

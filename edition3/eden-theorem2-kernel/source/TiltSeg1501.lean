import TiltDB
import TiltImport
import Zone0750
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1501

private noncomputable def pk6004 : Packet EdenMoment.prices 6004 Bundle0750.v4 :=
  witness% EdenMoment.prices 6004 Zone750.valid4 Bundle0750.v4
private theorem check6004 : test 6004 Bundle0750.v4 (EdenMoment.prices 6004) pk6004.result = true := by decide +kernel
theorem ok6004 : Done EdenMoment.prices 6004 := ⟨Bundle0750.v4,pk6004,check6004⟩

private noncomputable def pk6005 : Packet EdenMoment.prices 6005 Bundle0750.v5 :=
  witness% EdenMoment.prices 6005 Zone750.valid5 Bundle0750.v5
private theorem check6005 : test 6005 Bundle0750.v5 (EdenMoment.prices 6005) pk6005.result = true := by decide +kernel
theorem ok6005 : Done EdenMoment.prices 6005 := ⟨Bundle0750.v5,pk6005,check6005⟩

private noncomputable def pk6006 : Packet EdenMoment.prices 6006 Bundle0750.v6 :=
  witness% EdenMoment.prices 6006 Zone750.valid6 Bundle0750.v6
private theorem check6006 : test 6006 Bundle0750.v6 (EdenMoment.prices 6006) pk6006.result = true := by decide +kernel
theorem ok6006 : Done EdenMoment.prices 6006 := ⟨Bundle0750.v6,pk6006,check6006⟩

private noncomputable def pk6007 : Packet EdenMoment.prices 6007 Bundle0750.v7 :=
  witness% EdenMoment.prices 6007 Zone750.valid7 Bundle0750.v7
private theorem check6007 : test 6007 Bundle0750.v7 (EdenMoment.prices 6007) pk6007.result = true := by decide +kernel
theorem ok6007 : Done EdenMoment.prices 6007 := ⟨Bundle0750.v7,pk6007,check6007⟩
theorem ready : Complete prices 6004 6008 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6004) (EdenMoment.single ok6005)) (EdenMoment.merge (EdenMoment.single ok6006) (EdenMoment.single ok6007)))
end TiltSeg1501
#print axioms TiltSeg1501.ready

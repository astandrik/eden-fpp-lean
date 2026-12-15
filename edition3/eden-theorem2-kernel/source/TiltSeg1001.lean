import TiltDB
import TiltImport
import Zone0500
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1001

private noncomputable def pk4004 : Packet EdenMoment.prices 4004 Bundle0500.v4 :=
  witness% EdenMoment.prices 4004 Zone500.valid4 Bundle0500.v4
private theorem check4004 : test 4004 Bundle0500.v4 (EdenMoment.prices 4004) pk4004.result = true := by decide +kernel
theorem ok4004 : Done EdenMoment.prices 4004 := ⟨Bundle0500.v4,pk4004,check4004⟩

private noncomputable def pk4005 : Packet EdenMoment.prices 4005 Bundle0500.v5 :=
  witness% EdenMoment.prices 4005 Zone500.valid5 Bundle0500.v5
private theorem check4005 : test 4005 Bundle0500.v5 (EdenMoment.prices 4005) pk4005.result = true := by decide +kernel
theorem ok4005 : Done EdenMoment.prices 4005 := ⟨Bundle0500.v5,pk4005,check4005⟩

private noncomputable def pk4006 : Packet EdenMoment.prices 4006 Bundle0500.v6 :=
  witness% EdenMoment.prices 4006 Zone500.valid6 Bundle0500.v6
private theorem check4006 : test 4006 Bundle0500.v6 (EdenMoment.prices 4006) pk4006.result = true := by decide +kernel
theorem ok4006 : Done EdenMoment.prices 4006 := ⟨Bundle0500.v6,pk4006,check4006⟩

private noncomputable def pk4007 : Packet EdenMoment.prices 4007 Bundle0500.v7 :=
  witness% EdenMoment.prices 4007 Zone500.valid7 Bundle0500.v7
private theorem check4007 : test 4007 Bundle0500.v7 (EdenMoment.prices 4007) pk4007.result = true := by decide +kernel
theorem ok4007 : Done EdenMoment.prices 4007 := ⟨Bundle0500.v7,pk4007,check4007⟩
theorem ready : Complete prices 4004 4008 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4004) (EdenMoment.single ok4005)) (EdenMoment.merge (EdenMoment.single ok4006) (EdenMoment.single ok4007)))
end TiltSeg1001
#print axioms TiltSeg1001.ready

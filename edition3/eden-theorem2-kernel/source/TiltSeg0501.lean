import TiltDB
import TiltImport
import Zone0250
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0501

private noncomputable def pk2004 : Packet EdenMoment.prices 2004 Bundle0250.v4 :=
  witness% EdenMoment.prices 2004 Zone250.valid4 Bundle0250.v4
private theorem check2004 : test 2004 Bundle0250.v4 (EdenMoment.prices 2004) pk2004.result = true := by decide +kernel
theorem ok2004 : Done EdenMoment.prices 2004 := ⟨Bundle0250.v4,pk2004,check2004⟩

private noncomputable def pk2005 : Packet EdenMoment.prices 2005 Bundle0250.v5 :=
  witness% EdenMoment.prices 2005 Zone250.valid5 Bundle0250.v5
private theorem check2005 : test 2005 Bundle0250.v5 (EdenMoment.prices 2005) pk2005.result = true := by decide +kernel
theorem ok2005 : Done EdenMoment.prices 2005 := ⟨Bundle0250.v5,pk2005,check2005⟩

private noncomputable def pk2006 : Packet EdenMoment.prices 2006 Bundle0250.v6 :=
  witness% EdenMoment.prices 2006 Zone250.valid6 Bundle0250.v6
private theorem check2006 : test 2006 Bundle0250.v6 (EdenMoment.prices 2006) pk2006.result = true := by decide +kernel
theorem ok2006 : Done EdenMoment.prices 2006 := ⟨Bundle0250.v6,pk2006,check2006⟩

private noncomputable def pk2007 : Packet EdenMoment.prices 2007 Bundle0250.v7 :=
  witness% EdenMoment.prices 2007 Zone250.valid7 Bundle0250.v7
private theorem check2007 : test 2007 Bundle0250.v7 (EdenMoment.prices 2007) pk2007.result = true := by decide +kernel
theorem ok2007 : Done EdenMoment.prices 2007 := ⟨Bundle0250.v7,pk2007,check2007⟩
theorem ready : Complete prices 2004 2008 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2004) (EdenMoment.single ok2005)) (EdenMoment.merge (EdenMoment.single ok2006) (EdenMoment.single ok2007)))
end TiltSeg0501
#print axioms TiltSeg0501.ready

import TiltDB
import TiltImport
import Zone0250
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0500

private noncomputable def pk2000 : Packet EdenMoment.prices 2000 Bundle0250.v0 :=
  witness% EdenMoment.prices 2000 Zone250.valid0 Bundle0250.v0
private theorem check2000 : test 2000 Bundle0250.v0 (EdenMoment.prices 2000) pk2000.result = true := by decide +kernel
theorem ok2000 : Done EdenMoment.prices 2000 := ⟨Bundle0250.v0,pk2000,check2000⟩

private noncomputable def pk2001 : Packet EdenMoment.prices 2001 Bundle0250.v1 :=
  witness% EdenMoment.prices 2001 Zone250.valid1 Bundle0250.v1
private theorem check2001 : test 2001 Bundle0250.v1 (EdenMoment.prices 2001) pk2001.result = true := by decide +kernel
theorem ok2001 : Done EdenMoment.prices 2001 := ⟨Bundle0250.v1,pk2001,check2001⟩

private noncomputable def pk2002 : Packet EdenMoment.prices 2002 Bundle0250.v2 :=
  witness% EdenMoment.prices 2002 Zone250.valid2 Bundle0250.v2
private theorem check2002 : test 2002 Bundle0250.v2 (EdenMoment.prices 2002) pk2002.result = true := by decide +kernel
theorem ok2002 : Done EdenMoment.prices 2002 := ⟨Bundle0250.v2,pk2002,check2002⟩

private noncomputable def pk2003 : Packet EdenMoment.prices 2003 Bundle0250.v3 :=
  witness% EdenMoment.prices 2003 Zone250.valid3 Bundle0250.v3
private theorem check2003 : test 2003 Bundle0250.v3 (EdenMoment.prices 2003) pk2003.result = true := by decide +kernel
theorem ok2003 : Done EdenMoment.prices 2003 := ⟨Bundle0250.v3,pk2003,check2003⟩
theorem ready : Complete prices 2000 2004 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2000) (EdenMoment.single ok2001)) (EdenMoment.merge (EdenMoment.single ok2002) (EdenMoment.single ok2003)))
end TiltSeg0500
#print axioms TiltSeg0500.ready

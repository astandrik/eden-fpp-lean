import TiltDB
import TiltImport
import Zone0233
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0467

private noncomputable def pk1868 : Packet EdenMoment.prices 1868 Bundle0233.v4 :=
  witness% EdenMoment.prices 1868 Zone233.valid4 Bundle0233.v4
private theorem check1868 : test 1868 Bundle0233.v4 (EdenMoment.prices 1868) pk1868.result = true := by decide +kernel
theorem ok1868 : Done EdenMoment.prices 1868 := ⟨Bundle0233.v4,pk1868,check1868⟩

private noncomputable def pk1869 : Packet EdenMoment.prices 1869 Bundle0233.v5 :=
  witness% EdenMoment.prices 1869 Zone233.valid5 Bundle0233.v5
private theorem check1869 : test 1869 Bundle0233.v5 (EdenMoment.prices 1869) pk1869.result = true := by decide +kernel
theorem ok1869 : Done EdenMoment.prices 1869 := ⟨Bundle0233.v5,pk1869,check1869⟩

private noncomputable def pk1870 : Packet EdenMoment.prices 1870 Bundle0233.v6 :=
  witness% EdenMoment.prices 1870 Zone233.valid6 Bundle0233.v6
private theorem check1870 : test 1870 Bundle0233.v6 (EdenMoment.prices 1870) pk1870.result = true := by decide +kernel
theorem ok1870 : Done EdenMoment.prices 1870 := ⟨Bundle0233.v6,pk1870,check1870⟩

private noncomputable def pk1871 : Packet EdenMoment.prices 1871 Bundle0233.v7 :=
  witness% EdenMoment.prices 1871 Zone233.valid7 Bundle0233.v7
private theorem check1871 : test 1871 Bundle0233.v7 (EdenMoment.prices 1871) pk1871.result = true := by decide +kernel
theorem ok1871 : Done EdenMoment.prices 1871 := ⟨Bundle0233.v7,pk1871,check1871⟩
theorem ready : Complete prices 1868 1872 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1868) (EdenMoment.single ok1869)) (EdenMoment.merge (EdenMoment.single ok1870) (EdenMoment.single ok1871)))
end TiltSeg0467
#print axioms TiltSeg0467.ready

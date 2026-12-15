import TiltDB
import TiltImport
import Zone0234
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0469

private noncomputable def pk1876 : Packet EdenMoment.prices 1876 Bundle0234.v4 :=
  witness% EdenMoment.prices 1876 Zone234.valid4 Bundle0234.v4
private theorem check1876 : test 1876 Bundle0234.v4 (EdenMoment.prices 1876) pk1876.result = true := by decide +kernel
theorem ok1876 : Done EdenMoment.prices 1876 := ⟨Bundle0234.v4,pk1876,check1876⟩

private noncomputable def pk1877 : Packet EdenMoment.prices 1877 Bundle0234.v5 :=
  witness% EdenMoment.prices 1877 Zone234.valid5 Bundle0234.v5
private theorem check1877 : test 1877 Bundle0234.v5 (EdenMoment.prices 1877) pk1877.result = true := by decide +kernel
theorem ok1877 : Done EdenMoment.prices 1877 := ⟨Bundle0234.v5,pk1877,check1877⟩

private noncomputable def pk1878 : Packet EdenMoment.prices 1878 Bundle0234.v6 :=
  witness% EdenMoment.prices 1878 Zone234.valid6 Bundle0234.v6
private theorem check1878 : test 1878 Bundle0234.v6 (EdenMoment.prices 1878) pk1878.result = true := by decide +kernel
theorem ok1878 : Done EdenMoment.prices 1878 := ⟨Bundle0234.v6,pk1878,check1878⟩

private noncomputable def pk1879 : Packet EdenMoment.prices 1879 Bundle0234.v7 :=
  witness% EdenMoment.prices 1879 Zone234.valid7 Bundle0234.v7
private theorem check1879 : test 1879 Bundle0234.v7 (EdenMoment.prices 1879) pk1879.result = true := by decide +kernel
theorem ok1879 : Done EdenMoment.prices 1879 := ⟨Bundle0234.v7,pk1879,check1879⟩
theorem ready : Complete prices 1876 1880 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1876) (EdenMoment.single ok1877)) (EdenMoment.merge (EdenMoment.single ok1878) (EdenMoment.single ok1879)))
end TiltSeg0469
#print axioms TiltSeg0469.ready

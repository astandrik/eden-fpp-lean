import TiltSeed
open EdenMoment EdenWorld
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltLeads12
private theorem p192 : leaders 65536 (page 192) = true := by decide +kernel
private theorem p193 : leaders 65536 (page 193) = true := by decide +kernel
private theorem p194 : leaders 65536 (page 194) = true := by decide +kernel
private theorem p195 : leaders 65536 (page 195) = true := by decide +kernel
private theorem p196 : leaders 65536 (page 196) = true := by decide +kernel
private theorem p197 : leaders 65536 (page 197) = true := by decide +kernel
private theorem p198 : leaders 65536 (page 198) = true := by decide +kernel
private theorem p199 : leaders 65536 (page 199) = true := by decide +kernel
private theorem p200 : leaders 65536 (page 200) = true := by decide +kernel
private theorem p201 : leaders 65536 (page 201) = true := by decide +kernel
private theorem p202 : leaders 65536 (page 202) = true := by decide +kernel
private theorem p203 : leaders 65536 (page 203) = true := by decide +kernel
private theorem p204 : leaders 65536 (page 204) = true := by decide +kernel
private theorem p205 : leaders 65536 (page 205) = true := by decide +kernel
theorem ready : Led 192 206 := (Led.merge (Led.merge (Led.merge (Led.single p192) (Led.merge (Led.single p193) (Led.single p194))) (Led.merge (Led.merge (Led.single p195) (Led.single p196)) (Led.merge (Led.single p197) (Led.single p198)))) (Led.merge (Led.merge (Led.single p199) (Led.merge (Led.single p200) (Led.single p201))) (Led.merge (Led.merge (Led.single p202) (Led.single p203)) (Led.merge (Led.single p204) (Led.single p205)))))
end TiltLeads12
#print axioms TiltLeads12.ready

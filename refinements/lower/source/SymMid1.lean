import ReadMirror
namespace EdenReads
set_option maxRecDepth 8192
set_option maxHeartbeats 6000000
theorem mid_1 : midCheck 9 5 20 = true := by decide +kernel
#print axioms EdenReads.mid_1
end EdenReads

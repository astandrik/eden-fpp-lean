import ReadMirror
namespace EdenReads
set_option maxRecDepth 8192
set_option maxHeartbeats 6000000
theorem mid_0 : midCheck 14 4 20 = true := by decide +kernel
#print axioms EdenReads.mid_0
end EdenReads

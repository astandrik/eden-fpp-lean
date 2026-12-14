import ReadMirror
namespace EdenReads
set_option maxRecDepth 8192
set_option maxHeartbeats 6000000
theorem perm_4 : revCheck 4 9 18 = true := by decide +kernel
#print axioms EdenReads.perm_4
end EdenReads

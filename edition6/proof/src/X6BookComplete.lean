import X6BookRow00
import X6BookRow01
import X6BookRow02
import X6BookRow03
import X6BookRow04
import X6BookRow05
import X6BookRow06
import X6BookRow07
import X6BookRow08
import X6BookRow09
import X6BookRow10
import X6BookRow11
import X6BookRow12
import X6BookRow13
import X6BookRow14
import X6BookRow15
import X6BookRow16
import X6BookRow17
import X6BookRow18
import X6BookRow19
import X6BookRow20
import X6BookRow21
import X6BookRow22
import X6BookRow23
import X6BookRow24
import X6BookRow25
import X6BookRow26
import X6BookRow27
import X6BookRow28
import X6BookRow29
import X6BookRow30
import X6BookRow31
import X6BookRow32
import X6BookRow33
import X6BookRow34
import X6BookRow35
import X6BookRow36
import X6BookRow37
import X6BookRow38
import X6BookRow39
import X6BookRow40
import X6BookRow41
import X6BookRow42
import X6BookRow43
import X6BookRow44
import X6BookRow45
import X6BookRow46
import X6BookRow47
import X6BookRow48
import X6BookRow49
import X6BookRow50
import X6BookRow51
import X6BookRow52
import X6BookRow53
import X6BookRow54
import X6BookRow55
import X6BookRow56
import X6BookRow57
import X6BookRow58
import X6BookRow59
import X6BookRow60
import X6BookRow61
import X6BookRow62
import X6BookRow63
import X6BookRow64
import X6BookRow65
import X6BookRow66
import X6BookRow67
import X6BookRow68

namespace Signed1184.Archive
open Book Poly
set_option maxHeartbeats 0
set_option maxRecDepth 60000
set_option autoImplicit false
set_option exponentiation.threshold 200000
def block0_24 : Ink := Book.append stock0.ink stock12.ink 12
theorem check0_24 : Valid 0 24 block0_24 :=
  valid_append (a := 0) (n := 12) (m := 12) valid0 valid12

def block24_24 : Ink := Book.append stock24.ink stock36.ink 12
theorem check24_24 : Valid 24 24 block24_24 :=
  valid_append (a := 24) (n := 12) (m := 12) valid24 valid36

def block0_48 : Ink := Book.append block0_24 block24_24 24
theorem check0_48 : Valid 0 48 block0_48 :=
  valid_append (a := 0) (n := 24) (m := 24) check0_24 check24_24

def block48_24 : Ink := Book.append stock48.ink stock60.ink 12
theorem check48_24 : Valid 48 24 block48_24 :=
  valid_append (a := 48) (n := 12) (m := 12) valid48 valid60

def block72_24 : Ink := Book.append stock72.ink stock84.ink 12
theorem check72_24 : Valid 72 24 block72_24 :=
  valid_append (a := 72) (n := 12) (m := 12) valid72 valid84

def block48_48 : Ink := Book.append block48_24 block72_24 24
theorem check48_48 : Valid 48 48 block48_48 :=
  valid_append (a := 48) (n := 24) (m := 24) check48_24 check72_24

def block0_96 : Ink := Book.append block0_48 block48_48 48
theorem check0_96 : Valid 0 96 block0_96 :=
  valid_append (a := 0) (n := 48) (m := 48) check0_48 check48_48

def block96_24 : Ink := Book.append stock96.ink stock108.ink 12
theorem check96_24 : Valid 96 24 block96_24 :=
  valid_append (a := 96) (n := 12) (m := 12) valid96 valid108

def block120_24 : Ink := Book.append stock120.ink stock132.ink 12
theorem check120_24 : Valid 120 24 block120_24 :=
  valid_append (a := 120) (n := 12) (m := 12) valid120 valid132

def block96_48 : Ink := Book.append block96_24 block120_24 24
theorem check96_48 : Valid 96 48 block96_48 :=
  valid_append (a := 96) (n := 24) (m := 24) check96_24 check120_24

def block144_24 : Ink := Book.append stock144.ink stock156.ink 12
theorem check144_24 : Valid 144 24 block144_24 :=
  valid_append (a := 144) (n := 12) (m := 12) valid144 valid156

def block180_24 : Ink := Book.append stock180.ink stock192.ink 12
theorem check180_24 : Valid 180 24 block180_24 :=
  valid_append (a := 180) (n := 12) (m := 12) valid180 valid192

def block168_36 : Ink := Book.append stock168.ink block180_24 12
theorem check168_36 : Valid 168 36 block168_36 :=
  valid_append (a := 168) (n := 12) (m := 24) valid168 check180_24

def block144_60 : Ink := Book.append block144_24 block168_36 24
theorem check144_60 : Valid 144 60 block144_60 :=
  valid_append (a := 144) (n := 24) (m := 36) check144_24 check168_36

def block96_108 : Ink := Book.append block96_48 block144_60 48
theorem check96_108 : Valid 96 108 block96_108 :=
  valid_append (a := 96) (n := 48) (m := 60) check96_48 check144_60

def block0_204 : Ink := Book.append block0_96 block96_108 96
theorem check0_204 : Valid 0 204 block0_204 :=
  valid_append (a := 0) (n := 96) (m := 108) check0_96 check96_108

def block204_24 : Ink := Book.append stock204.ink stock216.ink 12
theorem check204_24 : Valid 204 24 block204_24 :=
  valid_append (a := 204) (n := 12) (m := 12) valid204 valid216

def block228_24 : Ink := Book.append stock228.ink stock240.ink 12
theorem check228_24 : Valid 228 24 block228_24 :=
  valid_append (a := 228) (n := 12) (m := 12) valid228 valid240

def block204_48 : Ink := Book.append block204_24 block228_24 24
theorem check204_48 : Valid 204 48 block204_48 :=
  valid_append (a := 204) (n := 24) (m := 24) check204_24 check228_24

def block252_24 : Ink := Book.append stock252.ink stock264.ink 12
theorem check252_24 : Valid 252 24 block252_24 :=
  valid_append (a := 252) (n := 12) (m := 12) valid252 valid264

def block276_24 : Ink := Book.append stock276.ink stock288.ink 12
theorem check276_24 : Valid 276 24 block276_24 :=
  valid_append (a := 276) (n := 12) (m := 12) valid276 valid288

def block252_48 : Ink := Book.append block252_24 block276_24 24
theorem check252_48 : Valid 252 48 block252_48 :=
  valid_append (a := 252) (n := 24) (m := 24) check252_24 check276_24

def block204_96 : Ink := Book.append block204_48 block252_48 48
theorem check204_96 : Valid 204 96 block204_96 :=
  valid_append (a := 204) (n := 48) (m := 48) check204_48 check252_48

def block300_24 : Ink := Book.append stock300.ink stock312.ink 12
theorem check300_24 : Valid 300 24 block300_24 :=
  valid_append (a := 300) (n := 12) (m := 12) valid300 valid312

def block324_24 : Ink := Book.append stock324.ink stock336.ink 12
theorem check324_24 : Valid 324 24 block324_24 :=
  valid_append (a := 324) (n := 12) (m := 12) valid324 valid336

def block300_48 : Ink := Book.append block300_24 block324_24 24
theorem check300_48 : Valid 300 48 block300_48 :=
  valid_append (a := 300) (n := 24) (m := 24) check300_24 check324_24

def block348_24 : Ink := Book.append stock348.ink stock360.ink 12
theorem check348_24 : Valid 348 24 block348_24 :=
  valid_append (a := 348) (n := 12) (m := 12) valid348 valid360

def block384_24 : Ink := Book.append stock384.ink stock396.ink 12
theorem check384_24 : Valid 384 24 block384_24 :=
  valid_append (a := 384) (n := 12) (m := 12) valid384 valid396

def block372_36 : Ink := Book.append stock372.ink block384_24 12
theorem check372_36 : Valid 372 36 block372_36 :=
  valid_append (a := 372) (n := 12) (m := 24) valid372 check384_24

def block348_60 : Ink := Book.append block348_24 block372_36 24
theorem check348_60 : Valid 348 60 block348_60 :=
  valid_append (a := 348) (n := 24) (m := 36) check348_24 check372_36

def block300_108 : Ink := Book.append block300_48 block348_60 48
theorem check300_108 : Valid 300 108 block300_108 :=
  valid_append (a := 300) (n := 48) (m := 60) check300_48 check348_60

def block204_204 : Ink := Book.append block204_96 block300_108 96
theorem check204_204 : Valid 204 204 block204_204 :=
  valid_append (a := 204) (n := 96) (m := 108) check204_96 check300_108

def block0_408 : Ink := Book.append block0_204 block204_204 204
theorem check0_408 : Valid 0 408 block0_408 :=
  valid_append (a := 0) (n := 204) (m := 204) check0_204 check204_204

def block408_24 : Ink := Book.append stock408.ink stock420.ink 12
theorem check408_24 : Valid 408 24 block408_24 :=
  valid_append (a := 408) (n := 12) (m := 12) valid408 valid420

def block432_24 : Ink := Book.append stock432.ink stock444.ink 12
theorem check432_24 : Valid 432 24 block432_24 :=
  valid_append (a := 432) (n := 12) (m := 12) valid432 valid444

def block408_48 : Ink := Book.append block408_24 block432_24 24
theorem check408_48 : Valid 408 48 block408_48 :=
  valid_append (a := 408) (n := 24) (m := 24) check408_24 check432_24

def block456_24 : Ink := Book.append stock456.ink stock468.ink 12
theorem check456_24 : Valid 456 24 block456_24 :=
  valid_append (a := 456) (n := 12) (m := 12) valid456 valid468

def block480_24 : Ink := Book.append stock480.ink stock492.ink 12
theorem check480_24 : Valid 480 24 block480_24 :=
  valid_append (a := 480) (n := 12) (m := 12) valid480 valid492

def block456_48 : Ink := Book.append block456_24 block480_24 24
theorem check456_48 : Valid 456 48 block456_48 :=
  valid_append (a := 456) (n := 24) (m := 24) check456_24 check480_24

def block408_96 : Ink := Book.append block408_48 block456_48 48
theorem check408_96 : Valid 408 96 block408_96 :=
  valid_append (a := 408) (n := 48) (m := 48) check408_48 check456_48

def block504_24 : Ink := Book.append stock504.ink stock516.ink 12
theorem check504_24 : Valid 504 24 block504_24 :=
  valid_append (a := 504) (n := 12) (m := 12) valid504 valid516

def block528_24 : Ink := Book.append stock528.ink stock540.ink 12
theorem check528_24 : Valid 528 24 block528_24 :=
  valid_append (a := 528) (n := 12) (m := 12) valid528 valid540

def block504_48 : Ink := Book.append block504_24 block528_24 24
theorem check504_48 : Valid 504 48 block504_48 :=
  valid_append (a := 504) (n := 24) (m := 24) check504_24 check528_24

def block552_24 : Ink := Book.append stock552.ink stock564.ink 12
theorem check552_24 : Valid 552 24 block552_24 :=
  valid_append (a := 552) (n := 12) (m := 12) valid552 valid564

def block588_24 : Ink := Book.append stock588.ink stock600.ink 12
theorem check588_24 : Valid 588 24 block588_24 :=
  valid_append (a := 588) (n := 12) (m := 12) valid588 valid600

def block576_36 : Ink := Book.append stock576.ink block588_24 12
theorem check576_36 : Valid 576 36 block576_36 :=
  valid_append (a := 576) (n := 12) (m := 24) valid576 check588_24

def block552_60 : Ink := Book.append block552_24 block576_36 24
theorem check552_60 : Valid 552 60 block552_60 :=
  valid_append (a := 552) (n := 24) (m := 36) check552_24 check576_36

def block504_108 : Ink := Book.append block504_48 block552_60 48
theorem check504_108 : Valid 504 108 block504_108 :=
  valid_append (a := 504) (n := 48) (m := 60) check504_48 check552_60

def block408_204 : Ink := Book.append block408_96 block504_108 96
theorem check408_204 : Valid 408 204 block408_204 :=
  valid_append (a := 408) (n := 96) (m := 108) check408_96 check504_108

def block612_24 : Ink := Book.append stock612.ink stock624.ink 12
theorem check612_24 : Valid 612 24 block612_24 :=
  valid_append (a := 612) (n := 12) (m := 12) valid612 valid624

def block636_24 : Ink := Book.append stock636.ink stock648.ink 12
theorem check636_24 : Valid 636 24 block636_24 :=
  valid_append (a := 636) (n := 12) (m := 12) valid636 valid648

def block612_48 : Ink := Book.append block612_24 block636_24 24
theorem check612_48 : Valid 612 48 block612_48 :=
  valid_append (a := 612) (n := 24) (m := 24) check612_24 check636_24

def block660_24 : Ink := Book.append stock660.ink stock672.ink 12
theorem check660_24 : Valid 660 24 block660_24 :=
  valid_append (a := 660) (n := 12) (m := 12) valid660 valid672

def block696_24 : Ink := Book.append stock696.ink stock708.ink 12
theorem check696_24 : Valid 696 24 block696_24 :=
  valid_append (a := 696) (n := 12) (m := 12) valid696 valid708

def block684_36 : Ink := Book.append stock684.ink block696_24 12
theorem check684_36 : Valid 684 36 block684_36 :=
  valid_append (a := 684) (n := 12) (m := 24) valid684 check696_24

def block660_60 : Ink := Book.append block660_24 block684_36 24
theorem check660_60 : Valid 660 60 block660_60 :=
  valid_append (a := 660) (n := 24) (m := 36) check660_24 check684_36

def block612_108 : Ink := Book.append block612_48 block660_60 48
theorem check612_108 : Valid 612 108 block612_108 :=
  valid_append (a := 612) (n := 48) (m := 60) check612_48 check660_60

def block720_24 : Ink := Book.append stock720.ink stock732.ink 12
theorem check720_24 : Valid 720 24 block720_24 :=
  valid_append (a := 720) (n := 12) (m := 12) valid720 valid732

def block744_24 : Ink := Book.append stock744.ink stock756.ink 12
theorem check744_24 : Valid 744 24 block744_24 :=
  valid_append (a := 744) (n := 12) (m := 12) valid744 valid756

def block720_48 : Ink := Book.append block720_24 block744_24 24
theorem check720_48 : Valid 720 48 block720_48 :=
  valid_append (a := 720) (n := 24) (m := 24) check720_24 check744_24

def block768_24 : Ink := Book.append stock768.ink stock780.ink 12
theorem check768_24 : Valid 768 24 block768_24 :=
  valid_append (a := 768) (n := 12) (m := 12) valid768 valid780

def block804_24 : Ink := Book.append stock804.ink stock816.ink 12
theorem check804_24 : Valid 804 24 block804_24 :=
  valid_append (a := 804) (n := 12) (m := 12) valid804 valid816

def block792_36 : Ink := Book.append stock792.ink block804_24 12
theorem check792_36 : Valid 792 36 block792_36 :=
  valid_append (a := 792) (n := 12) (m := 24) valid792 check804_24

def block768_60 : Ink := Book.append block768_24 block792_36 24
theorem check768_60 : Valid 768 60 block768_60 :=
  valid_append (a := 768) (n := 24) (m := 36) check768_24 check792_36

def block720_108 : Ink := Book.append block720_48 block768_60 48
theorem check720_108 : Valid 720 108 block720_108 :=
  valid_append (a := 720) (n := 48) (m := 60) check720_48 check768_60

def block612_216 : Ink := Book.append block612_108 block720_108 108
theorem check612_216 : Valid 612 216 block612_216 :=
  valid_append (a := 612) (n := 108) (m := 108) check612_108 check720_108

def block408_420 : Ink := Book.append block408_204 block612_216 204
theorem check408_420 : Valid 408 420 block408_420 :=
  valid_append (a := 408) (n := 204) (m := 216) check408_204 check612_216

def block0_828 : Ink := Book.append block0_408 block408_420 408
theorem check0_828 : Valid 0 828 block0_828 :=
  valid_append (a := 0) (n := 408) (m := 420) check0_408 check408_420

def book : Ink := block0_828
theorem valid : Valid 0 828 book := check0_828
end Signed1184.Archive
#print axioms Signed1184.Archive.valid

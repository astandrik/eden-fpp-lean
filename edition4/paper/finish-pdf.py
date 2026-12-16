"""Register the file annotation also in PDF viewers' attachment panels.

Use pypdf (tested with 6.21.4) after Tectonic. Keep the original
eden-fpp-v4-supplement.zip beside the TeX source. Choose a new output file.
"""
from pathlib import Path
import sys
from pypdf import PdfReader, PdfWriter
from pypdf.generic import ArrayObject, DictionaryObject, IndirectObject, NameObject, TextStringObject

BUNDLE = "eden-fpp-v4-supplement.zip"


def register(source, target):
    if not __debug__:
        raise SystemExit("Run with assertions enabled.")
    if source.resolve() == target.resolve() or target.exists():
        raise SystemExit("Choose a new output file.")
    payload = (source.parent / BUNDLE).read_bytes()
    writer = PdfWriter(clone_from=str(source))
    files = [a.get_object() for page in writer.pages for a in page.get("/Annots", [])
             if a.get_object().get("/Subtype") == "/FileAttachment"]
    assert len(files) == 1
    ref = files[0].raw_get("/FS")
    spec = ref.get_object()
    assert spec["/F"] == BUNDLE and spec["/EF"]["/F"].get_data() == payload
    if not isinstance(ref, IndirectObject):
        ref = writer._add_object(spec)
        files[0][NameObject("/FS")] = ref
    # The attachment is part of the edition. Use its fixed date, even when
    # the copy beside the TeX file has a later local extraction time.
    issued = TextStringObject("D:20261216000000Z")
    files[0][NameObject("/M")] = issued
    spec["/EF"]["/F"]["/Params"][NameObject("/ModDate")] = issued
    spec[NameObject("/UF")] = TextStringObject(BUNDLE)
    spec[NameObject("/Desc")] = TextStringObject(
        "Version 4 manuscript, external certificate, mathematical targets and link to the full formal proof.")
    if "/Names" not in writer.root_object:
        writer.root_object[NameObject("/Names")] = writer._add_object(DictionaryObject())
    names = writer.root_object["/Names"]
    assert "/EmbeddedFiles" not in names
    names[NameObject("/EmbeddedFiles")] = writer._add_object(DictionaryObject({
        NameObject("/Names"): ArrayObject([TextStringObject(BUNDLE), ref])
    }))
    with target.open("xb") as file:
        writer.write(file)
    reader = PdfReader(target)
    assert list(reader.attachments) == [BUNDLE]
    assert reader.attachments[BUNDLE] == [payload]
    assert len(reader.pages) == len(writer.pages)


if __name__ == "__main__":
    if len(sys.argv) != 3:
        raise SystemExit("Usage: finish-pdf.py input.pdf new-output.pdf")
    register(Path(sys.argv[1]), Path(sys.argv[2]))

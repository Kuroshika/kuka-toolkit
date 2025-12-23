import os
import sys
import argparse

from tqdm import tqdm
import pymupdf


def pdf2img(pdf_path: str, output_dir: str, dpi: int = 200) -> int:

    try:
        if not os.path.exists(output_dir):
            os.makedirs(output_dir)
    except Exception as e:
        raise Exception(f"Failed to create image save directory: {e}")

    doc = pymupdf.open(pdf_path)
    doc_length = len(doc)
    try:
        for page_num in tqdm(range(doc_length)):
            page = doc.load_page(page_num)
            pix = page.get_pixmap(dpi=dpi, alpha=False)
            img_path = os.path.join(output_dir, f"{page_num}.png")
            pix.save(img_path)
    except Exception as e:
        raise Exception(f"Failed to convert PDF to images: {e}")
    finally:
        doc.close()

    return doc_length


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description="test")
    parser.add_argument("--input", type=str, help="input files")
    parser.add_argument("--dpi", type=int, default=200,required=False)
    args = parser.parse_args()

    input_path = getattr(args, "input", None)
    dpi = getattr(args, "dpi", 200)

    filename = os.path.basename(input_path)
    basename = os.path.splitext(filename)[0]
    work_dir = os.path.dirname(input_path)

    output_dir = os.path.join(work_dir, basename)
    if not os.path.exists(output_dir):
        os.mkdir(output_dir)

    pdf2img(pdf_path=input_path, output_dir=output_dir, dpi=dpi)

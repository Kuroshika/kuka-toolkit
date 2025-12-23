# pdf2img.py
# auuthor: leih
# 2025/12/23

import os
import sys
import argparse

from tqdm import tqdm
import pymupdf


def pdf2img(pdf_path: str, output_dir: str, dpi: int = 200) -> int:
    """
    将PDF转换为图片
    """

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
    # 参数解析
    parser = argparse.ArgumentParser(description="test")
    parser.add_argument("--input", type=str, help="input files")  # pdf文件路径
    parser.add_argument("--dpi", type=int, default=200, required=False)  # 图片分辨率
    args = parser.parse_args()

    # 获取参数
    input_path = getattr(args, "input", None)
    dpi = getattr(args, "dpi", 200)

    # 获取文件名和工作目录
    filename = os.path.basename(input_path)
    basename = os.path.splitext(filename)[0]
    work_dir = os.path.dirname(input_path)

    # 创建输出目录
    output_dir = os.path.join(work_dir, basename)
    if not os.path.exists(output_dir):
        os.mkdir(output_dir)

    # 转换
    pdf2img(pdf_path=input_path, output_dir=output_dir, dpi=dpi)

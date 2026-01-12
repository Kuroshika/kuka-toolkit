# generate_envexample.py
# author: kuroshika
# 2026/01/12
import os
import sys
import argparse
from pathlib import Path


def convert_env_to_example(env_file_path, example_file_path=None):
    """
    将 .env 文件转换为 .env.example 文件

    Args:
        env_file_path (str): .env 文件的路径
        example_file_path (str): .env.example 文件的输出路径，如果未指定则自动生成
    """
    # 如果未指定输出路径，则根据输入路径生成默认输出路径
    if example_file_path is None:
        path = Path(env_file_path)
        example_file_path = path.parent / f"{path.name}.example"

    # 检查 .env 文件是否存在
    if not os.path.exists(env_file_path):
        raise FileNotFoundError(f".env 文件不存在: {env_file_path}")

    # 读取 .env 文件内容
    with open(env_file_path, "r", encoding="utf-8") as env_file:
        lines = env_file.readlines()

    # 处理每一行，保留注释和变量名，但移除敏感值
    example_lines = []
    for line in lines:
        stripped_line = line.strip()

        # 保留注释行
        if stripped_line.startswith("#"):
            example_lines.append(line)
        # 处理变量赋值行
        elif "=" in stripped_line and not stripped_line.startswith("export "):
            # 提取变量名
            var_name = stripped_line.split("=")[0]
            # 保留变量名，但值设置为空白或提示信息
            example_lines.append(f"{var_name}=\n")
        else:
            # 其他情况保留原样
            example_lines.append(line)

    # 写入 .env.example 文件
    with open(example_file_path, "w", encoding="utf-8") as example_file:
        example_file.writelines(example_lines)

    print(f"成功将 {env_file_path} 转换为 {example_file_path}")


def main():
    parser = argparse.ArgumentParser(
        description="将 .env 文件转换为 .env.example 文件，保留变量名但移除敏感值"
    )
    parser.add_argument("--input", default=".env", help="输入的 .env 文件路径")
    parser.add_argument(
        "-o",
        "--output",
        help="输出的 .env.example 文件路径，默认为 input + .example 后缀",
        default=None,
    )

    args = parser.parse_args()

    try:
        convert_env_to_example(args.input, args.output)
    except Exception as e:
        print(f"错误: {e}", file=sys.stderr)
        sys.exit(1)


if __name__ == "__main__":
    main()

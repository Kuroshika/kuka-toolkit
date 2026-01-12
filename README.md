# k-toolkit
一些常用工具
## 环境
Windows 10/11

## 内置工具
- pdf转图片工具
- .env转.env.example工具
- todo：待添加


## 安装

```
git clone <仓库地址>


cd qyzh-k-toolkit # 进入目录运行setup批处理文件，或者也可以在文件夹中双击setup.bat
.\setup.bat 

```




## 使用
### pdf转图片工具
![打开终端示例](./resource/images/image.png)


在pdf所在的目录下打开终端，在终端中输入：
```shell
# pdf转图片，默认保存到 pdf所在目录，默认dpi为200
pdf2img.bat <pdf文件名>
# example:
# pdf2img.bat example.pdf

# pdf转图片，指定dpi为200
pdf2img.bat <pdf文件名> <dpi>
# example:
# pdf2img.bat example.pdf 200
```
运行成功后，会在pdf所在目录下生成同名的图片文件夹，里面是pdf的图片

![](./resource/images/2.png)

### .env转.env.example工具
在包含.env文件的目录下打开终端，在终端中输入：
```shell
# 将.env文件转换为.env.example文件 也可以不指定，默认输入文件名为.env
env2example.bat <.env文件路径> 
# example:
# env2example.bat .env
# env2example.bat

# 指定输出路径
env2example.bat <.env文件路径> -o <输出文件路径>
# example:
# env2example.bat .env -o .env.example
```
此工具会保留.env文件中的变量名和注释，但会清除变量的值，生成的.env.example文件可用于向其他人展示项目所需的环境变量而不会泄露敏感信息。

## 开发
在src目录下编写python脚本

在bin目录下添加bat脚本或者exe可运行文件
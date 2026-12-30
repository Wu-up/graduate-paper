# Graduate Paper

华南师范大学 0854 电子信息硕士论文《面向三维医学图像分割的局部—全局与尺度结构协同建模方法研究》。

**[论文阅读与绘图入口](EXTERNAL_REVIEW_HANDOFF.md)**　[第一章绘图提示词](docs/FIGURE_BRIEF.md) · [研究主线](docs/RESEARCH_MAINLINE.md) · [全文插图导读](docs/FIGURE_PLAN.md)

跨切片的轮廓能提示器官的走向。器官逐渐收窄时，怎样判断它在当前截面上延伸到哪里？ViL-UNet 在特征融合前通过瓶颈和跳跃路径传递上下文。尺度特异结构证据调制方法（SSEM）进一步研究融合后的解码特征如何利用同尺度的局部变化逐级修正轮廓。

[第五章](chapters/ch05_conclusion.tex)归纳两项研究。[主要结论](chapters/ch05_conclusion.tex#L14)结合深度实验、器官覆盖和表面距离解释分割表现，[局限性与展望](chapters/ch05_conclusion.tex#L39)讨论遍历次序、局部修正和整卷推理开销。

[第四章](chapters/ch04_scale_specific.tex)从细长区域的漏分出发，介绍各层怎样利用结构证据修正解码特征。[4.7 节](chapters/ch04_scale_specific.tex#L199)按病例分析目标覆盖与表面距离的差异，再分别考察归一化统计量、局部差分和门控输入。

[第三章](chapters/ch03_vil_unet.tex)沿编码、瓶颈和跳跃路径解释 ViL-UNet。重点可读 [3.6 实验与结果分析](chapters/ch03_vil_unet.tex#L124)，对照两组深度消融与腹部、心脏切片的局部误差。

[第二章](chapters/ch02_background.tex)从同一体素在不同窗口中的位置出发，说明特征如何对齐、远处信息怎样传到局部，以及如何评价重建出的轮廓。

[第一章技术路线图](figures/ch01/ch01_route.png)暂保留当前版本，图稿待重审。1.1 的动机图暂停制作。

[中文摘要](frontmatter/abstract_cn.tex) · [英文摘要](frontmatter/abstract_en.tex) · [绪论](chapters/ch01_introduction.tex) · [理论](chapters/ch02_background.tex) · [工作一](chapters/ch03_vil_unet.tex) · [工作二](chapters/ch04_scale_specific.tex) · [总结](chapters/ch05_conclusion.tex)

## Compile

使用 XeLaTeX 和 Biber。两套入口共用五章、摘要、图片和文献，正文只需修改一次。

| 入口 | 用途 |
|---|---|
| `main.tex` | 完整 0854 模板。含中英文封面、答辩空表、成果表和未签署声明。 |
| `review.tex` | 匿名评阅预览。保留公开引文和工具使用说明，去掉身份、致谢、成果和签章栏目。 |

在安装了 XeLaTeX、Biber 和 latexmk 的环境中，按需要选择 `latexmk -xelatex main.tex` 或 `latexmk -xelatex review.tex`。版面要求见[格式说明](docs/SCNU_0854_FORMAT_SPEC.md)。姓名、学号、导师和签署日期保留空栏。提交前按学院对应批次要求核对。

## Important Files

- `main.tex` loads the front matter, five chapters, bibliography and back matter.
- `scnuthesis.cls`: SCNU 0854 thesis class adapted from `scnu/scnuthesis` behavior and official 0854 format requirements.
- `frontmatter/thesis_info.tex`: thesis metadata placeholder.
- `chapters/` contains the five chapters. Typeset figures are in `figures/`.
- `docs/SCNU_0854_FORMAT_SPEC.md`: extracted official format requirements.
- `docs/TEMPLATE_CHANGELOG.md`: upstream/template comparison and deviations.
- `EXTERNAL_REVIEW_HANDOFF.md` links the current text and figures. Use the methods and tables in each chapter to interpret results.

## Source Materials

Original ZIP files are preserved locally under `_source_materials/` and ignored by Git.

Temporary extraction files are under `_tmp/` and ignored by Git. They are intentionally not recursively deleted because this workspace has a no-batch-delete policy.

## Attribution

This project keeps attribution to upstream SCNUThesis:

- Upstream: https://github.com/scnu/scnuthesis
- Reference commit: `a85b00f5a411c099eef5985a8f1bbf32ca1e80fe`
- License stated by upstream README: The LaTeX Project Public License (LPPL)

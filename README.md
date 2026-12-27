# Graduate Paper

华南师范大学 0854 电子信息硕士论文《面向三维医学图像分割的局部—全局与尺度结构协同建模方法研究》。当前版本 RESEARCH-LINE-01，由 ViL-UNet 的局部与全局协同表达引出多尺度结构证据与解码修正。详见[研究主线](docs/RESEARCH_MAINLINE.md)。稿件仍待作者审阅。

**网页端绘图请先读 [配图任务](docs/FIGURE_BRIEF.md) 和 [第一章原文](chapters/ch01_introduction.tex)。** 查找 `FIGURE-ANCHOR`。1.1 解释图像分割困难，1.4 用纵向路线交代主体继承和问题深化。作者选定新图后再接入排版。其他章节的材料、现图来源与审阅路径见[外部交接入口](EXTERNAL_REVIEW_HANDOFF.md)。旧任务记录、占位台账和早期配图草案仅供历史追溯。当前画图范围由配图任务书和同一提交的正文共同确定。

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

# 网页端协作入口 · RESEARCH-LINE-01

本轮更新了研究主线和配图要求。网页端请使用同一提交中的[主线](docs/RESEARCH_MAINLINE.md)、[第一章](chapters/ch01_introduction.tex)、[绘图任务书](docs/FIGURE_BRIEF.md)和[全篇图单](docs/FIGURE_PLAN.md)。确认第一章技术路线图是纵向研究递进，标有“沿用三维卷积、ViL 瓶颈与逐级解码主体”。如缺少上述文档或仍见旧的双行构图，请核对提交版本。

## 作者后续启动时可复制

~~~text
请读取 https://github.com/Wu-up/graduate-paper 的 main 分支。先读 docs/RESEARCH_MAINLINE.md，再读 docs/FIGURE_BRIEF.md 中 CH01-ROUTE 的完整提示词及同版本 chapters/ch01_introduction.tex 的两个图位。对照第三章小结、第四章引言与 4.3，用一句话说明继承的主体和新增机制。按图单的单列纵向布局设计第一章技术路线图，过渡区解释上下文建模后仍需处理的尺度问题。箭头只表示研究推进，不要串联两套模型的输入输出。先列文字与构图，再单独生成 CH01-ROUTE。第二张动机图等我另行确认。读不到指定版本时请说明缺什么。
~~~

## 读稿路径

请先连读[中文摘要](frontmatter/abstract_cn.tex)、[英文摘要](frontmatter/abstract_en.tex)、1.4、第三章小结、4.1、4.3 与第五章。统一研究对象是三维分割。ViL-UNet 为解码提供有局部和远处信息的特征，SSEM 沿用混合主体，利用原网格的局部变化进一步修正融合后的特征。继承网络主体与联合验证特定模块是两个问题。

| 章节 | 定位与核查要点 |
|---|---|
| [绪论](chapters/ch01_introduction.tex) | 搜索 FIGURE-ANCHOR。1.1 引出跨切片辨别与采样困难，1.3–1.4 建立递进路线 |
| [理论](chapters/ch02_background.tex) | 2.2–2.4 区分感受野、访问次序、网格间隔与局部变化。2.5 定义评价方法 |
| [ViL-UNet](chapters/ch03_vil_unet.tex) | 3.2–3.5 以正式论文的瓶颈和增强跳接为准。3.6 比较整网、器官和瓶颈深度，3.7 引出结构恢复 |
| [尺度特异结构证据调制](chapters/ch04_scale_specific.tex) | 4.2 前置比较，4.3–4.6 在沿用的编码与解码主体上加入证据和调制。4.7 将配置、门控输入及效率分开比较 |
| [总结](chapters/ch05_conclusion.tex) | 既有技术联系、实际结果和具体联合配置的后续检验分别交代 |

## 本版正文快速定位

以下行号对应本批交稿。后续若重新分段，请按节名定位。每张图的用途与对应文件见[全篇图单](docs/FIGURE_PLAN.md)。

**第一章**　[1.1 研究背景与意义](chapters/ch01_introduction.tex#L6) · [1.2 国内外研究现状](chapters/ch01_introduction.tex#L22) · [1.2.1 基于CNN的医学图像分割方法](chapters/ch01_introduction.tex#L24) · [1.2.2 基于Transformer的医学图像分割方法](chapters/ch01_introduction.tex#L36) · [1.2.3 基于高效长距离建模的医学图像分割方法](chapters/ch01_introduction.tex#L48) · [1.2.4 基于多尺度与结构信息增强的医学图像分割方法](chapters/ch01_introduction.tex#L64) · [1.3 现有方法存在的问题](chapters/ch01_introduction.tex#L80) · [1.4 本文主要研究内容](chapters/ch01_introduction.tex#L92) · [1.4.1 基于Vision-xLSTM的局部–全局协同分割方法](chapters/ch01_introduction.tex#L98) · [1.4.2 基于尺度特异结构证据调制的分割方法](chapters/ch01_introduction.tex#L106) · [1.5 论文组织结构](chapters/ch01_introduction.tex#L118) · [1.6 本章小结](chapters/ch01_introduction.tex#L124)

**第二章**　[2.1 三维医学图像与分割任务](chapters/ch02_background.tex#L3) · [2.2 卷积神经网络与U形编码器–解码器](chapters/ch02_background.tex#L25) · [2.2.1 三维卷积与局部特征提取](chapters/ch02_background.tex#L27) · [2.2.2 U-Net编码器–解码器与跳跃连接](chapters/ch02_background.tex#L46) · [2.3 长距离上下文建模](chapters/ch02_background.tex#L56) · [2.3.1 Transformer与自注意力机制](chapters/ch02_background.tex#L60) · [2.3.2 xLSTM与Vision-xLSTM](chapters/ch02_background.tex#L77) · [2.4 多尺度特征与尺度结构信息](chapters/ch02_background.tex#L89) · [2.5 损失函数与评价指标](chapters/ch02_background.tex#L123) · [2.5.1 分割损失函数](chapters/ch02_background.tex#L127) · [2.5.2 分割精度指标](chapters/ch02_background.tex#L140) · [2.5.3 模型效率指标](chapters/ch02_background.tex#L167) · [2.6 本章小结](chapters/ch02_background.tex#L177)

**第三章**　[3.1 引言](chapters/ch03_vil_unet.tex#L3) · [3.2 ViL-UNet总体架构](chapters/ch03_vil_unet.tex#L13) · [3.3 三维局部特征编码](chapters/ch03_vil_unet.tex#L37) · [3.4 Vision-xLSTM全局上下文建模](chapters/ch03_vil_unet.tex#L51) · [3.4.1 三维特征序列化与多方向建模](chapters/ch03_vil_unet.tex#L55) · [3.4.2 ViL模块及长距离信息交互](chapters/ch03_vil_unet.tex#L78) · [3.5 解码与特征融合](chapters/ch03_vil_unet.tex#L106) · [3.6 实验与结果分析](chapters/ch03_vil_unet.tex#L120) · [3.6.1 数据集与实验设置](chapters/ch03_vil_unet.tex#L124) · [3.6.2 评价指标与对比方法](chapters/ch03_vil_unet.tex#L136) · [3.6.3 Synapse实验结果与分析](chapters/ch03_vil_unet.tex#L144) · [3.6.4 ACDC实验结果与分析](chapters/ch03_vil_unet.tex#L195) · [3.6.5 ViL模块数量消融实验](chapters/ch03_vil_unet.tex#L223) · [3.6.6 模型复杂度与效率分析](chapters/ch03_vil_unet.tex#L250) · [3.6.7 可视化分析](chapters/ch03_vil_unet.tex#L274) · [3.7 本章小结](chapters/ch03_vil_unet.tex#L303)

**第四章**　[4.1 引言](chapters/ch04_scale_specific.tex#L3) · [4.2 跨尺度结构建模的前置分析](chapters/ch04_scale_specific.tex#L15) · [4.3 尺度特异结构证据调制方法总体架构](chapters/ch04_scale_specific.tex#L47) · [4.4 尺度特异结构证据建模](chapters/ch04_scale_specific.tex#L72) · [4.5 独立尺度自适应调制](chapters/ch04_scale_specific.tex#L104) · [4.6 结构证据引导的解码增强](chapters/ch04_scale_specific.tex#L138) · [4.7 实验与结果分析](chapters/ch04_scale_specific.tex#L161) · [4.7.1 数据划分与评价指标](chapters/ch04_scale_specific.tex#L163) · [4.7.2 不同解码配置的整体表现](chapters/ch04_scale_specific.tex#L191) · [4.7.3 器官差异与漏分分析](chapters/ch04_scale_specific.tex#L223) · [4.7.4 归一化统计量与结构差分的影响](chapters/ch04_scale_specific.tex#L297) · [4.7.5 通道权重随输入变化的作用](chapters/ch04_scale_specific.tex#L329) · [4.7.6 模型复杂度与推理开销](chapters/ch04_scale_specific.tex#L371) · [4.8 本章小结](chapters/ch04_scale_specific.tex#L394)

**第五章**　[5.1 全文工作总结](chapters/ch05_conclusion.tex#L3) · [5.2 主要研究结论](chapters/ch05_conclusion.tex#L11) · [5.3 局限性与展望](chapters/ch05_conclusion.tex#L27)

## 画图前最后核对

研究路线的纵向箭头表达问题演进。实际网络的数据流分别见[工作一架构](figures/ch03/work1_vil_unet_architecture.png)、[工作二架构](figures/ch04/ssem_architecture.pdf)与[调制单元](figures/ch04/ssem_unit.pdf)。第三章的增强跳接与第四章的调制同时启用仍属拟验证组合。真实结果图只能使用已有结果来源。作者选图前不在 PDF 中预留图号和空位。

[学校模板](main.tex)与[匿名入口](review.tex)共用正文，题目见[封面信息](frontmatter/thesis_info.tex)，引文见[文献库](references.bib)。旧任务、内部目标与历史验收记录不作为当前绘图依据。

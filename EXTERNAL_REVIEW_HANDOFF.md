# 论文阅读与绘图入口

本稿研究三维医学图像分割。ViL-UNet 将较远位置的形态信息引入局部判断，尺度特异结构证据调制方法（SSEM）沿用这一混合主体，进一步利用不同网格上的局部变化修正解码特征。

## 在网页端制作第一章技术路线图

按同一提交读取[完整绘图提示词](docs/FIGURE_BRIEF.md)、[研究主线](docs/RESEARCH_MAINLINE.md)与[第一章](chapters/ch01_introduction.tex)。在绪论中查找 `CH01-ROUTE`。图题为“面向三维医学图像分割的研究思路与技术路线”。图内从三维分割问题出发，依次经过 ViL-UNet、尺度问题、SSEM，落到两项研究的共同目标。

以下文字可单独复制给绘图窗口。

~~~text
请从 https://github.com/Wu-up/graduate-paper 读取本次指定版本，先打开 EXTERNAL_REVIEW_HANDOFF.md《论文阅读与绘图入口》。本次只处理 CH01-ROUTE。按 docs/FIGURE_BRIEF.md 的第一段完整提示词，结合 docs/RESEARCH_MAINLINE.md 和第一章 1.4，给出图内文字与五区纵向布局，再制作一张中文技术路线图。过渡区要让读者看懂，已有上下文为什么还需要结合各尺度的局部变化。回复聚焦图稿、文字和阅读顺序。
~~~

另一幅 `CH01-MOTIVATION` 位于 1.1，以相邻切片与疏密不同的采样网格说明分割难点。该图有[独立提示词](docs/FIGURE_BRIEF.md)。[全文插图导读](docs/FIGURE_PLAN.md)按正文位置列出其他八幅图的源文件和阅读方法。

## 研究脉络

先读[中文摘要](frontmatter/abstract_cn.tex)和[英文摘要](frontmatter/abstract_en.tex)。再从绪论 1.4、第三章小结读到第四章引言。两次研究之间最关键的一步是，换轴能缩短序列中相邻块的信息传递路径，而每个块覆盖的空间范围保持不变。器官窄部在粗网格上可能仅占少数采样点，恢复轮廓还需要更细的局部变化。

| 正文 | 适合查阅的内容 |
|---|---|
| [第一章](chapters/ch01_introduction.tex) | 1.1 的成像与采样问题，1.3–1.4 的研究问题与技术路线 |
| [第二章](chapters/ch02_background.tex) | 2.2–2.4 的特征传递、采样间隔、残差与通道权重 |
| [第三章](chapters/ch03_vil_unet.tex) | 3.2–3.5 的多方向更新与增强跳跃连接，3.6–3.7 的分结构结果和尺度问题 |
| [第四章](chapters/ch04_scale_specific.tex) | 4.3–4.6 的结构证据生成、三处解码修正与信息传递，4.7 的器官差异、表面距离及开销 |
| [第五章](chapters/ch05_conclusion.tex) | 两项创新如何共同服务于轮廓恢复，以及局部调制和计算效率的研究方向 |

[完整论文入口](main.tex) · [匿名评阅入口](review.tex) · [论文题名](frontmatter/thesis_info.tex) · [参考文献](references.bib)

## 分节阅读

**第一章**　[1.1 研究背景与意义](chapters/ch01_introduction.tex#L6) · [1.2 国内外研究现状](chapters/ch01_introduction.tex#L22) · [1.2.1 基于CNN的医学图像分割方法](chapters/ch01_introduction.tex#L24) · [1.2.2 基于Transformer的医学图像分割方法](chapters/ch01_introduction.tex#L36) · [1.2.3 基于高效长距离建模的医学图像分割方法](chapters/ch01_introduction.tex#L48) · [1.2.4 基于多尺度与结构信息增强的医学图像分割方法](chapters/ch01_introduction.tex#L64) · [1.3 现有方法存在的问题](chapters/ch01_introduction.tex#L80) · [1.4 本文主要研究内容](chapters/ch01_introduction.tex#L92) · [1.4.1 基于Vision-xLSTM的局部–全局协同分割方法](chapters/ch01_introduction.tex#L98) · [1.4.2 基于尺度特异结构证据调制的分割方法](chapters/ch01_introduction.tex#L106) · [1.5 论文组织结构](chapters/ch01_introduction.tex#L118) · [1.6 本章小结](chapters/ch01_introduction.tex#L124)

**第二章**　[2.1 三维医学图像与分割任务](chapters/ch02_background.tex#L3) · [2.2 卷积神经网络与U形编码器–解码器](chapters/ch02_background.tex#L25) · [2.2.1 三维卷积与局部特征提取](chapters/ch02_background.tex#L27) · [2.2.2 U-Net编码器–解码器与跳跃连接](chapters/ch02_background.tex#L46) · [2.3 长距离上下文建模](chapters/ch02_background.tex#L56) · [2.3.1 Transformer与自注意力机制](chapters/ch02_background.tex#L60) · [2.3.2 xLSTM与Vision-xLSTM](chapters/ch02_background.tex#L77) · [2.4 多尺度特征与尺度结构信息](chapters/ch02_background.tex#L89) · [2.5 损失函数与评价指标](chapters/ch02_background.tex#L123) · [2.5.1 分割损失函数](chapters/ch02_background.tex#L127) · [2.5.2 分割精度指标](chapters/ch02_background.tex#L140) · [2.5.3 模型效率指标](chapters/ch02_background.tex#L167) · [2.6 本章小结](chapters/ch02_background.tex#L177)

**第三章**　[3.1 引言](chapters/ch03_vil_unet.tex#L3) · [3.2 ViL-UNet总体架构](chapters/ch03_vil_unet.tex#L13) · [3.3 三维局部特征编码](chapters/ch03_vil_unet.tex#L33) · [3.4 Vision-xLSTM全局上下文建模](chapters/ch03_vil_unet.tex#L45) · [3.4.1 三维特征序列化与多方向建模](chapters/ch03_vil_unet.tex#L49) · [3.4.2 ViL模块及长距离信息交互](chapters/ch03_vil_unet.tex#L68) · [3.5 解码与特征融合](chapters/ch03_vil_unet.tex#L94) · [3.6 实验与结果分析](chapters/ch03_vil_unet.tex#L106) · [3.6.1 数据集与实验设置](chapters/ch03_vil_unet.tex#L110) · [3.6.2 评价指标与对比方法](chapters/ch03_vil_unet.tex#L118) · [3.6.3 Synapse实验结果与分析](chapters/ch03_vil_unet.tex#L124) · [3.6.4 ACDC实验结果与分析](chapters/ch03_vil_unet.tex#L175) · [3.6.5 ViL模块数量消融实验](chapters/ch03_vil_unet.tex#L201) · [3.6.6 模型复杂度与效率分析](chapters/ch03_vil_unet.tex#L226) · [3.6.7 可视化分析](chapters/ch03_vil_unet.tex#L250) · [3.7 本章小结](chapters/ch03_vil_unet.tex#L277)

**第四章**　[4.1 引言](chapters/ch04_scale_specific.tex#L3) · [4.2 跨尺度结构建模的前置分析](chapters/ch04_scale_specific.tex#L15) · [4.3 尺度特异结构证据调制方法总体架构](chapters/ch04_scale_specific.tex#L49) · [4.4 尺度特异结构证据建模](chapters/ch04_scale_specific.tex#L74) · [4.5 独立尺度自适应调制](chapters/ch04_scale_specific.tex#L106) · [4.6 结构证据引导的解码增强](chapters/ch04_scale_specific.tex#L140) · [4.7 实验与结果分析](chapters/ch04_scale_specific.tex#L163) · [4.7.1 数据划分与评价指标](chapters/ch04_scale_specific.tex#L165) · [4.7.2 不同解码配置的整体表现](chapters/ch04_scale_specific.tex#L193) · [4.7.3 器官差异与漏分分析](chapters/ch04_scale_specific.tex#L227) · [4.7.4 归一化统计量与结构差分的影响](chapters/ch04_scale_specific.tex#L301) · [4.7.5 通道权重随输入变化的作用](chapters/ch04_scale_specific.tex#L333) · [4.7.6 模型复杂度与推理开销](chapters/ch04_scale_specific.tex#L375) · [4.8 本章小结](chapters/ch04_scale_specific.tex#L398)

**第五章**　[5.1 全文工作总结](chapters/ch05_conclusion.tex#L3) · [5.2 主要研究结论](chapters/ch05_conclusion.tex#L11) · [5.3 局限性与展望](chapters/ch05_conclusion.tex#L29)

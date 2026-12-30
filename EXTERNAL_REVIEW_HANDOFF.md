# 论文阅读与绘图入口

两项研究都用三维卷积提取局部特征，通过多方向 ViL 瓶颈传递上下文，再逐级解码。读图时请留意融合的位置。第三章的 ViL-UNet 在拼接前用 ViL 更新各层跳跃特征。第四章的尺度特异结构证据调制方法（SSEM）在前三个解码块中直接拼接同尺度编码特征与上采样特征，经双卷积融合后，再结合本尺度证据修正解码特征。

## 第五章阅读顺序

- [5.1　全文工作总结](chapters/ch05_conclusion.tex#L3) 对照[第一章的研究内容](chapters/ch01_introduction.tex#L92)，先看跨切片的信息从哪条路径传来，再看解码器在何处取得局部修正的依据。
- [5.2　主要研究结论](chapters/ch05_conclusion.tex#L14) 对读[第三章的两组深度实验](chapters/ch03_vil_unet.tex#L232)与[第四章的逐例分析](chapters/ch04_scale_specific.tex#L271)。当两种方法的区域重叠程度相近时，表面偏差可以有多大差别？小结构从完全漏分变成与标注相交后，补回了多少目标？
- [5.3　局限性与展望](chapters/ch05_conclusion.tex#L39) 从[遍历次序](chapters/ch03_vil_unet.tex#L47)、[门控输入](chapters/ch04_scale_specific.tex#L406)和[整卷推理开销](chapters/ch04_scale_specific.tex#L454)回看后续实验要分别改变什么条件、观察哪些误差。

## 第四章阅读顺序

[第四章](chapters/ch04_scale_specific.tex)从第三章图 3.2 中提前终止的细长区域讲起。沿长轴追踪走向，需要远处的形态信息。沿短轴恢复两侧轮廓，还要辨认各级网格上局部变化的位置。

- [4.2　跨尺度信息](chapters/ch04_scale_specific.tex#L15) 先固定瓶颈和解码器的读出位置，比较生成结构状态时是否沿编码层累积历史信息。再沿 [4.3 节](chapters/ch04_scale_specific.tex#L67)图 4.1 追踪解码器如何把上一级的修正传到下一级。
- [4.4　结构证据](chapters/ch04_scale_specific.tex#L99) 看符号相反的差分为何会相互抵消。对照图 4.2 和 [4.5](chapters/ch04_scale_specific.tex#L133)、[4.6](chapters/ch04_scale_specific.tex#L167)，看同一通道的两个位置如何在共享权重时得到方向相反的修正。
- [4.7.1　两组实验](chapters/ch04_scale_specific.tex#L201) 区分单种子的 12 例评估和两个种子共用的 6 例开发。八器官与五类小结构都含胆囊。[4.7.2](chapters/ch04_scale_specific.tex#L235) 比较五种配置。以残差系数恒为 1 的配置为参照，逐位置残差仍可学习。[4.7.3](chapters/ch04_scale_specific.tex#L271) 结合图 4.3 读病例 8 和 12 的右肾、脾脏，再看右肾上腺和胆囊分别补回多少目标、误分多少体素。
- [4.7.4　归一化与差分](chapters/ch04_scale_specific.tex#L355) 先读表 4.6 的绝对值，再读表 4.7 的差值。[4.7.5](chapters/ch04_scale_specific.tex#L406) 比较同容量门控网络的当前窗口输入与固定均值输入。结合图 4.4 看同一病例在两个种子下的差异。[4.7.6](chapters/ch04_scale_specific.tex#L454) 将单窗口计算量与整卷耗时放在一起分析。

## 第三章阅读顺序

[第三章](chapters/ch03_vil_unet.tex)从器官末端的分割讲起。沿图 3.1 追踪同一处轮廓，观察瓶颈支路和跳跃连接分别保留了哪些信息。3.4 用记忆更新式解释表 2.1 中的步数差异，3.5 再将两路信息放回同一网格。

- [3.6.3　Synapse](chapters/ch03_vil_unet.tex#L142) 分别按区域重叠与表面距离选择参照，再看左肾、胰腺和胆囊的差异。
- [3.6.4　ACDC](chapters/ch03_vil_unet.tex#L202) 沿左心室腔与心肌的共用轮廓，理解一次局部偏移怎样影响两类分割。
- [3.6.5　深度消融](chapters/ch03_vil_unet.tex#L232) 分开阅读瓶颈模块数量与编码器卷积层数两组实验。[3.6.6](chapters/ch03_vil_unet.tex#L278) 比较参数量与浮点运算量。
- [3.6.7　局部轮廓](chapters/ch03_vil_unet.tex#L310) 对照图 3.2 同一张切片上框内和框外的覆盖，再沿图 3.3 的心肌内外缘观察预测差异。

## 第二章阅读顺序

从[第二章](chapters/ch02_background.tex)的体素坐标和滑窗预测开始。2.2 区分采样步距、感受野与两路特征的空间对齐。2.3.2 的表 2.1 列出同一对相邻特征块在四种遍历次序中的下标，读表时留意哪些操作改变先后，哪些改变间隔。2.4 通过[图 2.1](figures/ch02/sampling_alignment.pdf)的窄峰与线性段解释插值为何会得到不同的结果。2.5 从体素概率到区域重叠与表面距离，最后讨论单个窗口和整卷推理的开销。

## 第一章配图暂缓

[绪论](chapters/ch01_introduction.tex) 1.4 暂保留[现有技术路线图](figures/ch01/ch01_route.png)，图稿待重审。1.1 的动机图 `CH01-MOTIVATION` 暂停制作。[原图说明与历史提示词](docs/FIGURE_BRIEF.md)供后续参考。

## 研究脉络

先读[中文摘要](frontmatter/abstract_cn.tex)和[英文摘要](frontmatter/abstract_en.tex)。再从绪论 1.4、第三章小结读到第四章引言。两次研究之间最关键的一步是，换轴能缩短某些空间邻块在序列中的传递路径，而每个块覆盖的空间范围保持不变。器官窄部在粗网格上可能仅占少数采样点，恢复轮廓还需要更细的局部变化。

| 正文 | 适合查阅的内容 |
|---|---|
| [第一章](chapters/ch01_introduction.tex) | 1.1 的成像与采样问题，1.3–1.4 的研究问题与技术路线 |
| [第二章](chapters/ch02_background.tex) | 2.1 的滑窗融合，2.2–2.4 的特征传递和采样，2.5 的损失、配对评价与推理开销 |
| [第三章](chapters/ch03_vil_unet.tex) | 3.2–3.5 的多方向更新与增强跳跃连接，3.6–3.7 的分结构结果和尺度问题 |
| [第四章](chapters/ch04_scale_specific.tex) | 4.3–4.6 的结构证据生成、三处解码修正与信息传递，4.7 的器官差异、表面距离及开销 |
| [第五章](chapters/ch05_conclusion.tex) | 两项创新如何共同服务于轮廓恢复，以及局部调制和计算效率的研究方向 |

[完整论文入口](main.tex) · [匿名评阅入口](review.tex) · [论文题名](frontmatter/thesis_info.tex) · [参考文献](references.bib)

## 分节阅读

**第一章**　[1.1 研究背景与意义](chapters/ch01_introduction.tex#L6) · [1.2 国内外研究现状](chapters/ch01_introduction.tex#L22) · [1.2.1 基于CNN的医学图像分割方法](chapters/ch01_introduction.tex#L24) · [1.2.2 基于Transformer的医学图像分割方法](chapters/ch01_introduction.tex#L36) · [1.2.3 基于高效长距离建模的医学图像分割方法](chapters/ch01_introduction.tex#L48) · [1.2.4 基于多尺度与结构信息增强的医学图像分割方法](chapters/ch01_introduction.tex#L64) · [1.3 现有方法存在的问题](chapters/ch01_introduction.tex#L80) · [1.4 本文主要研究内容](chapters/ch01_introduction.tex#L92) · [1.4.1 基于Vision-xLSTM的局部–全局协同分割方法](chapters/ch01_introduction.tex#L109) · [1.4.2 基于尺度特异结构证据调制的分割方法](chapters/ch01_introduction.tex#L117) · [1.5 论文组织结构](chapters/ch01_introduction.tex#L129) · [1.6 本章小结](chapters/ch01_introduction.tex#L135)

**第二章**　[2.1 三维医学图像与分割任务](chapters/ch02_background.tex#L3) · [2.2 卷积神经网络与U形编码器–解码器](chapters/ch02_background.tex#L28) · [2.2.1 三维卷积与局部特征提取](chapters/ch02_background.tex#L30) · [2.2.2 U-Net编码器–解码器与跳跃连接](chapters/ch02_background.tex#L57) · [2.3 长距离上下文建模](chapters/ch02_background.tex#L69) · [2.3.1 Transformer与自注意力机制](chapters/ch02_background.tex#L73) · [2.3.2 xLSTM与Vision-xLSTM](chapters/ch02_background.tex#L94) · [2.4 多尺度特征与尺度结构信息](chapters/ch02_background.tex#L131) · [2.5 损失函数与评价指标](chapters/ch02_background.tex#L167) · [2.5.1 分割损失函数](chapters/ch02_background.tex#L171) · [2.5.2 分割精度指标](chapters/ch02_background.tex#L201) · [2.5.3 模型效率指标](chapters/ch02_background.tex#L236) · [2.6 本章小结](chapters/ch02_background.tex#L248)

**第三章**　[3.1 引言](chapters/ch03_vil_unet.tex#L3) · [3.2 ViL-UNet总体架构](chapters/ch03_vil_unet.tex#L13) · [3.3 三维局部特征编码](chapters/ch03_vil_unet.tex#L35) · [3.4 Vision-xLSTM全局上下文建模](chapters/ch03_vil_unet.tex#L43) · [3.4.1 三维特征序列化与多方向建模](chapters/ch03_vil_unet.tex#L47) · [3.4.2 ViL模块及长距离信息交互](chapters/ch03_vil_unet.tex#L72) · [3.5 解码与特征融合](chapters/ch03_vil_unet.tex#L103) · [3.6 实验与结果分析](chapters/ch03_vil_unet.tex#L124) · [3.6.1 数据集与实验设置](chapters/ch03_vil_unet.tex#L128) · [3.6.2 评价指标与对比方法](chapters/ch03_vil_unet.tex#L136) · [3.6.3 Synapse实验结果与分析](chapters/ch03_vil_unet.tex#L142) · [3.6.4 ACDC实验结果与分析](chapters/ch03_vil_unet.tex#L202) · [3.6.5 瓶颈模块数量与编码器卷积层数消融实验](chapters/ch03_vil_unet.tex#L232) · [3.6.6 模型复杂度与效率分析](chapters/ch03_vil_unet.tex#L278) · [3.6.7 可视化分析](chapters/ch03_vil_unet.tex#L310) · [3.7 本章小结](chapters/ch03_vil_unet.tex#L344)

**第四章**　[4.1 引言](chapters/ch04_scale_specific.tex#L3) · [4.2 跨尺度结构建模的前置分析](chapters/ch04_scale_specific.tex#L15) · [4.3 尺度特异结构证据调制方法总体架构](chapters/ch04_scale_specific.tex#L67) · [4.4 尺度特异结构证据建模](chapters/ch04_scale_specific.tex#L99) · [4.5 独立尺度自适应调制](chapters/ch04_scale_specific.tex#L133) · [4.6 结构证据引导的解码增强](chapters/ch04_scale_specific.tex#L167) · [4.7 实验与结果分析](chapters/ch04_scale_specific.tex#L199) · [4.7.1 数据划分与评价指标](chapters/ch04_scale_specific.tex#L201) · [4.7.2 不同解码配置的整体表现](chapters/ch04_scale_specific.tex#L235) · [4.7.3 器官差异与漏分分析](chapters/ch04_scale_specific.tex#L271) · [4.7.4 归一化统计量与结构差分的影响](chapters/ch04_scale_specific.tex#L355) · [4.7.5 通道权重随输入变化的作用](chapters/ch04_scale_specific.tex#L406) · [4.7.6 模型复杂度与推理开销](chapters/ch04_scale_specific.tex#L454) · [4.8 本章小结](chapters/ch04_scale_specific.tex#L481)

**第五章**　[5.1 全文工作总结](chapters/ch05_conclusion.tex#L3) · [5.2 主要研究结论](chapters/ch05_conclusion.tex#L14) · [5.3 局限性与展望](chapters/ch05_conclusion.tex#L39)

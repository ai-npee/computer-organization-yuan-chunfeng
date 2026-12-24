# 《计算机组成与系统结构习题解答和教学指导（第2版）》LaTeX 重建

> **最新修正版 [v1.0.3](https://github.com/ai-npee/computer-organization-yuan-chunfeng/releases/tag/v1.0.3)**：已更正信息页 QQ 群邀请链接及二维码，其他内容保持原样。旧 Release 保留。

原书作者：袁春风。

这是可编辑的排版重建工程，不是出版社制作的电子版。

## 下载与编译

- [本版 PDF（v1.0.3，286 页）](https://github.com/ai-npee/computer-organization-yuan-chunfeng/releases/tag/v1.0.3)
- [历史版本：信息页在卷末（v1.0.1，286 页）](https://github.com/ai-npee/computer-organization-yuan-chunfeng/releases/tag/v1.0.1)
- [历史版本：未加信息页（v1.0.0，285 页）](https://github.com/ai-npee/computer-organization-yuan-chunfeng/releases/tag/v1.0.0)

Windows 安装 TeX Live（含 XeLaTeX、fontspec、xeCJK、Fandol、TikZ、hyperref、xurl）和 Python 3.11 或更新版本。正文随仓所带字体及其许可不变。信息页优先使用可用的宋体、黑体，缺少系统字体时回退到 TeX Live 的 Fandol。

~~~powershell
python -m pip install -r .\project-info\requirements.txt
.\build.ps1 -OutputDirectory .\dist-local
~~~

build.ps1 先把 [latex/main.tex](latex/main.tex) 从可编辑 LaTeX 编译三遍，再编译 [project-info/book-info.tex](project-info/book-info.tex) 并把那一张附到本次刚编好的正文中。**普通源码构建不需要下载旧版 PDF。** 如果省略 -OutputDirectory，输出写到 dist/；要保留已下载的发行 PDF，请另用上面的 dist-local/。

## v1.0.2 的信息页

已批准的“开源信息与交流”页从卷末移至原外封之后（PDF 物理第 2 页），总页数仍为 286。原内封和其他前置页的先后不变，卷末不再重复放信息页，原真实封底仍最后。 信息页的开源链接、QQ群号及矢量二维码不改。

正式发行 PDF 以 v1.0.0 的 285 页 PDF 为底稿，仅增量插入一页，原页内容、图、可选文字、页面尺寸、PDF 页签、书签和链接的真实目标保留。默认构建从项目 LaTeX 重新排版整书，卷前纳入同一页，不依赖旧发行 PDF；校样和正式发行文件的构建元数据可能使 SHA-256 不同。

## 内容与版式

袁春风编著，清华大学出版社。此稿依据用户提供的扫描件逐页目视转写，不是出版社制作的电子版。

- 尺寸 185 × 260 mm。封面色块、线条、正文插图与表格为可编辑对象。封面与书尾的小型图徽和作者肖像保留原扫描局部，没有整页位图。书尾二维码仅按原图已读出的历史文字重新编码，未访问或验证现在是否仍有效。
- 目录显示原书页码，点击章、节标题或页码会跳到真实排版目标；重新断行导致部分 PDF 页与原印页不能一一对应。源码以原印页命名。
- 原件物理第 1–8 页为前置，物理第 9–281 页为原印正文第 1–273 页。物理第 282–283 页是无正文页码的出版书目和封底。原目录列有“参考文献 274”，但所给扫描未含该页；目录照录，不添加空页或虚构链接。封底贴纸下不能辨读的文字标注为遮挡。
- 第 2 章分析应用第 19 题仅保留与情境独立的十进制 0.1 表示和截断误差计算；原印题中武器应用与相关计算未转写，正文有说明。
- 扫描中可见但疑有误植的原文不静改。如原印第 168–169 页第 7 题答案条目与解说不一致；末章个别数值表达式与单位换算按原图转写。


## 字体许可

fonts/ 中保留第三方字体的原许可证。LaTeX 发行版自带的数学字体、Latin Modern 和 Fandol 由 TeX Live 提供；不随包复制商业系统字体。

## 权利说明

本项目有权授权的原创排版代码、样式、编译脚本和说明文档采用 MIT 协议，见 LICENSE。MIT 不涵盖原教材文字、题目、图表、封面、商标及由此重排的 PDF 中的原教材内容。第三方字体按 fonts/ 内各自的许可证分发。

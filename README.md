# 《红楼梦》 · Common Lisp（SBCL）

## 首次开卷

> 按 AGENTS.md 用 SBCL 给《红楼梦》开卷试笔。读过前三回，选第一回里一段值得慢下来的戏。让我读完还能走进刚才的 Lisp 世界，自己发现一件排印稿不会告诉我的事。读本目录的 POETICS、TASTE 和附近眉批，自行取舍。全程及续写返工都不用 TDD 或 SDD，不先写规格、测试、框架。直接写、编译、运行和修订，交给我可执行文件的位置、最短读法和你最舍不得删的一处。

[写法](POETICS.md) · [别部作品的短评](TASTE.md) · [头十回眉批](cues/001-010.md) · [原文索引](sources/chapters.tsv) · [底本与署名](sources/README.md)

底本取自 RTF a560291 所收中文维基文库录文，索引只列本书。此为创作起点，需本机具备对应工具链或允许安装。

## 阅读与构建（第一至十回）

已有可执行文件 `./honglou` 时，最短阅读命令（连读第一至十回，纯正文走 stdout）：

```bash
./honglou
```

- 按回点读或连读：

```bash
./honglou 1
./honglou 2
./honglou 3
./honglou 4
./honglou 5
./honglou 6
./honglou 7
./honglou 8
./honglou 9
./honglou 10
./honglou 9 10
```

- 随行在 stderr 多看几句旁批，或兼看演出中的现场实况：

```bash
./honglou -v
./honglou -vv
```

- 读完直接留在方才那个 SBCL 现场（或在 `梦玉`、`窗外`、`中秋`、`娇杏`、`冷子兴`、`问书`、`摔玉`、`葫芦案`、`梨香院`、`秦氏房中`、`薄命司`、`迷津`、`自鸣钟`、`玻璃炕屏`、`领花`、`焦大`、`识金锁`、`绛芸轩`、`李贵回话`、`闹书房`、`东角门`、`先看脉` 半截停步，探看后输入 `(续演)` 继续）：

```bash
./honglou --repl
./honglou 10 --repl
./honglou --stop 先看脉
```

自行重新编译构建（使用项目内固定工具链或系统 SBCL）：

```bash
sbcl --noinform --non-interactive --load build.lisp
```

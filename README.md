# 《西游记》 · Rust Nightly

## 首次开卷

> 按 AGENTS.md 用 Rust Nightly 给《西游记》开卷试笔。读过前三回，挑第一回里一段好戏，放手写到我翻开源码会怀疑作者居然为这几个字费了这么多工夫，再看一遍又觉得有理。读本目录的 POETICS、TASTE 和附近眉批，自行取舍。全程及续写返工都不用 TDD 或 SDD，不先写规格、测试或框架。直接写、编译、运行和修订，交给我可执行文件的位置、最短读法和你最舍不得删的一处。

[写法](POETICS.md) · [别部作品的短评](TASTE.md) · [头十回眉批](cues/001-010.md) · [原文索引](sources/chapters.tsv) · [底本与署名](sources/README.md)

底本取自 RTF a560291 所收中文维基文库录文，索引只列本书。此为创作起点，需本机具备对应工具链或允许安装。

## 试读与构建

已有发行程序时，在项目根目录点读或连读第一、二回（`sources/xiyouji.txt` 第 1–136 行）：

```bash
./xiyouji 1
./xiyouji 2
./xiyouji 1-2
```

加 `-v` 看旁批，`-vv` 看实际参与演出的类型与因果实据，`--raw` 追到本次构建产物：

```bash
./xiyouji 2 -v
./xiyouji 2 -vv
./xiyouji 2 --raw
```

从源码构建（需 Rust Nightly，本目录固定在 `.toolchain/bin/`）：

```bash
export PATH="$PWD/.toolchain/bin:$PATH"
cargo build --release
cp target/release/xiyouji ./xiyouji
```

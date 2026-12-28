#![feature(type_alias_impl_trait)]
#![feature(coroutines, coroutine_trait, stmt_expr_attributes)]

mod ch01;
mod observer;

use std::env;
use std::process;

use observer::{觀層, 觀象台};

fn 用法() {
    eprintln!("用法：xiyouji [回目] [-v | -vv | --raw]");
    eprintln!("  回目   目前收錄：1（第一回選段：石猴出世至水簾洞稱王）");
    eprintln!("  -v     於 stderr 附行間旁批，看一事來龍去脈");
    eprintln!("  -vv    兼看本次演出實地動用之類型大小、協程與位址");
    eprintln!("  --raw  兼附本次構建之編譯器版本、執行檔與源碼座標");
}

fn main() {
    let mut 層 = 觀層::正文;
    let mut 回目: Option<u32> = None;

    for arg in env::args().skip(1) {
        match arg.as_str() {
            "-h" | "--help" => {
                用法();
                return;
            }
            "-v" => {
                if 層 < 觀層::眉批 {
                    層 = 觀層::眉批;
                }
            }
            "-vv" => {
                if 層 < 觀層::機微 {
                    層 = 觀層::機微;
                }
            }
            "--raw" => {
                層 = 觀層::原生;
            }
            s => {
                if let Ok(n) = s.parse::<u32>() {
                    回目 = Some(n);
                } else {
                    eprintln!("未識之引數：{s}");
                    用法();
                    process::exit(2);
                }
            }
        }
    }

    let mut 觀 = 觀象台::開台(層);
    match 回目.unwrap_or(1) {
        1 => ch01::演第一回選段(&mut 觀),
        n => {
            drop(觀);
            eprintln!("本書目下僅演至第一回選段（第 11–38 行），第 {n} 回尚待後筆。");
            process::exit(1);
        }
    }
}

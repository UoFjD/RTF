#![feature(type_alias_impl_trait)]
#![feature(coroutines, coroutine_trait, stmt_expr_attributes)]
#![feature(auto_traits, negative_impls)]
#![feature(ptr_metadata)]

mod ch01;
mod ch02;
mod ch03;
mod ch04;
mod ch05;
mod ch06;
mod ch07;
mod ch08;
mod ch09;
mod ch10;
mod observer;

use std::env;
use std::mem::size_of_val;
use std::process;

use ch01::oath::花果山群猴;
use ch01::stone::{仙石, 清風, 群猴印};
use ch01::throne::諸洞妖眾;
use ch01::waterfall::瀑布簾帷;
use ch01::天庭舊檔;
use ch03::幽冥生死簿;
use ch07::兜率爐餘燼;
use observer::{觀層, 觀象台};

fn 用法() {
    eprintln!("用法：xiyouji [回目或起訖] [-v | -vv | --raw]");
    eprintln!("  回目   1..=10、1-10 或略去不填（連讀第一至十回）");
    eprintln!("  -v     於 stderr 附行間旁批");
    eprintln!("  -vv    於 stderr 附本次演出之類型、大小與狀態記錄");
    eprintln!("  --raw  於 stderr 附本次構建之編譯器、執行檔與源碼座標");
}

fn 解析回目(s: &str) -> Option<(u32, u32)> {
    if let Some((a, b)) = s.split_once('-') {
        let 起 = a.parse::<u32>().ok()?;
        let 止 = b.parse::<u32>().ok()?;
        if 起 <= 止 {
            Some((起, 止))
        } else {
            None
        }
    } else {
        let n = s.parse::<u32>().ok()?;
        Some((n, n))
    }
}

fn main() {
    let mut 層 = 觀層::正文;
    let mut 指定回: Vec<(u32, u32)> = Vec::new();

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
                if let Some(span) = 解析回目(s) {
                    指定回.push(span);
                } else {
                    eprintln!("未識之引數：{s}");
                    用法();
                    process::exit(2);
                }
            }
        }
    }

    let (起回, 止回) = if 指定回.is_empty() {
        (1, 10)
    } else {
        let min_ch = 指定回.iter().map(|x| x.0).min().unwrap();
        let max_ch = 指定回.iter().map(|x| x.1).max().unwrap();
        (min_ch, max_ch)
    };

    if 起回 < 1 || 止回 > 10 {
        eprintln!("本書目下已成篇至第十回（第 1–10 回），尚不及第 {起回}..={止回} 回。");
        process::exit(1);
    }

    let mut 觀 = 觀象台::開台(層, 起回, 止回);

    let 仙石座標 = concat!(file!(), ":", line!());
    let 山頂仙石 = 仙石::<365, 24, 9, 8>::立於山巔();
    let 石高 = 山頂仙石.高寸;
    let 石圍 = 山頂仙石.圍寸;
    let 石大小 = size_of_val(&山頂仙石);
    let 石卵 = 山頂仙石.迸裂();

    石卵.見風(清風, |石猴| {
        群猴印::召群(|群印| {
            let mut 群猴 = 花果山群猴::聚群(群印);
            let mut 天庭檔: Vec<天庭舊檔> = Vec::new();
            let mut 幽冥 = 幽冥生死簿::取文簿();
            let mut 妖眾 = 諸洞妖眾 {
                七十二洞妖王數: 0,
                獨角鬼王數: 0,
            };
            let mut 爐餘燼 = 兜率爐餘燼 {
                落凡磚塊: 0,
                尚未收拾: false,
            };
            瀑布簾帷::開闢山水(|mut 簾帷| {
                let (悟空, 拱伏) = ch01::演第一回(
                    &mut 觀,
                    石猴,
                    &mut 群猴,
                    &mut 簾帷,
                    ch01::仙石記號 {
                        座標: 仙石座標,
                        高寸: 石高,
                        圍寸: 石圍,
                        大小: 石大小,
                    },
                    &mut 天庭檔,
                );
                if 止回 >= 2 {
                    let (悟空, 拱伏) = ch02::演第二回(&mut 觀, 悟空, 拱伏, &mut 群猴, &mut 簾帷);
                    if 止回 >= 3 {
                        let (悟空, 拱伏) = ch03::演第三回(
                            &mut 觀,
                            悟空,
                            拱伏,
                            &mut 群猴,
                            &mut 簾帷,
                            ch03::三界舊檔 {
                                天庭檔: &天庭檔,
                                幽冥: &mut 幽冥,
                                妖眾: &mut 妖眾,
                            },
                        );
                        if 止回 >= 4 {
                            let (悟空, 拱伏, 大聖位) = ch04::演第四回(
                                &mut 觀,
                                悟空,
                                拱伏,
                                &mut 群猴,
                                &幽冥,
                                &mut 妖眾,
                            );
                            if 止回 >= 5 {
                                let (悟空, 拱伏, 赤腳) = ch05::演第五回(
                                    &mut 觀,
                                    悟空,
                                    拱伏,
                                    &mut 群猴,
                                    &mut 簾帷,
                                    &mut 妖眾,
                                    大聖位,
                                );
                                if 止回 >= 6 {
                                    let (受縛, 拱伏) = ch06::演第六回(
                                        &mut 觀,
                                        悟空,
                                        拱伏,
                                        &mut 群猴,
                                        &mut 簾帷,
                                        赤腳,
                                    );
                                    if 止回 >= 7 {
                                        let (五行山, 拱伏) = ch07::演第七回(
                                            &mut 觀,
                                            受縛,
                                            拱伏,
                                            &mut 爐餘燼,
                                        );
                                        if 止回 >= 8 {
                                            let (_五行山, _拱伏, _行囊, 東行) =
                                                ch08::演第八回(
                                                    &mut 觀,
                                                    五行山,
                                                    拱伏,
                                                    &mut 群猴,
                                                );
                                            if 止回 >= 9 {
                                                let _法師 = ch09::演第九回(&mut 觀);
                                                if 止回 >= 10 {
                                                    let _ = ch10::演第十回(&mut 觀, &東行);
                                                }
                                            }
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            });
        });
    });

    if 層 >= 觀層::原生 {
        let exe = std::env::current_exe()
            .map(|p| p.display().to_string())
            .unwrap_or_else(|_| "<unknown>".into());
        觀.原(&format!(
            "編譯器={} | 目標={} | 模式={}(opt-level={})",
            env!("XYJ_RUSTC_VERSION"),
            env!("XYJ_TARGET"),
            env!("XYJ_PROFILE"),
            env!("XYJ_OPT_LEVEL"),
        ));
        觀.原(&format!("本次執行檔={}", exe));
    }
}

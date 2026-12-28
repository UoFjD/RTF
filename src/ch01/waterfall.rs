use std::marker::PhantomData;
use std::ops::{Coroutine, CoroutineState};
use std::pin::pin;

use crate::ch01::stone::{靈根印, 猿身};

pub struct 洞印<'洞>(PhantomData<fn(&'洞 ()) -> &'洞 ()>);

pub struct 通海暗渠 {
    pub 水脈: &'static str,
}

pub struct 鐵板橋 {
    pub 橋下之水: &'static str,
    pub 暗渠: 通海暗渠,
}

pub struct 石碣 {
    pub 楷書大字: &'static str,
}

#[derive(Clone, Copy, PartialEq, Eq)]
pub enum 器物名 {
    石窩,
    石灶,
    石碗,
    石盆,
    石床,
    石凳,
}

impl 器物名 {
    pub fn 漢字(self) -> &'static str {
        match self {
            Self::石窩 => "石窩",
            Self::石灶 => "石灶",
            Self::石碗 => "石碗",
            Self::石盆 => "石盆",
            Self::石床 => "石床",
            Self::石凳 => "石凳",
        }
    }
}

pub struct 洞中器物 {
    pub 名: 器物名,
    pub 搬動次數: usize,
    pub 佔據者: &'static str,
}

pub struct 水簾洞天<'洞> {
    _洞印: 洞印<'洞>,
    pub 鐵板橋: 鐵板橋,
    pub 石碣: 石碣,
    pub 家當: Vec<洞中器物>,
}

pub struct 瀑布簾帷<'洞> {
    洞天: 水簾洞天<'洞>,
}

impl<'洞> 瀑布簾帷<'洞> {
    pub fn 開闢山水<R>(f: impl for<'d> FnOnce(瀑布簾帷<'d>) -> R) -> R {
        let 洞天 = 水簾洞天 {
            _洞印: 洞印(PhantomData),
            鐵板橋: 鐵板橋 {
                橋下之水: "橋下之水，沖貫於石竅之間，倒掛流出去，遮閉了橋門",
                暗渠: 通海暗渠 {
                    水脈: "水通東海龍宮",
                },
            },
            石碣: 石碣 {
                楷書大字: "花果山福地，水簾洞洞天",
            },
            家當: vec![
                洞中器物 { 名: 器物名::石窩, 搬動次數: 0, 佔據者: "無主" },
                洞中器物 { 名: 器物名::石灶, 搬動次數: 0, 佔據者: "無主" },
                洞中器物 { 名: 器物名::石碗, 搬動次數: 0, 佔據者: "無主" },
                洞中器物 { 名: 器物名::石盆, 搬動次數: 0, 佔據者: "無主" },
                洞中器物 { 名: 器物名::石床, 搬動次數: 0, 佔據者: "無主" },
                洞中器物 { 名: 器物名::石凳, 搬動次數: 0, 佔據者: "無主" },
            ],
        };
        f(瀑布簾帷 { 洞天 })
    }

    pub fn 窺見簾外水勢(&self) -> &'static str {
        self.洞天.鐵板橋.橋下之水
    }

    pub fn 暗渠深度提示(&self) -> &'static str {
        self.洞天.鐵板橋.暗渠.水脈
    }

    pub fn 魔王劫奪家當(&mut self) -> Vec<洞中器物> {
        let mut 被奪 = Vec::new();
        let mut 餘下 = Vec::new();
        for mut 物 in self.洞天.家當.drain(..) {
            if matches!(物.名, 器物名::石盆 | 器物名::石碗) {
                物.佔據者 = "混世魔王";
                被奪.push(物);
            } else {
                餘下.push(物);
            }
        }
        self.洞天.家當 = 餘下;
        被奪
    }

    pub fn 歸還洞中家當(&mut self, mut 失物: Vec<洞中器物>) {
        for 物 in &mut 失物 {
            物.佔據者 = "花果山群猴";
        }
        self.洞天.家當.extend(失物);
    }

    pub fn 窺見家當一覽(&self) -> Vec<(&'static str, usize, &'static str)> {
        self.洞天
            .家當
            .iter()
            .map(|w| (w.名.漢字(), w.搬動次數, w.佔據者))
            .collect()
    }
}

struct 不傷護身<'身> {
    身: Option<猿身<'身>>,
}

impl<'身> 不傷護身<'身> {
    fn 護持(身: 猿身<'身>) -> Self {
        Self { 身: Some(身) }
    }

    fn 完好取出(mut self) -> 猿身<'身> {
        self.身.take().expect("護身未失")
    }
}

impl<'身> Drop for 不傷護身<'身> {
    fn drop(&mut self) {
        if self.身.is_some() {
            panic!("躍瀑未竟而墜，傷了身體！");
        }
    }
}

pub enum 初入節次 {
    瞑目在瀑中,
    見橋與石碣 {
        橋景: &'static str,
        碣文: &'static str,
    },
}

pub struct 源頭之證<'洞, '身> {
    _洞: PhantomData<fn(&'洞 ()) -> &'洞 ()>,
    _身: PhantomData<fn(&'身 ()) -> &'身 ()>,
    pub 碣文: &'static str,
    pub 橋水之理: &'static str,
}

pub struct 口述見聞 {
    pub 碣文: &'static str,
    pub 水理: &'static str,
}

impl<'洞, '身> 源頭之證<'洞, '身> {
    pub fn 報信(&self) -> 口述見聞 {
        口述見聞 {
            碣文: self.碣文,
            水理: if self.橋水之理.contains("遮閉了橋門") {
                "橋下沖貫石橋，倒掛下來遮閉門戶的"
            } else {
                self.橋水之理
            },
        }
    }
}

pub struct 兩度出入之證<'洞, '身> {
    _洞: PhantomData<fn(&'洞 ()) -> &'洞 ()>,
    _身: PhantomData<fn(&'身 ()) -> &'身 ()>,
    pub 往返次數: u8,
    pub 碣文: &'static str,
}

pub struct 眾猴親見洞天<'洞, '群> {
    _洞: PhantomData<fn(&'洞 ()) -> &'洞 ()>,
    _群: PhantomData<fn(&'群 ()) -> &'群 ()>,
    pub 碣文: &'static str,
}

pub struct 搬搶餘局 {
    pub 總搬動次數: usize,
    pub 器物歸屬: Vec<(&'static str, usize, &'static str)>,
    pub 猴王手中所持件數: usize,
}

pub fn 初探水簾<'洞, '身>(
    簾: &瀑布簾帷<'洞>,
    身: 猿身<'身>,
    mut 觀察: impl FnMut(&初入節次),
) -> (猿身<'身>, 源頭之證<'洞, '身>) {
    let 躍 = #[coroutine] move || {
        let 護 = 不傷護身::護持(身);
        yield 初入節次::瞑目在瀑中;

        let 橋景 = 簾.洞天.鐵板橋.橋下之水;
        let 碣文 = 簾.洞天.石碣.楷書大字;
        yield 初入節次::見橋與石碣 { 橋景, 碣文 };

        let 證 = 源頭之證 {
            _洞: PhantomData,
            _身: PhantomData,
            碣文,
            橋水之理: 橋景,
        };
        let 歸身 = 護.完好取出();
        (歸身, 證)
    };

    let mut 躍 = pin!(躍);
    loop {
        match 躍.as_mut().resume(()) {
            CoroutineState::Yielded(節) => 觀察(&節),
            CoroutineState::Complete(果) => return 果,
        }
    }
}

pub enum 再入節次 {
    先登躍瀑,
    眾猴爭搶過橋,
}

pub struct 入洞猴隊<'a> {
    pub 名號: &'a [&'static str],
    pub 膽氣: &'a [&'static str],
    pub 精力: &'a mut [usize],
}

pub fn 領眾再入<'洞, '身, '群>(
    簾: &mut 瀑布簾帷<'洞>,
    身: 猿身<'身>,
    前證: 源頭之證<'洞, '身>,
    _群印: &靈根印<'群>,
    猴隊: 入洞猴隊<'_>,
    mut 觀察: impl FnMut(&再入節次),
) -> (
    猿身<'身>,
    兩度出入之證<'洞, '身>,
    眾猴親見洞天<'洞, '群>,
    搬搶餘局,
) {
    let 領行 = #[coroutine] move || {
        let 護 = 不傷護身::護持(身);
        yield 再入節次::先登躍瀑;

        let mut 先進 = Vec::new();
        let mut 後進 = Vec::new();
        for (idx, &膽) in 猴隊.膽氣.iter().enumerate() {
            if 膽 == "膽大" {
                先進.push(idx);
            } else {
                後進.push(idx);
            }
        }
        先進.extend(後進);

        let mut 總搬動次數 = 0usize;
        let 家當數 = 簾.洞天.家當.len();
        let mut 輪 = 0usize;
        while 猴隊.精力.iter().any(|&e| e > 0) {
            for &idx in &先進 {
                if 猴隊.精力[idx] > 0 {
                    let 物 = &mut 簾.洞天.家當[(idx + 輪 * 2) % 家當數];
                    物.搬動次數 += 1;
                    物.佔據者 = 猴隊.名號[idx % 猴隊.名號.len()];
                    猴隊.精力[idx] -= 1;
                    總搬動次數 += 1;
                }
            }
            輪 += 1;
        }
        yield 再入節次::眾猴爭搶過橋;

        let 歸屬 = 簾.窺見家當一覽();

        let 雙證 = 兩度出入之證 {
            _洞: PhantomData,
            _身: PhantomData,
            往返次數: 2,
            碣文: 前證.碣文,
        };
        let 眾見 = 眾猴親見洞天 {
            _洞: PhantomData,
            _群: PhantomData,
            碣文: 簾.洞天.石碣.楷書大字,
        };
        let 餘局 = 搬搶餘局 {
            總搬動次數,
            器物歸屬: 歸屬,
            猴王手中所持件數: 0,
        };
        let 歸身 = 護.完好取出();
        (歸身, 雙證, 眾見, 餘局)
    };

    let mut 領行 = pin!(領行);
    loop {
        match 領行.as_mut().resume(()) {
            CoroutineState::Yielded(節) => 觀察(&節),
            CoroutineState::Complete(果) => return 果,
        }
    }
}

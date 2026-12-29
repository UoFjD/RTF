use crate::ch01::oath::{猴眾成員, 被擄子姪, 眾猴拱伏};
use crate::ch01::stone::{毫毛小猴, 法名, 石猴, 金光潛息, 無名};

pub struct 祖師問難 {
    _密印: (),
}

impl 祖師問難 {
    pub fn 登壇追問() -> Self {
        Self { _密印: () }
    }
}

pub struct 著衣裝束 {
    pub 冠帽: &'static str,
    pub 上衣: &'static str,
    pub 腰絛: &'static str,
    pub 足靴: &'static str,
    pub 外袍: Option<&'static str>,
}

#[derive(Clone, Copy)]
pub enum 棒形 {
    初見巨柱,
    兩丈碗口,
    繡花針兒,
    法天象地,
}

pub struct 如意金箍棒<const 斤重: u32> {
    pub 名號: &'static str,
    pub 形態: 棒形,
    pub 長丈: f32,
}

impl<const 斤重: u32> 如意金箍棒<斤重> {
    pub const fn 神珍出世(名號: &'static str) -> Self {
        Self {
            名號,
            形態: 棒形::初見巨柱,
            長丈: 2.2,
        }
    }

    pub fn 隨心變細(&mut self) {
        self.形態 = 棒形::兩丈碗口;
        self.長丈 = 2.0;
    }

    pub fn 變繡花針(&mut self) {
        self.形態 = 棒形::繡花針兒;
        self.長丈 = 0.01;
    }

    pub fn 還復原形(&mut self) {
        self.形態 = 棒形::初見巨柱;
        self.長丈 = 2.0;
    }

    pub fn 法天象地(&mut self) {
        self.形態 = 棒形::法天象地;
        self.長丈 = 10_000.0;
    }

    pub fn 斤兩(&self) -> u32 {
        斤重
    }
}

pub enum 隨身兵器 {
    赤手空拳,
    混世大刀,
    如意棒(如意金箍棒<13_500>),
}

impl 隨身兵器 {
    pub fn 掣出金箍棒(&mut self) -> Option<&mut 如意金箍棒<13_500>> {
        match self {
            Self::如意棒(棒) => Some(棒),
            _ => None,
        }
    }
}

pub struct 仙道本領 {
    pub 口訣: &'static str,
    pub 變化數: u8,
    pub 觔斗里數: u32,
    pub 毫毛數: u32,
}

pub struct 師門禁約 {
    師承: &'static str,
    許提起否: bool,
}

impl 師門禁約 {
    pub fn 叮嚀禁言(師承: &'static str) -> Self {
        Self {
            師承,
            許提起否: false,
        }
    }

    pub fn 問起師承時口風(&self) -> &'static str {
        if self.許提起否 {
            self.師承
        } else {
            "自家會的"
        }
    }
}

pub enum 場中猴影<'生, '群> {
    毫毛所化(毫毛小猴<'生>),
    舊日同類(被擄子姪<'群>),
}

pub struct 諸洞妖眾 {
    pub 七十二洞妖王數: usize,
    pub 獨角鬼王數: usize,
}

pub struct 孫悟空<'生> {
    pub 本體: 石猴<'生, 金光潛息, 法名>,
    pub 裝束: 著衣裝束,
    pub 兵器: 隨身兵器,
    pub 本領: Option<仙道本領>,
    pub 禁約: Option<師門禁約>,
    pub 仙籙: Option<&'static str>,
    pub 金丹葫蘆數: u8,
    pub 火眼金睛: bool,
}

impl<'生> 孫悟空<'生> {
    pub fn 得名立身(本體: 石猴<'生, 金光潛息, 法名>, 裝束: 著衣裝束) -> Self {
        Self {
            本體,
            裝束,
            兵器: 隨身兵器::赤手空拳,
            本領: None,
            禁約: None,
            仙籙: None,
            金丹葫蘆數: 0,
            火眼金睛: false,
        }
    }

    pub fn 朝上唱喏(&self) -> &'static str {
        "朝上唱個喏，道聲謝恩"
    }

    pub fn 習成仙道(&mut self, 口訣: &'static str, 變化數: u8, 觔斗里數: u32, 毫毛數: u32) {
        self.本領 = Some(仙道本領 {
            口訣,
            變化數,
            觔斗里數,
            毫毛數,
        });
    }

    pub fn 變松樹<'a>(&'a mut self) -> 松樹幻相<'a, '生> {
        let 變化數 = self.本領.as_ref().expect("尚未學變化之法").變化數;
        assert_eq!(變化數, 72);
        松樹幻相 { 本主: self }
    }

    pub fn 立師門禁約(&mut self, 師承: &'static str) {
        assert!(self.本領.is_some());
        self.禁約 = Some(師門禁約::叮嚀禁言(師承));
    }

    pub fn 使身外身法(&self, 數目: usize) -> Vec<毫毛小猴<'生>> {
        assert!(self.本領.as_ref().is_some_and(|b| b.毫毛數 == 84_000));
        self.本體.拔毫毛變小猴(數目)
    }

    pub fn 抖身收場中諸猴<'群>(
        &mut self,
        場中: Vec<場中猴影<'生, '群>>,
    ) -> (usize, Vec<被擄子姪<'群>>) {
        let mut 收回數 = 0usize;
        let mut 收不上身者 = Vec::new();
        for 影 in 場中 {
            match 影 {
                場中猴影::毫毛所化(毛) => {
                    self.本體.收還一毛(毛);
                    收回數 += 1;
                }
                場中猴影::舊日同類(子姪) => {
                    收不上身者.push(子姪);
                }
            }
        }
        (收回數, 收不上身者)
    }

    pub fn 抖身收毫毛(&mut self, 毛猴: Vec<毫毛小猴<'生>>) -> usize {
        self.本體.抖上身來(毛猴)
    }
}

pub struct 松樹幻相<'a, '生> {
    本主: &'a mut 孫悟空<'生>,
}

impl<'a, '生> 松樹幻相<'a, '生> {
    pub fn 詩相(&self) -> [&'static str; 2] {
        [
            "鬱鬱含煙貫四時，凌雲直上秀貞姿。",
            "全無一點妖猴像，盡是經霜耐雪枝。",
        ]
    }

    pub fn 現了本相(self) -> &'a mut 孫悟空<'生> {
        self.本主
    }
}

pub trait 猴王<'生> {
    fn 稱號(&self) -> &'static str;
    fn 禮拜班數(&self) -> usize;
    fn 分派君臣佐使(&self, 群: &mut [猴眾成員]);
    fn 朝遊暮宿(&self) -> (&'static str, &'static str);
    fn 四時生涯(&self) -> [(&'static str, &'static str); 4];
    fn 吐露本源(self, 問: &祖師問難) -> (石猴<'生, 金光潛息, 無名>, 眾猴拱伏<'生>);
}

mod 隱石 {
    use super::*;

    struct 隱石王座<'生> {
        內相: 石猴<'生, 金光潛息, 無名>,
        拱伏: 眾猴拱伏<'生>,
    }

    impl<'生> 猴王<'生> for 隱石王座<'生> {
        fn 稱號(&self) -> &'static str {
            "美猴王"
        }

        fn 禮拜班數(&self) -> usize {
            self.拱伏.禮拜班次.len()
        }

        fn 分派君臣佐使(&self, 群: &mut [猴眾成員]) {
            const 班職: [&str; 4] = ["君之輔佐", "前部先鋒", "巡山右使", "洞中散班"];
            for (idx, 猴) in 群.iter_mut().enumerate() {
                猴.職司 = 班職[idx.min(班職.len() - 1)];
            }
        }

        fn 朝遊暮宿(&self) -> (&'static str, &'static str) {
            ("朝遊花果山", "暮宿水簾洞")
        }

        fn 四時生涯(&self) -> [(&'static str, &'static str); 4] {
            [
                ("春", "採百花為飲食"),
                ("夏", "尋諸果作生涯"),
                ("秋", "收芋栗延時節"),
                ("冬", "覓黃精度歲華"),
            ]
        }

        fn 吐露本源(self, _問: &祖師問難) -> (石猴<'生, 金光潛息, 無名>, 眾猴拱伏<'生>) {
            (self.內相, self.拱伏)
        }
    }

    pub type 美猴王<'生> = impl 猴王<'生>;

    #[define_opaque(美猴王)]
    pub fn 將石字兒隱了<'生>(
        石猿: 石猴<'生, 金光潛息, 無名>,
        拱伏: 眾猴拱伏<'生>,
    ) -> 美猴王<'生> {
        隱石王座 {
            內相: 石猿,
            拱伏,
        }
    }
}

pub use 隱石::{將石字兒隱了, 美猴王};

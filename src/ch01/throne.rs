use crate::ch01::oath::{猴眾成員, 眾猴拱伏};
use crate::ch01::stone::{金光潛息, 石猴, 無名};

pub trait 猴王<'生> {
    fn 稱號(&self) -> &'static str;
    fn 禮拜班數(&self) -> usize;
    fn 分派君臣佐使(&self, 群: &mut [猴眾成員]);
    fn 朝遊暮宿(&self) -> (&'static str, &'static str);
    fn 四時生涯(&self) -> [(&'static str, &'static str); 4];
}

mod 隱石 {
    use super::*;

    struct 隱石王座<'生> {
        _內相: 石猴<'生, 金光潛息, 無名>,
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
    }

    pub type 美猴王<'生> = impl 猴王<'生>;

    #[define_opaque(美猴王)]
    pub fn 將石字兒隱了<'生>(
        石猿: 石猴<'生, 金光潛息, 無名>,
        拱伏: 眾猴拱伏<'生>,
    ) -> 美猴王<'生> {
        隱石王座 {
            _內相: 石猿,
            拱伏,
        }
    }
}

pub use 隱石::{將石字兒隱了, 美猴王};

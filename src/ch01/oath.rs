use std::marker::PhantomData;

use crate::ch01::stone::{靈根印, 猿身};
use crate::ch01::waterfall::{口述見聞, 兩度出入之證, 眾猴親見洞天};

pub struct 猴眾成員 {
    pub 類屬: &'static str,
    pub 齒歲: u16,
    pub 膽氣: &'static str,
    pub 精力: usize,
    pub 職司: &'static str,
}

pub struct 被擄子姪<'群> {
    _群: PhantomData<fn(&'群 ()) -> &'群 ()>,
    pub 成員: 猴眾成員,
}

pub struct 花果山群猴<'群> {
    pub 群印: 靈根印<'群>,
    pub 成員: Vec<猴眾成員>,
}

impl<'群> 花果山群猴<'群> {
    pub fn 聚群(群印: 靈根印<'群>) -> Self {
        Self {
            群印,
            成員: vec![
                猴眾成員 { 類屬: "老猿猴", 齒歲: 68, 膽氣: "膽大", 精力: 4, 職司: "未分派" },
                猴眾成員 { 類屬: "赤尻馬猴", 齒歲: 54, 膽氣: "膽大", 精力: 5, 職司: "未分派" },
                猴眾成員 { 類屬: "通背猿猴", 齒歲: 49, 膽氣: "膽大", 精力: 5, 職司: "未分派" },
                猴眾成員 { 類屬: "山中獼猴", 齒歲: 23, 膽氣: "膽小", 精力: 3, 職司: "未分派" },
                猴眾成員 { 類屬: "跳澗小猴", 齒歲: 9, 膽氣: "膽小", 精力: 3, 職司: "未分派" },
            ],
        }
    }

    pub fn 名號一覽(&self) -> Vec<&'static str> {
        self.成員.iter().map(|m| m.類屬).collect()
    }

    pub fn 膽氣一覽(&self) -> Vec<&'static str> {
        self.成員.iter().map(|m| m.膽氣).collect()
    }

    pub fn 取精力表(&self) -> Vec<usize> {
        self.成員.iter().map(|m| m.精力).collect()
    }

    pub fn 寫回精力(&mut self, 新精力: &[usize]) {
        for (m, &e) in self.成員.iter_mut().zip(新精力.iter()) {
            m.精力 = e;
        }
    }

    pub fn 是否力倦神疲(&self) -> bool {
        self.成員.iter().all(|m| m.精力 == 0)
    }

    pub fn 通背猿猴在列(&self) -> Option<&猴眾成員> {
        self.成員.iter().find(|m| m.類屬 == "通背猿猴")
    }

    pub fn 被魔王攝去子姪(&mut self) -> Vec<被擄子姪<'群>> {
        let mut 被攝 = Vec::new();
        let mut 留守 = Vec::new();
        for m in self.成員.drain(..) {
            if m.齒歲 < 30 {
                被攝.push(被擄子姪 {
                    _群: PhantomData,
                    成員: m,
                });
            } else {
                留守.push(m);
            }
        }
        self.成員 = 留守;
        被攝
    }

    pub fn 救回子姪(&mut self, 歸來: Vec<被擄子姪<'群>>) {
        for z in 歸來 {
            self.成員.push(z.成員);
        }
        self.成員.sort_by_key(|a| std::cmp::Reverse(a.齒歲));
    }

    pub fn 連呼立約<'約>(&self) -> 待應之約<'約, '群> {
        待應之約 {
            _約: PhantomData,
            _群: PhantomData,
            呼聲次數: 3,
        }
    }
}

pub struct 待應之約<'約, '群> {
    _約: PhantomData<fn(&'約 ()) -> &'約 ()>,
    _群: PhantomData<fn(&'群 ()) -> &'群 ()>,
    pub 呼聲次數: u8,
}

impl<'約, '群> 待應之約<'約, '群> {
    pub fn 應聲承約<'身>(self, _身: &猿身<'身>) -> 已許之約<'約, '群, '身> {
        assert_eq!(self.呼聲次數, 3, "須連呼三聲以定公約");
        已許之約 {
            _約: self._約,
            _群: self._群,
            _身: PhantomData,
            已履約: false,
        }
    }
}

#[must_use = "眾猴立約既成，不可失信棄約"]
pub struct 已許之約<'約, '群, '身> {
    _約: PhantomData<fn(&'約 ()) -> &'約 ()>,
    _群: PhantomData<fn(&'群 ()) -> &'群 ()>,
    _身: PhantomData<fn(&'身 ()) -> &'身 ()>,
    已履約: bool,
}

impl<'約, '群, '身> Drop for 已許之約<'約, '群, '身> {
    fn drop(&mut self) {
        if !self.已履約 {
            panic!("人而無信，不知其可！");
        }
    }
}

impl<'約, '群, '身> 已許之約<'約, '群, '身> {
    pub fn 僅憑口信可否稱王(&self, _口信: &口述見聞) -> Result<(), &'static str> {
        Err("你還先走，帶我們進去！進去！")
    }

    pub fn 履約拜王<'洞>(
        mut self,
        _身: &猿身<'身>,
        雙返: 兩度出入之證<'洞, '身>,
        眾見: 眾猴親見洞天<'洞, '群>,
        群: &mut 花果山群猴<'群>,
    ) -> 眾猴拱伏<'身> {
        assert!(群.是否力倦神疲(), "群猴尚在爭搶盆碗，未至力倦神疲");
        assert_eq!(雙返.往返次數, 2, "須進來又出去，出去又進來");
        assert_eq!(雙返.碣文, 眾見.碣文);

        // 序齒排班：年長者居前
        群.成員.sort_by_key(|a| std::cmp::Reverse(a.齒歲));
        self.已履約 = true;

        眾猴拱伏 {
            _身: PhantomData,
            禮拜班次: 群.成員.iter().map(|m| (m.類屬, m.齒歲)).collect(),
        }
    }
}

pub struct 眾猴拱伏<'身> {
    _身: PhantomData<fn(&'身 ()) -> &'身 ()>,
    pub 禮拜班次: Vec<(&'static str, u16)>,
}

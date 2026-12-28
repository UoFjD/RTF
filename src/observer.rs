use std::io::{self, Write};

#[derive(Clone, Copy, PartialEq, Eq, PartialOrd, Ord)]
pub enum 觀層 {
    正文,
    眉批,
    機微,
    原生,
}

pub struct 觀象台 {
    層: 觀層,
    out: io::BufWriter<io::StdoutLock<'static>>,
    err: io::BufWriter<io::StderrLock<'static>>,
}

impl 觀象台 {
    pub fn 開台(層: 觀層) -> Self {
        let out = io::BufWriter::new(io::stdout().lock());
        let err = io::BufWriter::new(io::stderr().lock());
        Self { 層, out, err }
    }

    pub fn 層級(&self) -> 觀層 {
        self.層
    }

    pub fn 題目(&mut self, line: &str) {
        let _ = writeln!(self.out, "{line}\n");
    }

    pub fn 正文(&mut self, para: &str) {
        let _ = writeln!(self.out, "{para}\n");
    }

    pub fn 詩(&mut self, lines: &[&str]) {
        for l in lines {
            let _ = writeln!(self.out, "    {l}");
        }
        let _ = writeln!(self.out);
    }

    pub fn 批(&mut self, msg: &str) {
        if self.層 >= 觀層::眉批 {
            let _ = self.out.flush();
            let _ = writeln!(self.err, "  [-v] {msg}");
            let _ = self.err.flush();
        }
    }

    pub fn 微(&mut self, msg: &str) {
        if self.層 >= 觀層::機微 {
            let _ = self.out.flush();
            let _ = writeln!(self.err, "  [-vv] {msg}");
            let _ = self.err.flush();
        }
    }

    pub fn 原(&mut self, msg: &str) {
        if self.層 >= 觀層::原生 {
            let _ = self.out.flush();
            let _ = writeln!(self.err, "  [--raw] {msg}");
            let _ = self.err.flush();
        }
    }
}

impl Drop for 觀象台 {
    fn drop(&mut self) {
        let _ = self.out.flush();
        let _ = self.err.flush();
    }
}

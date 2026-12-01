app [main!] { pf: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst" }

import DayOne
import pf.File
import pf.Stdout

main! = |_args| {
	var $lines = []
	for! line in File.open_reader!("inputs/d1p1.txt")?.lines() {
		match U64.from_str(line?) {
			Ok(n) => {
				$lines = $lines.append(n)
			}
			Err(_) => crash "Could not parse u64"
		}
	}

	Stdout.line!("Day 1 part 1: ${DayOne.part_one($lines).to_str()}")?
	Stdout.line!("Day 1 part 1: ${DayOne.part_two($lines).to_str()}")
}

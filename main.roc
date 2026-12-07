app [main!] { pf: platform "https://github.com/roc-lang/basic-cli/releases/download/0.28.1/7brgwR8YUqfeGrkdfF1V4GPPN7DnP7ftqub9KcrTEZtr.tar.zst" }

import DayOne
import DayTwo
import pf.File
import pf.Stdout
import pf.Path
import pf.IOErr
# import pf.FileErr

main! = |_args| {
	d1_input = read_ints!("inputs/d1p1.txt")?
	Stdout.line!("Day 1 part 1: ${DayOne.part_one(d1_input).to_str()}")?
	Stdout.line!("Day 1 part 1: ${DayOne.part_two(d1_input).to_str()}")?

	d2_input = Path.read_utf8!("inputs/d2.txt")?
	Stdout.line!("Day 2 part 1: ${DayTwo.part_one(d2_input).to_str()}")?
	Stdout.line!("Day 2 part 2: ${DayTwo.part_two(d2_input).to_str()}")?

	Ok({})
}

read_ints! : Path => Try(
	List(U64),
	[
		PathErr(IOErr, Path),
		FileErr(IOErr),
		BadUtf8({ index : U64, problem : Utf8Problem }),
	],
)
read_ints! = |path| {
	var $lines = []

	for! line in File.open_reader!(path)?.lines() {
		match U64.from_str(line?) {
			Ok(n) => {
				$lines = $lines.append(n)
			}
			Err(_) => crash "Could not parse u64"
		}
	}

	Ok($lines)
}

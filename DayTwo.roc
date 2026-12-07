

pattern = "roygbv" |> Str.iter_utf8 |> List.from_iter

len = List.len(pattern)

DayTwo :: { part_one : Str -> U64 }.{

	part_one : Str -> U64
	part_one = |input| {
		var $x = 0

		for instr in input |> Str.trim |> Str.iter_utf8 {
			cur_colour = $x % len

			incr = match pattern.find_first_index(|z| z == instr) {
				Ok(i) => i
				Err(_) => crash "Instruction not found"
			}

			jump = match incr.minus_try(cur_colour) {
				Ok(0) => len
				Ok(j) => j
				Err(_) => len - (cur_colour - incr)
			}

			$x = $x + jump
		}

		$x
	}
}

expect DayTwo.part_one("obbvb") == 16
expect DayTwo.part_one("roygbv") == 11
expect DayTwo.part_one("vbgyor") == 30
expect DayTwo.part_one("vvvvvv") == 35

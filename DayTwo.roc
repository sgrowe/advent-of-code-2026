

pattern = "roygbv" |> Str.iter_utf8 |> List.from_iter

len = List.len(pattern)

DayTwo :: { part_one : Str -> U64, part_two : Str -> U64 }.{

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

	part_two : Str -> U64
	part_two = |input| {
		sort_order = pattern.iter() |> Iter.with_index
			|> Iter.map(
				|(index, char)| (
					char,
					# special case, red comes first
					if (char == 114) len else index,
				),
			)
			|> Dict.from_iter

		chars = input.iter_utf8() |> List.from_iter

		rearranged = List.sort_by_reversed(chars, |x| sort_order.get(x).ok_or(0)) |> Str.from_utf8_lossy

		part_one(rearranged)
	}
}

expect DayTwo.part_one("obbvb") == 16
expect DayTwo.part_one("roygbv") == 11
expect DayTwo.part_one("vbgyor") == 30
expect DayTwo.part_one("vvvvvv") == 35

expect DayTwo.part_two("rybryb") == 32
expect DayTwo.part_two("vrvbvg") == 33
expect DayTwo.part_two("groovyyoyo") == 55
expect DayTwo.part_two("roygbvroygbvroygbv") == 103

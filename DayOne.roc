
DayOne :: { part_one : List(U64) -> U64, part_two : List(U64) -> U64 }.{

	part_one : List(U64) -> U64
	part_one = |nums| {
		var $counts = Dict.empty()

		for x in nums {
			$counts = Dict.update(
				$counts,
				x,
				|prev| match prev {
					Err(Missing) => Ok(1)
					Ok(value) => Ok(value + 1)
				},
			)
		}

		Dict.to_list($counts)
			|> List.sort_by_reversed(|(_, count)| count)
			|> List.take_first(3)
			|> List.map(|(x, _)| x)
			|> List.fold(1, |a, b| a * b)
	}

	part_two : List(U64) -> U64
	part_two = |nums| {
		var $counts = Dict.empty()

		for x in nums {
			$counts = Dict.update(
				$counts,
				x,
				|prev| match prev {
					Err(Missing) => Ok(1)
					Ok(value) => Ok(value + 1)
				},
			)
		}

		Dict.to_list($counts)
			|> List.sort_by(|(_, count)| count)
			|> List.take_first(3)
			|> List.map(|(x, _)| x)
			|> List.fold(1, |a, b| a * b)
	}
}

test_input = [
	57,
	57,
	55,
	57,
	76,
	78,
	57,
	45,
	43,
	78,
	43,
	76,
	43,
	78,
	57,
	45,
	57,
	76,
	43,
	43,
	76,
]

expect DayOne.part_one(test_input) == 186276
expect DayOne.part_two(test_input) == 193050

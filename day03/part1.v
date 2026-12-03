import os

fn main() {
	lines := os.read_lines("input.txt") or { [] };
	mut squares := 0;

	for y, line in lines {
		println(line);
		for x, place in line {
			if place.ascii_str() == '#' {
				println("${x},${y}");
				for x2, place2 in line[(x+1)..] {
					if place2.ascii_str() == '#' {
						dist := x2+x+1;
						if y+x2+1 > 140 {
							println("${y} ${x2}");
							break;
						}
						if lines[y+x2+1][x].ascii_str() == '#' && lines[y+x2+1][dist].ascii_str() == '#' {
							println("(${x},${y}); (${dist},${y}); (${dist},${y+x2+1}); (${x},${y+x2+1})");
							squares++;
						}
					}
				}
			}
		}
	}

	println(squares);
}

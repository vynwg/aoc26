import os

fn main() {
	mut waypoints := ['v', 'b', 'g', 'y', 'o', 'r'];
	mut steps := 0
	lines := os.read_lines("input.txt") or { [] };
	line := lines[0] or { '' }
	
	for ch in line {
		for i in 0..6 {
			steps++;
			waypoints.prepend(waypoints.pop())
			println(waypoints);
			if waypoints.last() == ch.ascii_str() {
				println(steps);
				break;
			}
		}
	}
	println(steps);
}


import os

fn main() {
	mut waypoints := ['r', 'o', 'y', 'g', 'b', 'v'];
	mut points_count := [0, 0, 0, 0, 0, 0];
	mut steps := 0
	mut opt := ''
	lines := os.read_lines("input.txt") or { [] };
	line := lines[0] or { '' }

	for ch in line {
		for i, point in waypoints {
			if point == ch.ascii_str() {
				points_count[i]++;
				break;
			}
		}
	}


	opt += 'r'.repeat(points_count[0]);

	waypoints.prepend(waypoints.pop());
	points_count.prepend(points_count.pop());

	for waypoints[0] != 'r' {
		opt += waypoints[0].repeat(points_count[0]);
		waypoints.prepend(waypoints.pop());
		points_count.prepend(points_count.pop());
	}

	println(opt);
	
	waypoints.reverse_in_place();

	for ch in opt {
		for {
			steps++;
			waypoints.prepend(waypoints.pop());
			println(waypoints);
			if waypoints.last() == ch.ascii_str() {
				println(steps);
				break;
			}
		}
	}
	println(steps);
}

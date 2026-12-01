import os

fn main() {
	mut nums := map[int]int{};
	mut top := [0, 0, 0];
	mut acc := 1;
	lines := os.read_lines("input.txt") or { [] };
	
	for line in lines {
		nums[line.int()]++;
	}

	for num, occ in nums {
		for i, n in top {
			if occ > nums[n] {
				top[i] = num;
				break;
			}
		}
	}

	println(top);
	for n in top {
		print('${nums[n]} ');
		acc *= n;
	}
	println('');
	println(acc);
}

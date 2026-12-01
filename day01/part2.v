import os

fn main() {
	mut nums := map[int]int{};
	mut top := [999, 999, 999];
	mut acc := 1;
	custom_sort_fn := fn [nums] (a &int, b &int) int {
	    if nums[*a] < nums[*b] {
	    	return -1;
	    } else if nums[*b] < nums[*a] {
	    	return 1;
	    }
	    return 0
	}
	lines := os.read_lines("input.txt") or { [] };
	
	for line in lines {
		nums[line.int()]++;
	}

	for num, occ in nums {
		for i, n in top {
			if occ < nums[n] {
				top << num;
				top.sort_with_compare(custom_sort_fn);
				break;
			}
		}
	}

	println(nums);
	println(top);
	for i, n in top {
		print('${nums[n]} ');
		acc *= n;
		if (i == 2) {
			break;
		}
	}
	println('');
	println(acc);
}

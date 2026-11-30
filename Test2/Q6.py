def two_sum(nums, target):
    for i in range(len(nums)):
        for j in range(i + 1, len(nums)):
            if nums[i] + nums[j] == target:
                return [i, j]


print(two_sum([2, 7, 11, 15], 9))   # [0, 1]    because nums[0] + nums[1] = 2 + 7 = 9
print(two_sum([3, 2, 4], 6))    # [1, 2]    because 2 + 4 = 6; index 0 cannot be used twice
print(two_sum([3, 3], 6))   # [0, 1]

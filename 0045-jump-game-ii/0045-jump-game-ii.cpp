class Solution {
private:
    int function(vector<int> &nums, int i, vector<int> &dp) {
        if (i==(nums.size()-1)) return 0;
        if (nums[i]==0) return 1e5;
        if (dp[i] != -1) return dp[i];
        int j=1;
        int steps=1e5;
        while (j<=nums[i] && i+j<nums.size()) {
            steps = min(steps, function(nums ,i+j, dp));
            j++;
        }
        return dp[i]=1+steps;
    }
public:
    int jump(vector<int>& nums) {
        int n = nums.size();
        vector<int> dp(n, -1);
        return function(nums, 0, dp);
    }
};
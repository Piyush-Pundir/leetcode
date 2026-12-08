class Solution {
public:
    vector<int> singleNumber(vector<int>& nums) {
        int XOR = 0;
        for (int i=0; i<nums.size(); i++) {
            XOR = XOR^nums[i];
        }
        unsigned int rightmost = ((unsigned int)XOR & ((unsigned int)XOR - 1)) ^ (unsigned int)XOR;
        int b1=0;
        int b2=0;
        for (int i=0; i<nums.size(); i++) {
            if (nums[i]&rightmost) b1^=nums[i];
            else b2^=nums[i];
        }
        return {b1, b2};
    }
};
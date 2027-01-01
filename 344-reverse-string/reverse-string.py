class Solution(object):
    def reverseString(self, s):
        

        right = len(s) - 1
        left = 0

        while left < right :

            s[left] , s[right] = s[right] , s[left]

            


            right -= 1
            left = left + 1
        
        
        

        

        
        
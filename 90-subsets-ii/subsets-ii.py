
class Solution(object):
    def subsetsWithDup(self, nums):

        nums.sort()

        ip = nums
        op = []

        var = {}

        self.solve(ip, op, var)

        ans = []

        for i in var:
            ans.append(list(i))

        return ans


    def solve(self, ip, op, var):

        if len(ip) == 0:

            key = tuple(op)

            if key not in var:
                var[key] = True

            return

        op1 = op[:]
        op2 = op[:]

        op2.append(ip[0])

        ip1 = ip[1:]

        self.solve(ip1, op1, var)
        self.solve(ip1, op2, var)


        




        
        
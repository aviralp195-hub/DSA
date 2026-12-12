
class Solution(object):
    def letterCasePermutation(self, s):

        ip = s
        op = ""
        v = []

        self.solve(ip, op, v)

        return v

    def solve(self, ip, op, v):

        if len(ip) == 0:
            v.append(op)
            return

        if ip[0].isalpha():

            op1 = op + ip[0].upper()
            op2 = op + ip[0].lower()

            ip = ip[1:]

            self.solve(ip, op1, v)
            self.solve(ip, op2, v)

        else:

            op1 = op + ip[0]

            ip = ip[1:]

            self.solve(ip, op1, v)



        
        
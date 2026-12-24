# Definition for singly-linked list.
# class ListNode(object):
#     def __init__(self, val=0, next=None):
#         self.val = val
#         self.next = next
class Solution(object):
    def addTwoNumbers(self, l1, l2):

        dummy = ListNode(0)
        ptr = dummy

        carry = 0 

        while l1 or l2 or carry :

            sum = 0 + carry 

            if l1:

                sum = sum + l1.val

                l1 = l1.next

            if l2:

                sum = sum + l2.val

                l2 = l2.next

            carry = sum // 10
            sum = sum % 10 

            ptr.next = ListNode(sum)

            ptr = ptr.next

        return dummy.next





      
        
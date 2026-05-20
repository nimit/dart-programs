s = [1, 2, 3]
n = len(s)
# print('{ ', end='')
# for i in range(1, n+1):
#     for j in range(0, n, i):
#         k = j
#         print('{', end='')
#         while k < j+i and k < n:
#             print(s[k], end='')
#             k += 1
#         print('} ', end='')
# print('}')
for i in range(1, n+1):
    for j in range(0, n):
        print(f'{{ ', end=' ')
        t = 1
        for k in range(n-j-1):
            print(s[j+t], end=' ')
            t += 1
        print('}')

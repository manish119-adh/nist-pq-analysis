import json
import math
import random

# Constants
N = 256
Q = 8380417  # Modulus from the contract
ROOT = 1753



# Generate a random array of 256 elements
def generate_random_array():
    return [random.randint(0, Q - 1) for _ in range(N)]

# Generate two random arrays for testing


ntt_cost = 2016736
itt_cost = 2063297 
pointwise_mul_cost = 245758 

multiplication_cost = 2 * ntt_cost + pointwise_mul_cost + itt_cost

# compute root^i from 1 to 512
root_powers = [0]*512
root_powers[0] = 1
for i in range(1, len(root_powers)):
    root_powers[i] = (root_powers[i-1] * ROOT)%Q
assert (root_powers[-1] * ROOT)%Q == 1

print("r**256=",root_powers[256])
print("r^inv=", root_powers[-1])

n_inv = pow(N, Q-2, Q)
print("n_inv=", n_inv)

print(root_powers)
# prepare precomputed dilithium parameters

# for (i,pow) in enumerate(root_powers):
#     print(f"mstore(add(tbl, {hex(i * 32)}),   {pow})")

twist_gas = 57167
ntt_gas = 1356182
point_mul_gas = 57133
intt_gas = 1404717
untwist_gas = 104527
poly_add_gas = 57133

def estimate_delithium(k, l):
    polymul_gas = twist_gas + ntt_gas + point_mul_gas + intt_gas + untwist_gas
    return k * ( l + 1) * polymul_gas + (k * l * poly_add_gas) 

def estimate_polynomial_by_degree(n):
    twist_cost = (twist_gas * n/256)
    untwist_cost = (untwist_gas * n/256)
    point_mul_cost = (point_mul_gas * n/256)
    addition_cost = (poly_add_gas * n/256)
    ntt_cost = (ntt_gas * n * math.log(n, 2)/2048)
    intt_cost = ntt_cost + (intt_gas - ntt_gas) * n/256
    return {"mul":twist_cost + untwist_cost + point_mul_cost + ntt_cost + intt_cost,
            "add": addition_cost,
            "point_mul": point_mul_cost}


delithiums = [(2, 4, 4),(3, 6, 5), (5, 8, 7)]

for (name, k, l) in delithiums:
    estimate = estimate_delithium(k, l)
    print(f"Delithium-{name} & {estimate}")

for (falcon, bound, q) in [(512, 5833.93, 12289), (1024, 8382.44, 12289)]:
    estimate = estimate_polynomial_by_degree(falcon)
    sig_size = (int(math.ceil(bound))).bit_length() * falcon/8
    pubkey_size = q.bit_length() * falcon/8

    print(f"Falcon-{falcon}  gas:{estimate['mul'] + estimate['add'] + 2 * estimate['point_mul']}, sig size: {sig_size} pub_size {pubkey_size}")

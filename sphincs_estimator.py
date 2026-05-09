hash_overhead = 30
hash_per_word = 6

wd_size = 256 # Ethereum word size

def get_one_hash_estimate(m_bits):
    # cost of computing a single hash of message of size
    # m_bits 
    assert not m_bits % 8 # only accept bytes

    n_words = (m_bits + wd_size - 1) // wd_size
    return hash_overhead + n_words * hash_per_word

def fors_root_estimate(k, a, n_bits):
   
    leaf_cost = get_one_hash_estimate(n_bits)

    
    auth_cost = a * get_one_hash_estimate(2 * n_bits)

    per_tree = leaf_cost + auth_cost

    
    roots_cost = (k - 1) * get_one_hash_estimate(2 * n_bits)

    total_gas = k * per_tree + roots_cost
    total_size = k * (n_bits + a * n_bits)

    return total_gas, total_size

def wots_estimate(w, l, n_bits):
    hash_cost = get_one_hash_estimate(n_bits)

    # average chain length
    avg_chain_len = (w - 1) / 2
    max_chain_len = w - 1

    avg_chain_cost = avg_chain_len * hash_cost
    max_chain_cost = max_chain_len * hash_cost

   
    avg_total = l * avg_chain_cost
    max_total = l * max_chain_cost

    
    ltree_cost = (l - 1) * get_one_hash_estimate(2 * n_bits)

    avg_total += ltree_cost
    max_total += ltree_cost

    size = l * n_bits

    return (avg_total, max_total, size)


def hypertree_layer_estimate(w, l, tree_depth, n_bits):
    avg_wots, max_wots, wots_size = wots_estimate(w, l, n_bits)

    # Merkle auth path
    auth_cost = tree_depth * get_one_hash_estimate(2 * n_bits)

    avg_total = avg_wots + auth_cost
    max_total = max_wots + auth_cost

    size = wots_size + tree_depth * n_bits

    return avg_total, max_total, size

def sphincsplus_gas_estimate(
    m_bits,      # message size
    n_bits,      # hash output size
    h, d,        # hypertree params
    k, a,        # FORS params
    w, l         # WOTS params
):
    assert h % d == 0

    tree_depth = h // d

    
    # H_msg(R || PK || M)
    digest_cost = get_one_hash_estimate(m_bits + 2 * n_bits)


    fors_gas, fors_size = fors_root_estimate(k, a, n_bits)

    
    avg_layer, max_layer, layer_size = hypertree_layer_estimate(
        w, l, tree_depth, n_bits
    )

    avg_ht = d * avg_layer
    max_ht = d * max_layer

    total_avg_gas = digest_cost + fors_gas + avg_ht
    total_max_gas = digest_cost + fors_gas + max_ht

    total_size = fors_size + d * layer_size + n_bits  # + R

    return {
        "avg_gas": total_avg_gas,
        "max_gas": total_max_gas,
        "size_bits": total_size
    }

standards = [("128s", 128, 63, 7, 14, 12,	67, 16),
("128f", 128,	66,	22,	33, 6,	67, 16),
("192s", 192,	63,	7,	17, 14,	51, 16),
("192f", 192,	66,	22,	33, 8,	51, 16),
("256s", 256,	64,	8,	22, 14,	67, 16),
("256f", 256,	68,	17,	35, 9,	67, 16)]


if __name__ == "__main__":
    m_bits = 24<<10 # 24 KB of data
    print("Standard & $n$  & $h$ & $d$ & $k$ & $a$ & $l_1$ & $w$  & Avg Base Gas & Max Base Gas & Sig size (KB) \\\\ \\hline")
    for (stdname, n_bits, h, d, k, a, l, w) in standards:
        estimates = sphincsplus_gas_estimate(m_bits, n_bits, h, d, k, a, w, l)
        print(f"{stdname} & {n_bits} & {h} & {d} & {k} & {a} & {l} & {w} & {estimates['avg_gas']} & {estimates['max_gas']} & {estimates['size_bits']/8192} \\\\")
        
        



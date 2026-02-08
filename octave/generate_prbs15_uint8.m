function uint8_vector = generate_prbs15_uint8(num_bytes)
    total_bits = num_bytes * 8;
    state = ones(1, 15);
    bits = zeros(1, total_bits);

    for i = 1:total_bits
        bits(i) = state(15);
        feedback = xor(state(14), state(15));
        state = [feedback, state(1:14)];
    end
    
    bit_matrix = reshape(bits, 8, num_bytes);
    powers_of_2 = 2.^(7:-1:0);
    uint8_vector = uint8(powers_of_2 * bit_matrix);
end


sample_period=1e-9;
rise_time=100e-12;
bits=10;
t_bits=5;
tlo_bits=3;

varname_p = 'Vtest_p%d in_p%d swgnd';
varname_n = 'Vtest_n%d in_n%d swgnd';
varname_thermp = 'Vtest_th_p%d in_th_p%d swgnd';
varname_thermn = 'Vtest_th_n%d in_th_n%d swgnd';
varname_thermlop = 'Vtest_thlo_%d in_thlo_p%d swgnd';
varname_thermlon = 'Vtest_thlo_n%d in_thlo_n%d swgnd';

% Saw ramp up
d=[0:1:2^bits-1]*(1);
d=[d(1) d(1) d(1) d(1) d];
d=[d(1) d(1) d(1) d(1) d];
bitmat_binary  = intvec_to_bit_matrix(d, bits);
bitmat_therm   = make_thermometer_mat(get_bits_int(d, bits-t_bits, t_bits), t_bits);
bitmat_thermlo = make_thermometer_mat(get_bits_int(d, bits-t_bits-tlo_bits, tlo_bits), tlo_bits);
fname = 'v_source_saw.spice';
print_pwl_v(fname, 'w', varname_p,        bitmat_binary,    sample_period, rise_time);
print_pwl_v(fname, 'a', varname_n,        1-bitmat_binary,  sample_period, rise_time);
print_pwl_v(fname, 'a', varname_thermp,   bitmat_therm,     sample_period, rise_time);
print_pwl_v(fname, 'a', varname_thermn,   1-bitmat_therm,   sample_period, rise_time);
print_pwl_v(fname, 'a', varname_thermlop, bitmat_thermlo,   sample_period, rise_time);
print_pwl_v(fname, 'a', varname_thermlon, 1-bitmat_thermlo, sample_period, rise_time);
bitmat_binary(:,1:16)
bitmat_therm(:,1:16)

% Sin
sin_len=600;
d=sin(1/2.430*[0:sin_len-1]*2*pi)*(2^(bits-1)-1);
d+=2^(bits-1);
d=round(d);
bitmat_binary  = intvec_to_bit_matrix(d, bits);
bitmat_therm   = make_thermometer_mat(get_bits_int(d, bits-t_bits, t_bits), t_bits);
bitmat_thermlo = make_thermometer_mat(get_bits_int(d, bits-t_bits-tlo_bits, tlo_bits), tlo_bits);
%bitmat_therm   = dem_rotate_prbs(bitmat_therm);
%bitmat_thermlo = dem_rotate_prbs(bitmat_thermlo);
%bitmat_therm   = dem_randperm(bitmat_therm);
%bitmat_thermlo = dem_randperm(bitmat_thermlo);
fname = 'v_source.spice'
print_pwl_v(fname, 'w', varname_p,        bitmat_binary,    sample_period, rise_time);
print_pwl_v(fname, 'a', varname_n,        1-bitmat_binary,  sample_period, rise_time);
print_pwl_v(fname, 'a', varname_thermp,   bitmat_therm,     sample_period, rise_time);
print_pwl_v(fname, 'a', varname_thermn,   1-bitmat_therm,   sample_period, rise_time);
print_pwl_v(fname, 'a', varname_thermlop, bitmat_thermlo,   sample_period, rise_time);
print_pwl_v(fname, 'a', varname_thermlon, 1-bitmat_thermlo, sample_period, rise_time);
bitmat_binary(:,1:16)
bitmat_therm(:,1:16)


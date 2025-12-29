function o = make_thermometer_mat(a, nbits)
	o = zeros(2^nbits-1, length(a));
	for i = 1:length(a)
		bits = zeros(1, 2^nbits-1);
		bits(1:a(i)) = 1;
		o(:,i) = bits';
	end
end
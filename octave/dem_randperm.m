%Dynamic element matching by random permutation
function o = dem_randperm(bitmat)
	o = bitmat;
	nrows = rows(bitmat);
	for i = 1:columns(bitmat)
		bits = bitmat(:,i)';
		bits = bits(randperm(length(bits)));
		o(:,i) = bits';
	end
end
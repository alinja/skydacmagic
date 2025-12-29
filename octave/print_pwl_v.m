function print_pwl_v(fname, mode, nameconn, bits, period, tr)
	fid=fopen(fname, mode);
	fprintf(fid, ' * Generated using print_pwl_v.m\n');
	v=1.8;
	for j = 1:rows(bits)
		bitr = bits(j,:);
		fprintf(fid, [nameconn ' PWL('], j-1, j-1);
		t=0;
		bit_prev=0;
		for i = 1:columns(bitr)
			fprintf(fid, '%.12f %.12f ', t, bit_prev*v);
			fprintf(fid, '%.12f %.12f ', t+tr, bitr(i)*v);
			 %fprintf(fid, '%.12f %.12f ', t+period/2, bitr(i)*v); %RZ
			 %fprintf(fid, '%.12f %.12f ', t+period/2+tr, 0); %RZ
			%fprintf(fid, '%.12f %.12f ', t+period/2, bitr(i)*v); %Mix
			%fprintf(fid, '%.12f %.12f ', t+period/2+tr, (1-bitr(i))*v); %Mix
			t=t+period;
			bit_prev=bitr(i);
		end
		fprintf(fid, '%.12f %.12f ', t, bit_prev*v);
		fprintf(fid, ') r=0\n');
	end
	fclose(fid);
end
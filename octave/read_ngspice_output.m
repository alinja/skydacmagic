function [time, voltage] = read_ngspice_output(filename, sample_rate)
    data = dlmread(filename, '', 6, 0);  % Read data starting from the 7th row
    time = data(:, 1);
    voltage = data(:, 2);
    
    % Interpolate the data to create samples at the specified sample rate
    time_interpolated = min(time):1/sample_rate:max(time);
    voltage_interpolated = interp1(time, voltage, time_interpolated);
    
    % Return the interpolated time and voltage samples
    time = time_interpolated';
    voltage = voltage_interpolated';
end
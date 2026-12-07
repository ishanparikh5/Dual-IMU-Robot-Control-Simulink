function a = readIMU()
% Returns the latest 6 Euler angles from the Arduino:
% [upper heading, pitch, roll, fore heading, pitch, roll] in degrees
persistent s last
if isempty(s)
    s = serialport("/dev/cu.usbserial-10", 115200);
    s.Timeout = 0.1;
    configureTerminator(s, "LF");
    flush(s);
    last = zeros(1, 6);
end
while s.NumBytesAvailable > 0
    line = readline(s);
    if isempty(line), break; end
    v = str2double(split(strtrim(line), ","));
    if numel(v) == 6 && all(isfinite(v))
        last = v(:)';
    end
end
a = last;
end
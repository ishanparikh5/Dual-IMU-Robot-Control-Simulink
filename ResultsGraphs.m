% read table
data_raw = readtable(fullfile('data', 'FINAL_DATA.csv'));

% remove initialization time
data = data_raw(data_raw.time_s >= 4.32, :);

% extract relevant data
time = data.time_s; % s, sampling rate: 0.02 s
upper_pitch = data.upper_pitch; % deg
fore_pitch = data.fore_pitch; % deg

% calculate joint angles
shoulder = upper_pitch;
elbow = fore_pitch - upper_pitch;

% calculate relative joint angular displacement (compared to initial)
shoulder_r = shoulder - shoulder(1);
elbow_r = elbow - elbow(1);

% Plot 1: Raw IMU Pitch vs time

hold on;
plot(t, upper_pitch);
plot(t, fore_pitch);
hold off;
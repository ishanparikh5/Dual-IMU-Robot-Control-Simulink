% read table
data_raw = readtable(fullfile('data', 'FINAL_DATA.csv'));

% remove initialization time
data = data_raw(data_raw.time_s >= 4.34, :);

% extract relevant data
t = data.time_s - 4.34; % s, sampling interval: 0.02 s (50 Hz)
upper_pitch = data.upper_pitch; % deg
fore_pitch = data.fore_pitch; % deg

% Plot 1: Raw IMU Pitch vs time

figure(1)
hold on;
plot(t, upper_pitch, 'b-', 'LineWidth', 1);
plot(t, fore_pitch, 'r-', 'LineWidth', 1);
xlabel('Time (s)');
ylabel('Euler Pitch Angle (deg)');
ylim([-150 200]);
legend('Upper Arm', 'Forearm', 'Location', 'northeast');
grid on;
box on;
xlim([0 max(t)]);
hold off;

% Plot 2: Elbow Joint Angle vs time
elbow = fore_pitch - upper_pitch;
figure(2);
plot(t, elbow, 'k-', 'LineWidth', 1);
xlabel('Time (s)');
ylabel('Calculated Elbow Joint Angle (deg)');
grid on;
box on;
xlim([0 max(t)]);

% Plot 3: Relative Joint Angular Displacement vs. Time
shoulder = upper_pitch;
elbow = fore_pitch - upper_pitch;
shoulder_r = shoulder - shoulder(1);
elbow_r = elbow - elbow(1);
figure(3);
hold on;
plot(t, shoulder_r, 'b-', 'LineWidth', 1);
plot(t, elbow_r, 'r-', 'LineWidth', 1);
xlabel('Time (s)');
ylabel('Relative Joint Angular Displacement (deg)');
legend('Shoulder Joint', 'Elbow Joint', 'Location', 'northeast');
grid on;
box on;
xlim([0 max(t)]);
hold off;
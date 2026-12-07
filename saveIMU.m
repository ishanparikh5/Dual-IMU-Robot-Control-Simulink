% Saves the last run's Euler angles to a timestamped .mat file and .csv file
stamp = string(datetime("now", "Format", "yyyy-MM-dd_HH-mm-ss"));

t = out.upperEuler.Time;
U = squeeze(out.upperEuler.Data);
F = squeeze(out.foreEuler.Data);
if size(U, 1) == 3 && size(U, 2) ~= 3, U = U'; end   % make rows = time steps
if size(F, 1) == 3 && size(F, 2) ~= 3, F = F'; end

T = table(t, U(:,1), U(:,2), U(:,3), F(:,1), F(:,2), F(:,3), ...
    'VariableNames', ["time_s", "upper_heading", "upper_pitch", "upper_roll", ...
    "fore_heading", "fore_pitch", "fore_roll"]);

if ~isfolder("data"), mkdir("data"); end
save("data/imu_" + stamp + ".mat", "T");
writetable(T, "data/imu_" + stamp + ".csv");
disp("Saved " + height(T) + " samples to data/imu_" + stamp + ".csv")
function run_all()
%RUN_ALL Full driver for the HDG Einstein-scalar study.
%
% Default mode is 'paper'. Change to 'quick' for a much faster run.
clc; clear; close all;
rootDir = fileparts(mfilename('fullpath'));
addpath(rootDir);

mode = 'paper';   % change to 'quick' for a lighter validation run

fprintf('============================================================\n');
fprintf(' HDG Einstein-scalar study\n');
fprintf(' Mode: %s\n', mode);
fprintf(' Results will be written to: %s\n', fullfile(rootDir, 'results'));
fprintf('============================================================\n\n');

hdg.default_plot_style();

example1_convergence(struct('mode', mode));
example1_profiles(struct('mode', mode));
example2_profiles(struct('mode', mode));
% Optional extra literature-inspired test:
% example3_profiles(struct('mode', mode));

fprintf('\nAll requested studies finished.\n');
end

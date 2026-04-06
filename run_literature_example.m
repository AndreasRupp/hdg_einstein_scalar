function run_literature_example()
%RUN_LITERATURE_EXAMPLE Run the additional literature-inspired Example 3.

rootDir = fileparts(mfilename('fullpath'));
addpath(rootDir);

fprintf('Running literature-inspired example...\n');
hdg.default_plot_style();
example3_profiles(struct('mode', 'paper'));
fprintf('Literature-inspired example finished.\n');
end

function fig = make_profile_row_figure(profile, b, saveFile, varargin)
%MAKE_PROFILE_ROW_FIGURE Make a 1-by-3 profile row for a single output time.
%
% This helper is useful when the manuscript uses one subcaption per time level.

parser = inputParser;
addParameter(parser, 'yLims', struct());
addParameter(parser, 'xTicks', []);
addParameter(parser, 'showLegend', true);
addParameter(parser, 'legendLocation', 'northeast');
addParameter(parser, 'curveLabels', struct( ...
    'tu', '$\tilde u_h$', ...
    'tg', '$\tilde g_h$', ...
    'g', '$g_h$'));
addParameter(parser, 'comparisonProfile', []);
addParameter(parser, 'comparisonLabels', struct( ...
    'tu', '$\tilde u_{\mathrm{ref}}$', ...
    'tg', '$\tilde g_{\mathrm{ref}}$', ...
    'g', '$g_{\mathrm{ref}}$'));
parse(parser, varargin{:});
opts = parser.Results;

hdg.default_plot_style();

hasCmp = ~isempty(opts.comparisonProfile);
allTu = profile.tu(:);
allTg = profile.tg(:);
allG  = profile.g(:);
if hasCmp
    allTu = [allTu; opts.comparisonProfile.tu(:)];
    allTg = [allTg; opts.comparisonProfile.tg(:)];
    allG  = [allG; opts.comparisonProfile.g(:)];
end

defaultLims = struct();
defaultLims.tu = local_limits(allTu, 0.06);
defaultLims.tg = local_limits(allTg, 0.05);
defaultLims.g  = local_limits(allG, 0.03);

fig = figure('Color', 'w', 'Units', 'inches', 'Position', [0.35, 0.35, 7.6, 2.7]);
tlo = tiledlayout(1, 3, 'TileSpacing', 'compact', 'Padding', 'compact');

nexttile(tlo);
local_plot_panel(profile.r, profile.tu, b, ...
    local_pick_limits(opts.yLims, 'tu', defaultLims.tu), ...
    opts.xTicks, '$r$', '$\tilde u_h$', opts, 'tu');

nexttile(tlo);
local_plot_panel(profile.r, profile.tg, b, ...
    local_pick_limits(opts.yLims, 'tg', defaultLims.tg), ...
    opts.xTicks, '$r$', '$\tilde g_h$', opts, 'tg');

nexttile(tlo);
local_plot_panel(profile.r, profile.g, b, ...
    local_pick_limits(opts.yLims, 'g', defaultLims.g), ...
    opts.xTicks, '$r$', '$g_h$', opts, 'g');

hdg.export_pdf(tlo, saveFile);

    function local_plot_panel(x, y, bLoc, yLimLoc, xTicksLoc, xLabel, yLabel, optsLoc, fieldName)
        ax = gca;
        hold(ax, 'on');
        plot(ax, x, y, '-', 'LineWidth', 1.8, ...
            'DisplayName', local_get_label(optsLoc.curveLabels, fieldName, yLabel));

        if hasCmp
            plot(ax, opts.comparisonProfile.r, opts.comparisonProfile.(fieldName), '--', ...
                'LineWidth', 1.2, ...
                'DisplayName', local_get_label(optsLoc.comparisonLabels, fieldName, '$\mathrm{ref}$'));
        end

        xlim(ax, [0, bLoc]);
        ylim(ax, yLimLoc);
        if ~isempty(xTicksLoc)
            xticks(ax, xTicksLoc);
        end
        xlabel(ax, xLabel);
        ylabel(ax, yLabel);
        ax.Layer = 'top';
        ax.Box = 'on';
        ax.XGrid = 'off';
        ax.YGrid = 'off';
        ax.XMinorGrid = 'off';
        ax.YMinorGrid = 'off';

        if optsLoc.showLegend
            lgd = legend(ax, 'show', 'Location', optsLoc.legendLocation);
            lgd.FontSize = 10.5;
            lgd.ItemTokenSize = [16, 10];
            lgd.Box = 'on';
        end
    end
end

function lim = local_limits(v, padFrac)
vmin = min(v);
vmax = max(v);
if abs(vmax - vmin) < 1.0e-14
    pad = max(1.0e-3, 0.05 * max(1.0, abs(vmax)));
else
    pad = padFrac * (vmax - vmin);
end
lim = [vmin - pad, vmax + pad];
end

function lim = local_pick_limits(yLims, fieldName, defaultLim)
lim = defaultLim;
if ~isstruct(yLims) || ~isfield(yLims, fieldName)
    return;
end
userLim = yLims.(fieldName);
if isempty(userLim)
    return;
end
if isnumeric(userLim) && isequal(size(userLim), [1, 2])
    lim = userLim;
else
    error('Row figure expects a single 1-by-2 y-limit for each field.');
end
end

function lbl = local_get_label(S, fieldName, defaultLabel)
lbl = defaultLabel;
if isstruct(S) && isfield(S, fieldName) && ~isempty(S.(fieldName))
    lbl = S.(fieldName);
end
end

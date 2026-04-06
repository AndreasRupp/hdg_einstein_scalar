function fig = make_profile_figure(profiles, b, mainTitle, saveFile, varargin)


parser = inputParser;
addParameter(parser, 'yLims', struct());
addParameter(parser, 'xTicks', []);
addParameter(parser, 'showLegend', true);
addParameter(parser, 'legendLocation', 'best');
addParameter(parser, 'legendFontSize', 13.2);
addParameter(parser, 'curveLabels', struct( ...
    'tu', '$\tilde u_h$', ...
    'tg', '$\tilde g_h$', ...
    'g', '$g_h$'));
addParameter(parser, 'comparisonProfiles', []);
addParameter(parser, 'comparisonLabels', struct( ...
    'tu', '$\tilde u_{\mathrm{ref}}$', ...
    'tg', '$\tilde g_{\mathrm{ref}}$', ...
    'g', '$g_{\mathrm{ref}}$'));
addParameter(parser, 'showMainTitle', false);
addParameter(parser, 'showRowCaptions', true);
addParameter(parser, 'rowCaptions', {});
addParameter(parser, 'captionFontSize', 12.2);
parse(parser, varargin{:});
opts = parser.Results;

hdg.default_plot_style();

nT = numel(profiles);
if nT ~= 3
    error('This figure helper expects exactly three output times.');
end

cmp = opts.comparisonProfiles;
hasCmp = ~isempty(cmp);
if hasCmp && numel(cmp) ~= nT
    error('comparisonProfiles must either be empty or have the same length as profiles.');
end

allTu = vertcat(profiles.tu);
allTg = vertcat(profiles.tg);
allG  = vertcat(profiles.g);
if hasCmp
    allTu = [allTu; vertcat(cmp.tu)];
    allTg = [allTg; vertcat(cmp.tg)];
    allG  = [allG;  vertcat(cmp.g)];
end

defaultLims = struct();
defaultLims.tu = local_limits(allTu, 0.06);
defaultLims.tg = local_limits(allTg, 0.05);
defaultLims.g  = local_limits(allG, 0.05);

fig = figure('Color', 'w', 'Units', 'inches', 'Position', [0.35, 0.35, 8.35, 9]);
tl = tiledlayout(fig, 12, 3, 'TileSpacing', 'compact', 'Padding', 'tight');
axMat = gobjects(3, 3);

for i = 1:nT
    if hasCmp
        cmpProf = cmp(i);
    else
        cmpProf = [];
    end

    axMat(i, 1) = nexttile(tl, [3 1]);
    local_plot_panel(profiles(i).r, profiles(i).tu, b, ...
        local_pick_limits(opts.yLims, 'tu', i, defaultLims.tu), ...
        opts.xTicks, '$r$', '$\tilde u_h$', opts, cmpProf, 'tu');

    axMat(i, 2) = nexttile(tl, [3 1]);
    local_plot_panel(profiles(i).r, profiles(i).tg, b, ...
        local_pick_limits(opts.yLims, 'tg', i, defaultLims.tg), ...
        opts.xTicks, '$r$', '$\tilde g_h$', opts, cmpProf, 'tg');

    axMat(i, 3) = nexttile(tl, [3 1]);
    local_plot_panel(profiles(i).r, profiles(i).g, b, ...
        local_pick_limits(opts.yLims, 'g', i, defaultLims.g), ...
        opts.xTicks, '$r$', '$g_h$', opts, cmpProf, 'g');

    if opts.showRowCaptions
        rowCaps = opts.rowCaptions;
        if isempty(rowCaps)
            rowCaps = cell(1, nT);
            for it = 1:nT
                rowCaps{it} = sprintf('(%c) $t=%s$; from left to right: $\\tilde u_h$, $\\tilde g_h$, $g_h$.', ...
                    char('a' + it - 1), local_time_string(profiles(it).time));
            end
        end

        capAx = nexttile(tl, [1 3]);
        axis(capAx, 'off');
        xlim(capAx, [0, 1]);
        ylim(capAx, [0, 1]);
        text(capAx, 0.5, 0.52, rowCaps{i}, ...
            'Interpreter', 'latex', ...
            'HorizontalAlignment', 'center', ...
            'VerticalAlignment', 'middle', ...
            'FontSize', opts.captionFontSize);
    end
end

if opts.showMainTitle && ~isempty(mainTitle)
    sgtitle(mainTitle, 'Interpreter', 'latex');
end

drawnow;
hdg.export_pdf(tl, saveFile);
end

function local_plot_panel(x, y, b, yLim, xTicks, xLabel, yLabel, opts, cmpProf, fieldName)
ax = gca;
hold(ax, 'on');

plot(ax, x, y, '-', 'LineWidth', 1.8, ...
    'DisplayName', local_get_label(opts.curveLabels, fieldName, yLabel));

if ~isempty(cmpProf)
    plot(ax, cmpProf.r, cmpProf.(fieldName), '--', 'LineWidth', 1.2, ...
        'DisplayName', local_get_label(opts.comparisonLabels, fieldName, '$\mathrm{ref}$'));
end

xlim(ax, [0, b]);
ylim(ax, yLim);
if ~isempty(xTicks)
    xticks(ax, xTicks);
end
xlabel(ax, xLabel);
ylabel(ax, yLabel);
ax.Layer = 'top';
ax.Box = 'on';
ax.XGrid = 'off';
ax.YGrid = 'off';
ax.XMinorGrid = 'off';
ax.YMinorGrid = 'off';

if opts.showLegend
    lgd = legend(ax, 'show', 'Location', opts.legendLocation);
    lgd.FontSize = opts.legendFontSize;
    lgd.ItemTokenSize = [22, 13];
    lgd.Box = 'on';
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

function lim = local_pick_limits(yLims, fieldName, rowIdx, defaultLim)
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
elseif isnumeric(userLim) && size(userLim, 2) == 2 && rowIdx <= size(userLim, 1)
    lim = userLim(rowIdx, :);
else
    error('Invalid y-limit specification for field "%s".', fieldName);
end
end

function lbl = local_get_label(S, fieldName, defaultLabel)
lbl = defaultLabel;
if isstruct(S) && isfield(S, fieldName) && ~isempty(S.(fieldName))
    lbl = S.(fieldName);
end
end

function s = local_time_string(t)
s = sprintf('%.10f', t);
s = regexprep(s, '0+$', '');
s = regexprep(s, '\.$', '');
if isempty(s)
    s = '0';
end
end

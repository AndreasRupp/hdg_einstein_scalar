function export_pdf(h, fileName)
outDir = fileparts(fileName);
if ~isempty(outDir) && ~exist(outDir, 'dir')
    mkdir(outDir);
end

fig = ancestor(h, 'figure');
if isempty(fig) && ishghandle(h, 'figure')
    fig = h;
end
if isempty(fig)
    error('export_pdf:InvalidHandle', 'Could not determine parent figure for export.');
end

set(fig, 'Color', 'w');
set(fig, 'InvertHardcopy', 'off');
drawnow;

useExportGraphics = (exist('exportgraphics', 'file') == 2);

if useExportGraphics
    target = local_pick_export_target(h, fig);
    exportgraphics(target, fileName, ...
        'ContentType', 'vector', ...
        'BackgroundColor', 'white');
else
    local_print_tight_pdf(fig, fileName);
end
end

function target = local_pick_export_target(h, fig)
% Prefer exporting the passed layout/axes object directly, since that gives a
% tight content box instead of the full figure canvas.

target = h;

if ishghandle(h, 'figure')
    tl = findall(fig, 'Type', 'tiledlayout');
    if numel(tl) == 1
        target = tl(1);
        return;
    end

    ax = findall(fig, 'Type', 'axes', '-not', 'Tag', 'legend');
    if numel(ax) == 1
        target = ax(1);
        return;
    end

    target = fig;
end
end

function local_print_tight_pdf(fig, fileName)
% Fallback for older MATLAB versions without exportgraphics.
% Match the PDF page size exactly to the figure size to avoid A4 output.

oldFigUnits = get(fig, 'Units');
oldPaperUnits = get(fig, 'PaperUnits');
oldPaperPosMode = get(fig, 'PaperPositionMode');
oldPaperPos = get(fig, 'PaperPosition');
oldPaperSize = get(fig, 'PaperSize');

cleanup = onCleanup(@() local_restore(fig, oldFigUnits, oldPaperUnits, ...
    oldPaperPosMode, oldPaperPos, oldPaperSize));

set(fig, 'Units', 'inches');
pos = get(fig, 'Position');
width = max(pos(3), 1.0);
height = max(pos(4), 1.0);

set(fig, 'PaperUnits', 'inches');
set(fig, 'PaperPositionMode', 'manual');
set(fig, 'PaperSize', [width, height]);
set(fig, 'PaperPosition', [0, 0, width, height]);

drawnow;
print(fig, fileName, '-dpdf', '-painters');
end

function local_restore(fig, oldFigUnits, oldPaperUnits, oldPaperPosMode, oldPaperPos, oldPaperSize)
if ishghandle(fig)
    set(fig, 'Units', oldFigUnits);
    set(fig, 'PaperUnits', oldPaperUnits);
    set(fig, 'PaperPositionMode', oldPaperPosMode);
    set(fig, 'PaperPosition', oldPaperPos);
    set(fig, 'PaperSize', oldPaperSize);
end
end

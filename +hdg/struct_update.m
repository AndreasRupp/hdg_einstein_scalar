function out = struct_update(defaults, overrides)
%STRUCT_UPDATE Recursive shallow merge of two structs.

out = defaults;

if nargin < 2 || isempty(overrides)
    return;
end

fields = fieldnames(overrides);
for i = 1:numel(fields)
    f = fields{i};
    if isstruct(overrides.(f)) && isfield(out, f) && isstruct(out.(f))
        out.(f) = hdg.struct_update(out.(f), overrides.(f));
    else
        out.(f) = overrides.(f);
    end
end
end

function xTargets = generate_nested_target_nodes(refineRatio, xFine)
%GENERATE_NESTED_TARGET_NODES
% Target nodes inside one coarse element that coincide with all fine-cell nodes.

xFine = xFine(:);
nq = numel(xFine);

xTargets = zeros(refineRatio * nq, 1);
idx = 1;

for s = 0:(refineRatio - 1)
    block = -1.0 + (2.0 * s + 1.0 + xFine) / refineRatio;
    xTargets(idx:(idx + nq - 1)) = block;
    idx = idx + nq;
end
end

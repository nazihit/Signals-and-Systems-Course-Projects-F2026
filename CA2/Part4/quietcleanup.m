function quietcleanup(oldvisible,oldfigures)
% used by findplate and readplate2 when they work silently (verbose=0):
% it closes the figures which the function has opened, and shows the figures again
newfigures=setdiff(findall(0,'Type','figure'),oldfigures);
if ~isempty(newfigures)
    close(newfigures)
end
set(0,'DefaultFigureVisible',oldvisible)
end

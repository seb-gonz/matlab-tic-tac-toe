% Draws an empty 3x3 tic-tac-toe board.
function boardplot_GS()

hold on
% Vertical lines
plot([1 1], [0 3], 'k', 'LineWidth', 3)
plot([2 2], [0 3], 'k', 'LineWidth', 3)
% Horizontal lines
plot([0 3], [1 1], 'k', 'LineWidth', 3)
plot([0 3], [2 2], 'k', 'LineWidth', 3)

% Set up the axes so the board looks clean and square
axis([0 3 0 3])
axis square
axis off

hold off
end
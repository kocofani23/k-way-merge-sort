% Data
k_values = 2:10;

times_n_100 = [0.00001595, 0.00001265, 0.00001000, 0.00000680, 0.00000950, ...
               0.00000825, 0.00001035, 0.00001190, 0.00000510];
           
times_n_1000 = [0.0002816, 0.0001902, 0.0001119, 0.0001651, 0.0000958, ...
                0.0001255, 0.0001777, 0.0001539, 0.0000711];
            
times_n_10000 = [0.002563, 0.001868, 0.001251, 0.000996, 0.001531, ...
                 0.000813, 0.001097, 0.001471, 0.000705];
             
times_n_100000 = [0.02311, 0.01777, 0.001103, 0.00943, 0.01448, ...
                  0.00721, 0.01201, 0.01503, 0.00599];
              
times_n_1000000 = [0.02433, 0.01940, 0.01119, 0.01001, 0.01405, ...
                   0.00780, 0.00999, 0.01315, 0.00605];
                
times_n_10000000 = [0.2201, 0.1843, 0.1193, 0.0850, 0.1349, ...
                    0.0754, 0.1004, 0.1490, 0.0800];
                
% Combine data into a cell array for easier iteration
n_values = [100, 1000, 10000, 100000, 1000000, 10000000];
all_times = {times_n_100, times_n_1000, times_n_10000, times_n_100000, ...
             times_n_1000000, times_n_10000000};

% Create a figure to hold the tables
figure('Name', 'Tables');

% Positions for each table in a 3x2 grid
table_positions = [
    0.05, 0.55, 0.4, 0.4;
    0.55, 0.55, 0.4, 0.4;
    0.05, 0.1, 0.4, 0.4;
    0.55, 0.1, 0.4, 0.4;
    0.05, 0.3, 0.4, 0.4;
    0.55, 0.3, 0.4, 0.4;
];

% Display each table at specified position
for i = 1:length(n_values)
    uitable('Data', [k_values', all_times{i}'], ...
            'ColumnName', {'k', 'Time (s)'}, ...
            'RowName', [], ...
            'Units', 'Normalized', ...
            'Position', table_positions(i, :));
    % Add a title for each table above it
    annotation('textbox', [table_positions(i, 1), table_positions(i, 2) + 0.3, 0.4, 0.05], ...
               'String', ['n = ' num2str(n_values(i))], ...
               'HorizontalAlignment', 'center', ...
               'FontWeight', 'bold', ...
               'EdgeColor', 'none');
end

% Create plots for each n on a new figure
figure('Name', 'Plots');
for i = 1:length(n_values)
    subplot(3, 2, i); % 3x2 grid for plots
    plot(k_values, all_times{i}, '-o');
    xlabel('k');
    ylabel('Time (s)');
    title(['Time vs. k for n = ' num2str(n_values(i))]);
end

n_values = [100, 1000, 10000, 100000, 1000000, 10000000];

times_k2 = [0.00001595, 0.0002816, 0.002563, 0.02311, 0.02433, 0.2201];
times_k3 = [0.00001265, 0.0001902, 0.001868, 0.01777, 0.01940, 0.1843];
times_k4 = [0.00001000, 0.0001119, 0.001251, 0.001103, 0.01119, 0.1193];
times_k5 = [0.00000680, 0.0001651, 0.000996, 0.00943, 0.01001, 0.0850];
times_k6 = [0.00000950, 0.0000958, 0.001531, 0.01448, 0.01405, 0.1349];
times_k7 = [0.00000825, 0.0001255, 0.000813, 0.00721, 0.00780, 0.0754];
times_k8 = [0.00001035, 0.0001777, 0.001097, 0.01201, 0.00999, 0.1004];
times_k9 = [0.00001190, 0.0001539, 0.001471, 0.01503, 0.01315, 0.1490];
times_k10 = [0.00000510, 0.0000711, 0.000705, 0.00599, 0.00605, 0.0800];

% Combine times into a cell array for easier iteration
all_times = {times_k2, times_k3, times_k4, times_k5, times_k6, times_k7, times_k8, times_k9, times_k10};
k_values = 2:10;

% Plot on a single figure
figure;
hold on;
for i = 1:length(k_values)
    loglog(n_values, all_times{i}, '-o', 'DisplayName', ['k = ' num2str(k_values(i))]);
end
hold off;

% Customize the plot
xlabel('N (Array Size)');
ylabel('Time (seconds)');
title('Time Complexity of k-Way MergeSort for Varying N and k');
legend('show');
grid on;


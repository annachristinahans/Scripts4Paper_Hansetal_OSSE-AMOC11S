%% Figure 4 - Comparing AMOCg for BPG method and boundary currents (current methods)

% --- loading statistics for AMOCg
[stats_bpg1, stats_ideal, ~] = f_stats_BPGmethod(2,2,2,0,0,1,1,1,'');
[stats_bpg2, ~,~] = f_stats_BPGmethod(2,2,2,1,0,1,1,1,'');
[stats_bpg8, ~,~] = f_stats_BPGmethod(2,2,2,0,1,1,1,1,'');
[stats_bpg9, ~,~] = f_stats_BPGmethod(2,2,2,1,1,1,1,1,'');
[~,~,~, stats_wbc,~,~,~] = f_stats_MHPmethod(2,0,0,0,0,0,1,'');

lgd_bpg1 = 'BPG idealised approach'; % (BPG Case 1)
lgd_bpg2 = 'BPG considering sensor drift'; % (BPG Case 2)
lgd_bpg8 = 'BPG with EB data gaps'; % (BPG Case 8)
lgd_bpg9 = 'BPG current approach'; % (BPG Case 9)

% --- plotting ---
figure()
rgb1 = [90 130 175]./255; % for hp
rgb2 = [140 130 160]./255; % for lp

t = tiledlayout(16,1,'TileSpacing','tight','Padding','compact');

nexttile(1,[5,1])
colororder([rgb1; rgb2])
yyaxis left
fill([0 6 6 0 0],[0.5 0.5 1 1 0.5],[0.24 0.63 0.35],'FaceAlpha',0.12, 'EdgeColor','none')
hold on
b = bar([stats_bpg1.r_hp^2 NaN; stats_bpg2.r_hp^2 NaN; stats_bpg8.r_hp^2 NaN; stats_bpg9.r_hp^2 NaN; stats_wbc.r_hp^2 NaN],'EdgeColor','none');
text(b(1).XEndPoints, b(1).YEndPoints,compose('%.2f', b(1).YData),'HorizontalAlignment', 'center','VerticalAlignment', 'top', 'FontSize',12,'Color','w');
ylabel('R^2')
yyaxis right
% b = bar(2-[NaN stats_bpg1.rmse_hp/stats_ideal.std_hp; NaN stats_bpg2.rmse_hp/stats_ideal.std_hp; NaN stats_bpg8.rmse_hp/stats_ideal.std_hp; NaN stats_bpg9.rmse_hp/stats_ideal.std_hp; NaN stats_wbc.rmse_hp/stats_ideal.std_hp],'EdgeColor','none');
% text(b(2).XEndPoints, b(2).YEndPoints,compose('%.2f', 2-b(2).YData),'HorizontalAlignment', 'center','VerticalAlignment', 'top', 'FontSize',12,'Color','w');
% ylim([0 2])
% yticks([0 1 2])
% yticklabels({'2','1','0'})
b = bar([NaN stats_bpg1.rmse_hp/stats_ideal.std_hp; NaN stats_bpg2.rmse_hp/stats_ideal.std_hp; NaN stats_bpg8.rmse_hp/stats_ideal.std_hp; NaN stats_bpg9.rmse_hp/stats_ideal.std_hp; NaN stats_wbc.rmse_hp/stats_ideal.std_hp],'EdgeColor','none');
text(b(2).XEndPoints, b(2).YEndPoints,compose('%.2f', b(2).YData),'HorizontalAlignment', 'center','VerticalAlignment', 'bottom', 'FontSize',12,'Color','w');
ylim([0 2])
axis ij
ylabel('normalised rmse')

xlim([0.5 5.5])
ax = gca;
ax.XTick = [];
set(gca,'FontSize',15)
title('Short-term variability (2-year high-pass filtered)','FontWeight','normal')
text(0.005, 0.99, '(a)', 'Units','normalized', 'FontSize',15, 'HorizontalAlignment','left', 'VerticalAlignment','top')

nexttile(6,[5,1])
yyaxis left
fill([0 6 6 0 0],[0.5 0.5 1 1 0.5],[0.24 0.63 0.35],'FaceAlpha',0.12, 'EdgeColor','none')
hold on
b = bar([stats_bpg1.r_lp^2 NaN; stats_bpg2.r_lp^2 NaN; stats_bpg8.r_lp^2 NaN; stats_bpg9.r_lp^2 NaN; stats_wbc.r_lp^2 NaN],'EdgeColor','none');
text(b(1).XEndPoints([1 3 5]), b(1).YEndPoints([1 3 5]),compose('%.2f', b(1).YData([1 3 5])),'HorizontalAlignment', 'center','VerticalAlignment', 'top', 'FontSize',12,'Color','w');
text(b(1).XEndPoints([2 4]), b(1).YEndPoints([2 4]),compose('%.2f', b(1).YData([2 4])),'HorizontalAlignment', 'center','VerticalAlignment', 'bottom', 'FontSize',12);
ylabel('R^2')
yyaxis right
% b = bar(2-[NaN stats_bpg1.rmse_lp/stats_ideal.std_lp; NaN stats_bpg2.rmse_lp/stats_ideal.std_lp; NaN stats_bpg8.rmse_lp/stats_ideal.std_lp; NaN stats_bpg9.rmse_lp/stats_ideal.std_lp; NaN stats_wbc.rmse_lp/stats_ideal.std_lp],'EdgeColor','none');
% text(b(2).XEndPoints, b(2).YEndPoints,compose('%.2f', 2-b(2).YData),'HorizontalAlignment', 'center','VerticalAlignment', 'top', 'FontSize',12,'Color','w');
% ylim([0 2])
% yticks([0 1 2])
% yticklabels({'2','1','0'})
b = bar([NaN stats_bpg1.rmse_lp/stats_ideal.std_lp; NaN stats_bpg2.rmse_lp/stats_ideal.std_lp; NaN stats_bpg8.rmse_lp/stats_ideal.std_lp; NaN stats_bpg9.rmse_lp/stats_ideal.std_lp; NaN stats_wbc.rmse_lp/stats_ideal.std_lp],'EdgeColor','none');
text(b(2).XEndPoints, b(2).YEndPoints,compose('%.2f', b(2).YData),'HorizontalAlignment', 'center','VerticalAlignment', 'bottom', 'FontSize',12,'Color','w');
ylim([0 2])
axis ij
ylabel('normalised rmse')

xlim([0.5 5.5])
ax = gca;
ax.XTick = [];
set(gca,'FontSize',15)
title('Long-term variability (5-year low-pass filtered)','FontWeight','normal')
text(0.005, 0.99, '(b)', 'Units','normalized', 'FontSize',15, 'HorizontalAlignment','left', 'VerticalAlignment','top')

nexttile(11,[5,1])
fill([0 6 6 0 0],[0.5 0.5 1 1 0.5].*stats_ideal.slope_per_decade,[0.24 0.63 0.35],'FaceAlpha',0.12, 'EdgeColor','none')
hold on
b = bar(0.855:5,[0 stats_bpg1.slope_per_decade; 0 stats_bpg2.slope_per_decade; 0 stats_bpg8.slope_per_decade; 0 stats_bpg9.slope_per_decade; 0 stats_wbc.slope_per_decade],'EdgeColor','none');
b(2).FaceColor = [.5 .5 .5];
text(b(2).XEndPoints([1 3 5]), b(2).YEndPoints([1 3 5]),compose('%.2f', b(2).YData([1 3 5])),'HorizontalAlignment', 'center','VerticalAlignment', 'top', 'Color','w', 'FontSize',12);
text(b(2).XEndPoints([2 4]), b(2).YEndPoints([2 4]),compose('%.2f', b(2).YData([2 4])),'HorizontalAlignment', 'center','VerticalAlignment', 'bottom', 'FontSize',12);
ylim([stats_ideal.slope_per_decade 0])
axis ij
ylabel('Trend [Sv decade^-^1]')

xlim([0.5 5.5])
ax = gca;
ax.XRuler.TickLength = [0 0];
ax.XTick = 1:5;
ax.XTickLabel = {lgd_bpg1,lgd_bpg2,lgd_bpg8,lgd_bpg9,'Western boundary current'};
ax.XColor = [0 0 0];
set(gca,'FontSize',15)
title('Linear trend','FontWeight','normal')
text(0.005, 0.99, '(c)', 'Units','normalized', 'FontSize',15, 'HorizontalAlignment','left', 'VerticalAlignment','top')

text(1, 0.32, '(BPG Case 1)', ...
    'HorizontalAlignment', 'center', 'FontSize', 15);
text(2, 0.32, '(BPG Case 2)', ...
    'HorizontalAlignment', 'center', 'FontSize', 15);
text(3, 0.32, '(BPG Case 8)', ...
    'HorizontalAlignment', 'center', 'FontSize', 15);
text(4, 0.32, '(BPG Case 9)', ...
    'HorizontalAlignment', 'center', 'FontSize', 15);
text(5, 0.32, '(MHP Case 2)', ...
    'HorizontalAlignment', 'center', 'FontSize', 15);


set(gcf,'Position',[100 100 1130 350*3/2])

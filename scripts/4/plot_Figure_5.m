%% Figure 6 - Comparing AMOCg for MHP method

% --- loading statistics for AMOCg ---
[stats_mhp3, stats_ideal, ~, stats_wbc, ~,~,~] = f_stats_MHPmethod(2,0,0,1,0,1,1,'');
[stats_mhp4, ~,~,~,~,~,~] = f_stats_MHPmethod(2,3,0,1,0,1,1,'');
[stats_mhp5, ~,~,~,~,~,~] = f_stats_MHPmethod(2,0,3,1,0,1,1,'');
[stats_mhp9, ~,~,~,~,~,~] = f_stats_MHPmethod(2,0,0,1,0,1,2,'');
[stats_mhp10, ~,~,~,~,~,~] = f_stats_MHPmethod(2,2,2,1,0,1,2,'');
[stats_mhp11, ~,~,~,~,~,~] = f_stats_MHPmethod(2,3,2,1,0,1,2,'');
%%
% --- plotting ---
figure()
rgb1 = [90 130 175]./255; % for hp
rgb2 = [140 130 160]./255; % for lp
t = tiledlayout(10,1,'TileSpacing','tight','Padding','compact');

nexttile(1,[3 1])
colororder([rgb1; rgb2])
yyaxis left
fill([0 8 8 0 0],[0.5 0.5 1 1 0.5],[0.24 0.63 0.35],'FaceAlpha',0.12, 'EdgeColor','none')
hold on
b = bar([stats_mhp3.r_hp^2 NaN; stats_mhp4.r_hp^2 NaN; stats_mhp5.r_hp^2 NaN; stats_mhp9.r_hp^2 NaN; stats_mhp10.r_hp^2 NaN; stats_mhp11.r_hp^2 NaN; stats_wbc.r_hp^2 NaN],'EdgeColor','none');
text(b(1).XEndPoints, b(1).YEndPoints,compose('%.2f', b(1).YData),'HorizontalAlignment', 'center','VerticalAlignment', 'top', 'FontSize',12,'Color','w');
ylabel('R^2')
yyaxis right
% b = bar(2-[NaN stats_mhp3.rmse_hp/stats_ideal.std_hp; NaN stats_mhp4.rmse_hp/stats_ideal.std_hp; NaN stats_mhp5.rmse_hp/stats_ideal.std_hp; NaN stats_mhp9.rmse_hp/stats_ideal.std_hp; NaN stats_mhp10.rmse_hp/stats_ideal.std_hp; NaN stats_mhp11.rmse_hp/stats_ideal.std_hp; NaN stats_wbc.rmse_hp/stats_ideal.std_hp],'EdgeColor','none');
% text(b(2).XEndPoints([1 2 3 7]), b(2).YEndPoints([1 2 3 7]),compose('%.2f', 2-b(2).YData([1 2 3 7])),'HorizontalAlignment', 'center','VerticalAlignment', 'top', 'FontSize',12,'Color','w');
% text(b(2).XEndPoints([4 5 6]), [0 0 0] ,compose('%.2f', 2-b(2).YData([4 5 6])),'HorizontalAlignment', 'center','VerticalAlignment', 'bottom', 'FontSize',12);
% ylim([0 2])
% yticks([0 1 2])
% yticklabels({'2','1','0'})
stats2plot = [NaN stats_mhp3.rmse_hp/stats_ideal.std_hp; NaN stats_mhp4.rmse_hp/stats_ideal.std_hp; NaN stats_mhp5.rmse_hp/stats_ideal.std_hp; NaN stats_mhp9.rmse_hp/stats_ideal.std_hp; NaN stats_mhp10.rmse_hp/stats_ideal.std_hp; NaN stats_mhp11.rmse_hp/stats_ideal.std_hp; NaN stats_wbc.rmse_hp/stats_ideal.std_hp];
stats2plot_mod = stats2plot;
stats2plot_mod(stats2plot > 1) = 1 + (stats2plot(stats2plot > 1)-1)./1.5;
b = bar([NaN stats_mhp3.rmse_hp/stats_ideal.std_hp; NaN stats_mhp4.rmse_hp/stats_ideal.std_hp; NaN stats_mhp5.rmse_hp/stats_ideal.std_hp; NaN stats_mhp9.rmse_hp/stats_ideal.std_hp; NaN stats_mhp10.rmse_hp/stats_ideal.std_hp; NaN stats_mhp11.rmse_hp/stats_ideal.std_hp; NaN stats_wbc.rmse_hp/stats_ideal.std_hp],'EdgeColor','none','FaceAlpha',0);
hold on
b2 = bar(stats2plot_mod,'EdgeColor','none');
text(b(2).XEndPoints(1), b(2).YEndPoints(1),compose('%.2f', b(2).YData(1)),'HorizontalAlignment', 'center','VerticalAlignment', 'top', 'FontSize',12);
%text(b(2).XEndPoints([2 3 7]), b(2).YEndPoints([2 3 7]),compose('%.2f', b(2).YData([2 3 7])),'HorizontalAlignment', 'center','VerticalAlignment', 'bottom', 'FontSize',12,'Color','w');
%text(b(2).XEndPoints([4 5 6]), [2 2 2],compose('%.2f', b(2).YData([4 5 6])),'HorizontalAlignment', 'center','VerticalAlignment', 'bottom', 'FontSize',12,'Color','w');
text(b(2).XEndPoints(2:7), b2(2).YEndPoints(2:7),compose('%.2f', b(2).YData(2:7)),'HorizontalAlignment', 'center','VerticalAlignment', 'bottom', 'FontSize',12,'Color','w');
ylim([0 2])
yticks([0 0.5 1 1.33 1.66 2])
yticklabels({'0','0.5','1','1.5','2','2.5'})
axis ij
ylabel('normalised rmse')


xlim([0.5 7.5])
ax = gca;
ax.XTick = [];
set(gca,'FontSize',15)
title('Short-term variability (2-year high-pass filtered)','FontWeight','normal')
text(0.005, 0.99, '(a)', 'Units','normalized', 'FontSize',15, 'HorizontalAlignment','left', 'VerticalAlignment','top')

nexttile(4,[3 1])
yyaxis left
fill([0 8 8 0 0],[0.5 0.5 1 1 0.5],[0.24 0.63 0.35],'FaceAlpha',0.12, 'EdgeColor','none')
hold on
b = bar([stats_mhp3.r_lp^2 NaN; stats_mhp4.r_lp^2 NaN; stats_mhp5.r_lp^2 NaN; stats_mhp9.r_lp^2 NaN; stats_mhp10.r_lp^2 NaN; stats_mhp11.r_lp^2 NaN; stats_wbc.r_lp^2 NaN],'EdgeColor','none');
text(b(1).XEndPoints, b(1).YEndPoints,compose('%.2f', b(1).YData),'HorizontalAlignment', 'center','VerticalAlignment', 'top', 'FontSize',12,'Color','w');
ylabel('R^2')
yyaxis right
% b = bar(2-[NaN stats_mhp3.rmse_lp/stats_ideal.std_lp; NaN stats_mhp4.rmse_lp/stats_ideal.std_lp; NaN stats_mhp5.rmse_lp/stats_ideal.std_lp; NaN stats_mhp9.rmse_lp/stats_ideal.std_lp; NaN stats_mhp10.rmse_lp/stats_ideal.std_lp; NaN stats_mhp11.rmse_lp/stats_ideal.std_lp; NaN stats_wbc.rmse_lp/stats_ideal.std_lp],'EdgeColor','none');
% text(b(2).XEndPoints, b(2).YEndPoints,compose('%.2f', 2-b(2).YData),'HorizontalAlignment', 'center','VerticalAlignment', 'top', 'FontSize',12,'Color','w');
% ylim([0 2])
% yticks([0 1 2])
% yticklabels({'2','1','0'})
b = bar([NaN stats_mhp3.rmse_lp/stats_ideal.std_lp; NaN stats_mhp4.rmse_lp/stats_ideal.std_lp; NaN stats_mhp5.rmse_lp/stats_ideal.std_lp; NaN stats_mhp9.rmse_lp/stats_ideal.std_lp; NaN stats_mhp10.rmse_lp/stats_ideal.std_lp; NaN stats_mhp11.rmse_lp/stats_ideal.std_lp; NaN stats_wbc.rmse_lp/stats_ideal.std_lp],'EdgeColor','none');
text(b(2).XEndPoints(1), b(2).YEndPoints(1),compose('%.2f', b(2).YData(1)),'HorizontalAlignment', 'center','VerticalAlignment', 'top', 'FontSize',12);
text(b(2).XEndPoints(2:7), b(2).YEndPoints(2:7),compose('%.2f', b(2).YData(2:7)),'HorizontalAlignment', 'center','VerticalAlignment', 'bottom', 'FontSize',12,'Color','w');
ylim([0 2])
axis ij
ylabel('normalised rmse')

xlim([0.5 7.5])
ax = gca;
ax.XTick = [];
set(gca,'FontSize',15)
title('Long-term variability (5-year low-pass filtered)','FontWeight','normal')
text(0.005, 0.99, '(b)', 'Units','normalized', 'FontSize',15, 'HorizontalAlignment','left', 'VerticalAlignment','top')

nexttile(7,[3 1])
fill([0 8 8 0 0],[0.5 0.5 1 1 0.5].*stats_ideal.slope_per_decade,[0.24 0.63 0.35],'FaceAlpha',0.12, 'EdgeColor','none')
hold on
b = bar(0.855:7,[0 stats_mhp3.slope_per_decade; 0 stats_mhp4.slope_per_decade; 0 stats_mhp5.slope_per_decade; 0 stats_mhp9.slope_per_decade; 0 stats_mhp10.slope_per_decade; 0 stats_mhp11.slope_per_decade; 0 stats_wbc.slope_per_decade],'EdgeColor','none');
b(2).FaceColor = [.5 .5 .5];
text(b(2).XEndPoints, b(2).YEndPoints,compose('%.2f', b(2).YData),'HorizontalAlignment', 'center','VerticalAlignment', 'top', 'Color','w', 'FontSize',12);
ylim([stats_ideal.slope_per_decade 0])
axis ij
ylabel('Trend [Sv decade^-^1]')

xlim([0.5 7.5])
ax = gca;
ax.XRuler.TickLength = [0 0];
ax.XTick = 1:7;
ax.XTickLabel = {'(MHP Case 3)','(MHP Case 4)','(MHP Case 5)','(MHP Case 9)','(MHP Case 10)','(MHP Case 11)','(MHP Case 2)'};
ax.XColor = [0 0 0];
set(gca,'FontSize',15)
title('Linear trend','FontWeight','normal')
text(0.005, 0.99, '(c)', 'Units','normalized', 'FontSize',15, 'HorizontalAlignment','left', 'VerticalAlignment','top')

text(0.4, 0.36, {'WB4 setup','EB1 setup'}, ...
    'HorizontalAlignment', 'center', 'FontSize', 15);
text(1, 0.36, {'idealised','idealised'}, ...
    'HorizontalAlignment', 'center', 'FontSize', 15);
text(2, 0.36, {'enhanced','idealised'}, ...
    'HorizontalAlignment', 'center', 'FontSize', 15);
text(3, 0.36, {'idealised','enhanced'}, ...
    'HorizontalAlignment', 'center', 'FontSize', 15);
text(4, 0.36, {'idealised','idealised'}, ...
    'HorizontalAlignment', 'center', 'FontSize', 15);
text(5, 0.36, {'current','current'}, ...
    'HorizontalAlignment', 'center', 'FontSize', 15);
text(6, 0.36, {'enhanced','current'}, ...
    'HorizontalAlignment', 'center', 'FontSize', 15);
text(7, 0.36, {'Western boundary','current'}, ...
    'HorizontalAlignment', 'center', 'FontSize', 15);

text(2, 0.56, '$\underbrace{\hspace{6.4cm}}_{\mathrm{}}$', ...
    'HorizontalAlignment', 'center', 'Interpreter', 'latex', 'FontSize', 20);
text(2, 0.69, {'Integration relative to surface'}, ...
    'HorizontalAlignment', 'center', 'FontSize', 15);
text(5, 0.56, '$\underbrace{\hspace{6.4cm}}_{\mathrm{}}$', ...
    'HorizontalAlignment', 'center', 'Interpreter', 'latex', 'FontSize', 20);
text(5, 0.69, {'Integration relative to level of no motion'}, ...
    'HorizontalAlignment', 'center', 'FontSize', 15);

set(gcf,'Position',[100 100 1280 425*3/2]./1.1327)

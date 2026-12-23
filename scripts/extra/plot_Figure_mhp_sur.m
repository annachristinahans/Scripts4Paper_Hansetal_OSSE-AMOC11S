%% - Comparing surface options for MHP method

% --- loading ---
nmid = 'VIK';

% dT/dp
file_name = ['wb42eb12_vst1eof0sur0_ref1_' nmid];
vst1brs2 = load(['/Users/ahans/Documents/PhD/DATA/Model/' nmid '20/interim_' nmid '_v5/mhp_density_' file_name '.mat']);
lgd1 = 'Gradient, m-sur #0';
file_name = ['wb42eb12_vst1eof0sur1_ref1_' nmid];
vst1brs2sur1 = load(['/Users/ahans/Documents/PhD/DATA/Model/' nmid '20/interim_' nmid '_v5/mhp_density_' file_name '.mat']);
lgd2 = 'Gradient, m-sur #1';
file_name = ['wb42eb12_vst1eof0sur3_ref1_' nmid];
vst1brs2sur3 = load(['/Users/ahans/Documents/PhD/DATA/Model/' nmid '20/interim_' nmid '_v5/mhp_density_' file_name '.mat']);
lgd3 = 'Gradient, m-sur #3';

% T''
file_name = ['wb42eb12_vst2eof0sur0_ref1_' nmid];
vst2brs2 = load(['/Users/ahans/Documents/PhD/DATA/Model/' nmid '20/interim_' nmid '_v5/mhp_density_' file_name '.mat']);
lgd4 = 'Linear, m-sur #0';
file_name = ['wb42eb12_vst2eof0sur1_ref1_' nmid];
vst2brs2sur1 = load(['/Users/ahans/Documents/PhD/DATA/Model/' nmid '20/interim_' nmid '_v5/mhp_density_' file_name '.mat']);
lgd5 = 'Linear, m-sur #1';
file_name = ['wb42eb12_vst2eof0sur2_ref1_' nmid];
vst2brs2sur2 = load(['/Users/ahans/Documents/PhD/DATA/Model/' nmid '20/interim_' nmid '_v5/mhp_density_' file_name '.mat']);
lgd6 = 'Linear, m-sur #2';

% EOF
file_name = ['wb42eb12_vst3eof2sur0_ref1_' nmid];
vst3brs2 = load(['/Users/ahans/Documents/PhD/DATA/Model/' nmid '20/interim_' nmid '_v5/mhp_density_' file_name '.mat']);
file_name = ['wb42eb12_vst3eof1sur0_ref1_' nmid];
vst3brs2_eb = load(['/Users/ahans/Documents/PhD/DATA/Model/' nmid '20/interim_' nmid '_v5/mhp_density_' file_name '.mat']);
lgd7 = 'EOF, m-sur #0';
file_name = ['wb42eb12_vst3eof2sur1_ref1_' nmid];
vst3brs2sur1 = load(['/Users/ahans/Documents/PhD/DATA/Model/' nmid '20/interim_' nmid '_v5/mhp_density_' file_name '.mat']);
file_name = ['wb42eb12_vst3eof1sur1_ref1_' nmid];
vst3brs2sur1_eb = load(['/Users/ahans/Documents/PhD/DATA/Model/' nmid '20/interim_' nmid '_v5/mhp_density_' file_name '.mat']);
lgd8 = 'EOF, m-sur #1';

time_mly = vst1brs2.time_mly;
dep_grid = vst1brs2.dep_grid;

% --- computing density errors ---
vst1brs2.wb_rho_diff = vst1brs2.wb_rho_grid_orig - vst1brs2.wb_rho_grid;
vst1brs2.eb_rho_diff = vst1brs2.eb_rho_grid_orig - vst1brs2.eb_rho_grid;
vst1brs2sur1.wb_rho_diff = vst1brs2sur1.wb_rho_grid_orig - vst1brs2sur1.wb_rho_grid;
vst1brs2sur1.eb_rho_diff = vst1brs2sur1.eb_rho_grid_orig - vst1brs2sur1.eb_rho_grid;
vst1brs2sur3.wb_rho_diff = vst1brs2sur3.wb_rho_grid_orig - vst1brs2sur3.wb_rho_grid;
vst1brs2sur3.eb_rho_diff = vst1brs2sur3.eb_rho_grid_orig - vst1brs2sur3.eb_rho_grid;

vst2brs2.wb_rho_diff = vst2brs2.wb_rho_grid_orig - vst2brs2.wb_rho_grid;
vst2brs2.eb_rho_diff = vst2brs2.eb_rho_grid_orig - vst2brs2.eb_rho_grid;
vst2brs2sur1.wb_rho_diff = vst2brs2sur1.wb_rho_grid_orig - vst2brs2sur1.wb_rho_grid;
vst2brs2sur1.eb_rho_diff = vst2brs2sur1.eb_rho_grid_orig - vst2brs2sur1.eb_rho_grid;
vst2brs2sur2.wb_rho_diff = vst2brs2sur2.wb_rho_grid_orig - vst2brs2sur2.wb_rho_grid;
vst2brs2sur2.eb_rho_diff = vst2brs2sur2.eb_rho_grid_orig - vst2brs2sur2.eb_rho_grid;

vst3brs2.wb_rho_diff = vst3brs2.wb_rho_grid_orig - vst3brs2.wb_rho_grid;
vst3brs2.eb_rho_diff = vst3brs2_eb.eb_rho_grid_orig - vst3brs2_eb.eb_rho_grid;
vst3brs2sur1.wb_rho_diff = vst3brs2sur1.wb_rho_grid_orig - vst3brs2sur1.wb_rho_grid;
vst3brs2sur1.eb_rho_diff = vst3brs2sur1_eb.eb_rho_grid_orig - vst3brs2sur1_eb.eb_rho_grid;

% --- plotting ---
figure()
tiledlayout(1,2,'TileSpacing','compact','Padding','compact')

col1 = [224 0 101]./255;    % red, define colors for interpolation methods (vst)
col2 = [15 160 235]./255;   % blue
col3 = [224 201 0]./255;    % yellow

nexttile % WB4 sur comp
h(7) = plot(mean(abs(vst3brs2.wb_rho_diff),2),dep_grid,'-','LineWidth',2.5,'Color',col3);
hold on
h(8) = plot(mean(abs(vst3brs2sur1.wb_rho_diff),2),dep_grid,'-.o','LineWidth',2.5,'Color',col3,'MarkerSize',10);

h(4) = plot(mean(abs(vst2brs2.wb_rho_diff),2),dep_grid,'-','LineWidth',2.5,'Color',col2);
h(5) = plot(mean(abs(vst2brs2sur1.wb_rho_diff),2),dep_grid,'-.o','LineWidth',2.5,'Color',col2,'MarkerSize',10);
h(6) = plot(mean(abs(vst2brs2sur2.wb_rho_diff),2),dep_grid,'-.*','LineWidth',2.5,'Color',col2);

h(1) = plot(mean(abs(vst1brs2.wb_rho_diff),2),dep_grid,'-','LineWidth',2.5,'Color',col1);
h(2) = plot(mean(abs(vst1brs2sur1.wb_rho_diff),2),dep_grid,'-.o','LineWidth',2.5,'Color',col1,'MarkerSize',10);
h(3) = plot(mean(abs(vst1brs2sur3.wb_rho_diff),2),dep_grid,'-..','LineWidth',2.5,'Color',col1);

axis ij
ylim([0 150])
ylabel('Depth [m]')
title('WB4 mooring','FontWeight','normal')
xlabel('Mean absolute density error [kg m^-^3]')
legend(h,lgd1,lgd2,lgd3,lgd4,lgd5,lgd6,lgd7,lgd8,'Location','southeast')
legend('boxoff')
set(gca,'FontSize',20)
text(0, 1.01, '(a)', 'Units','normalized', 'FontSize',20, 'HorizontalAlignment','left', 'VerticalAlignment','bottom')

nexttile % EB1 sur comp
plot(mean(abs(vst3brs2.eb_rho_diff),2),dep_grid,'-','LineWidth',2.5,'Color',col3)
hold on
plot(mean(abs(vst3brs2sur1.eb_rho_diff),2),dep_grid,'-.o','LineWidth',2.5,'Color',col3,'MarkerSize',10)

plot(mean(abs(vst2brs2.eb_rho_diff),2),dep_grid,'-','LineWidth',2.5,'Color',col2)
plot(mean(abs(vst2brs2sur1.eb_rho_diff),2),dep_grid,'-.o','LineWidth',2.5,'Color',col2,'MarkerSize',10)
plot(mean(abs(vst2brs2sur2.eb_rho_diff),2),dep_grid,'-.*','LineWidth',2.5,'Color',col2)

plot(mean(abs(vst1brs2.eb_rho_diff),2),dep_grid,'-','LineWidth',2.5,'Color',col1)
plot(mean(abs(vst1brs2sur1.eb_rho_diff),2),dep_grid,'-.o','LineWidth',2.5,'Color',col1,'MarkerSize',10)
plot(mean(abs(vst1brs2sur3.eb_rho_diff),2),dep_grid,'-..','LineWidth',2.5,'Color',col1)

axis ij
ylim([0 150])
title('EB1 mooring','FontWeight','normal')
xlabel('Mean absolute density error [kg m^-^3]')
set(gca,'FontSize',20)
text(0, 1.01, '(b)', 'Units','normalized', 'FontSize',20, 'HorizontalAlignment','left', 'VerticalAlignment','bottom')

set(gcf,'Position',[1 76 1200 580])

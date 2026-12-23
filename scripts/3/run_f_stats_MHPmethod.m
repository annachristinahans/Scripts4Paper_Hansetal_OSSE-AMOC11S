%% RUN function to compute statistics for INALT/VIKING AMOCg transport based on MHP method

% define combinations of options to be run
wb4_option = [0 3 0 0 2 3 0 2 3 3 0 2 2 3 3 0 2 3];
eb1_option = [0 0 3 4 4 4 0 2 2 3 0 1 2 2 3 0 1 3];
ref_option = [1 1 1 1 1 1 2 2 2 2 3 3 3 3 3 4 4 4];

% prepare structure to save lines
nb_stats_ideal = 7;
nb_stats_tracos = 10;
stats_tracos_all = ones(length(wb4_option),nb_stats_tracos) .* NaN;
colcoding_all = ones(length(wb4_option),nb_stats_tracos) .* NaN;
stats_ideal_all = ones(1,nb_stats_ideal) .* NaN;
stats_bcs_all = ones(2,nb_stats_tracos) .* NaN;
stats_wbc_all = ones(2,nb_stats_tracos) .* NaN;

% stats for BPR Setup for all defined combinations
for i = 1:length(wb4_option)
    [stats_tracos, stats_ideal, stats_bcs, stats_wbc, colcoding, colcoding_bcs, colcoding_wbc] = f_stats_MHPmethod(2,wb4_option(i),eb1_option(i),1,0,1,ref_option(i),'');

    if i == 1
        fields_ideal = fieldnames(stats_ideal);
        for j = 1:nb_stats_ideal
            stats_ideal_all(1,j) = stats_ideal.(fields_ideal{j});
        end
        fields_bcs = fieldnames(stats_bcs);
        fields_colcoding_bcs = fieldnames(colcoding_bcs);
        for j = 1:nb_stats_tracos
            stats_bcs_all(1,j) = stats_bcs.(fields_bcs{j});
            stats_bcs_all(2,j) = colcoding_bcs.(fields_colcoding_bcs{j});
        end
        fields_wbc = fieldnames(stats_wbc);
        fields_colcoding_wbc = fieldnames(colcoding_wbc);
        for j = 1:nb_stats_tracos
            stats_wbc_all(1,j) = stats_wbc.(fields_wbc{j});
            stats_wbc_all(2,j) = colcoding_wbc.(fields_colcoding_wbc{j});
        end
    end

    fields_tracos = fieldnames(stats_tracos);
    for j = 1:nb_stats_tracos
        stats_tracos_all(i,j) = stats_tracos.(fields_tracos{j});
    end

    fields_colcoding = fieldnames(colcoding);
    for j = 1:nb_stats_tracos
        colcoding_all(i,j) = colcoding.(fields_colcoding{j});
    end

    disp([num2str(i) ' out of ' num2str(length(wb4_option)) ' done'])
end

% saving options
options = [1:length(wb4_option); wb4_option; eb1_option; ref_option]';
writematrix(options,'/Users/ahans/Documents/PhD/PLOTS/Model/Tables/stats_MHPmethod_options_VIK_v5.txt','Delimiter','\t');

% saving stats tracos
fid = fopen('/Users/ahans/Documents/PhD/PLOTS/Model/Tables/stats_MHPmethod_tracos_VIK_v5.txt','w');
% write header
fprintf(fid,'%s\t', fields_tracos{1:end-1});
fprintf(fid,'%s\n', fields_tracos{end});
% write data row by row
for i = 1:size(stats_tracos_all,1)
    fprintf(fid, '%.2f\t', stats_tracos_all(i,1:end-1));
    fprintf(fid, '%.2f\n', stats_tracos_all(i,end));
end
fclose(fid);

% saving stats ideal
fid = fopen('/Users/ahans/Documents/PhD/PLOTS/Model/Tables/stats_MHPmethod_modeltruth_VIK_v5.txt','w');
% write header
fprintf(fid,'%s\t', fields_ideal{1:end-1});
fprintf(fid,'%s\n', fields_ideal{end});
% write data
fprintf(fid, '%.2f\t', stats_ideal_all);
fclose(fid);

% saving colcoding
fid = fopen('/Users/ahans/Documents/PhD/PLOTS/Model/Tables/stats_MHPmethod_colcoding_VIK_v5.txt','w');
% write header
fprintf(fid,'%s\t', fields_colcoding{1:end-1});
fprintf(fid,'%s\n', fields_colcoding{end});
% write data row by row
for i = 1:size(stats_tracos_all,1)
    fprintf(fid, '%.0f\t', colcoding_all(i,1:end-1));
    fprintf(fid, '%.0f\n', colcoding_all(i,end));
end
fclose(fid);

% saving stats boundary currents only
fid = fopen('/Users/ahans/Documents/PhD/PLOTS/Model/Tables/stats_MHPmethod_bcs_VIK_v5.txt','w');
% write header
fprintf(fid,'%s\t', fields_bcs{1:end-1});
fprintf(fid,'%s\n', fields_bcs{end});
% write data
for i = 1:size(stats_bcs_all,1)
    fprintf(fid, '%.2f\t', stats_bcs_all(i,1:end-1));
    fprintf(fid, '%.2f\n', stats_bcs_all(i,end));
end
fclose(fid);

% saving stats western boundary current only
fid = fopen('/Users/ahans/Documents/PhD/PLOTS/Model/Tables/stats_MHPmethod_wbc_VIK_v5.txt','w');
% write header
fprintf(fid,'%s\t', fields_wbc{1:end-1});
fprintf(fid,'%s\n', fields_wbc{end});
% write data
for i = 1:size(stats_wbc_all,1)
    fprintf(fid, '%.2f\t', stats_wbc_all(i,1:end-1));
    fprintf(fid, '%.2f\n', stats_wbc_all(i,end));
end
fclose(fid);

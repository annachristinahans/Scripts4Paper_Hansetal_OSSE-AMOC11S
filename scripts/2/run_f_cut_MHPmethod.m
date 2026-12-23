%% RUN function to cut INALT/VIKING AMOCg transport based on moored hydrostatic pressure (MHP) on nesh

%% for table
% define combinations of options to be run
wb4_option = [0 3 0 0 2 3 0 2 3 3 0 2 2 3 3 0 2 3];
eb1_option = [0 0 3 4 4 4 0 2 2 3 0 1 2 2 3 0 1 3];
ref_option = [1 1 1 1 1 1 2 2 2 2 3 3 3 3 3 4 4 4];

% cut MHP Method for all defined combinations
for i = 1:length(wb4_option)
    f_cut_MHPmethod(2,wb4_option(i),eb1_option(i),1,0,1,ref_option(i),'')
    disp([num2str(i) ' out of ' num2str(length(wb4_option)) ' done (table)']) 
end

%% for plots
% define combinations of options to be run
wb4_option = [1 1 1 2 2 2 2 3 2 2 2 2 2 2];
eb1_option = [1 1 1 2 2 2 2 3 2 2 2 2 2 2];
vst_option = [1 2 3 1 2 3 3 1 1 1 2 2 3 3];
eof_option = [0 0 1 0 0 1 2 0 0 0 0 0 1 2];
sur_option = [0 0 0 0 0 0 0 0 1 3 1 2 1 1];

% cut MHP Method for all defined combinations
for i = 1:length(wb4_option)
    f_cut_MHPmethod(2,wb4_option(i),eb1_option(i),vst_option(i),eof_option(i),sur_option(i),1,'')
    disp([num2str(i) ' out of ' num2str(length(wb4_option)) ' done (plots)']) 
end

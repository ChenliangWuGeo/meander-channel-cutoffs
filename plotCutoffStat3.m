% Plot cutoff metrics

cmap = [51 117 56;
        93 168 153;
        148 203 236;
        220 205 125;
        194 106 119] / 256;

% Cutoff angle, cutoff offset, sinuosity, and radius of curvature
temp = [cfTheta; cfP; Sinu1; cfRCn1];

ylabelText = { ...
    'cutoff angle (degree \circ)', ...
    'cutoff offset (fraction)', ...
    'sinuosity (\Omega)', ...
    'radius of curv*'};

plotLabel = {'c','d','e'};

figure(3);
clf;
hold on;


%% Panels c-e: violin plots

for i = 1:3

    tempStat = temp(i,:);

    tempSinu1 = tempStat(grps == 1);
    tempSinu2 = tempStat(grps == 2);
    tempSinu3 = tempStat(grps == 3);
    tempSinu4 = tempStat(grps == 4);
    tempSinu5 = tempStat(grps == 5);

    subplot(2,6,[i*2+5, i*2+6]);
    hold on;

    violins = violinplot( ...
        [tempSinu1,tempSinu2,tempSinu3,tempSinu4,tempSinu5], ...
        grps, ...
        'ShowMean',true, ...
        'ShowMedian',true, ...
        'ViolinAlpha',0.4, ...
        'MarkerSize',3, ...
        'ShowData',false, ...
        'QuartileStyle','shadow', ...
        'Orientation','horizontal', ...
        'ViolinColor',cmap);

    yticks([1 2 3 4 5]);

    if i == 1
        yticklabels({'Mars','glacial','deepwater','tidal','fluvial'});
        ytickangle(45);
    else
        yticklabels({});
    end

    xlabel(ylabelText{i});

    text(0.2,0.95,plotLabel{i}, ...
        'Units','normalized', ...
        'FontSize',9);

    if i == 1 || i == 2
        plot([0 0],[0 5.5],':k');
    else
        plot([2.6 2.6],[0 5.5],':k');
    end

    ylim([0.5 5.5]);

    set(gca, ...
        'XColor',[0 0 0], ...
        'YColor','k');
end


%% Panel a: cutoff-distance distributions

figure(3);
hold on;

subplot(2,6,[1 2 3]);
hold on;

binSize = [10 10 10 10 60];

ax0 = gca;
ax0.Color = 'none';
ax0.XAxis.Visible = 'off';
ax0.YAxis.Visible = 'off';

grpName = {'Mars','glacial','deepwater','tidal','fluvial'};

axDist = gobjects(5,1);

for i = 1:5

    cutoffData = cfDn(grps == i);

    % Remove invalid values because lognormal fitting requires X > 0.
    cutoffData = cutoffData( ...
        isfinite(cutoffData) & cutoffData > 0);

    % Create stacked axes.
    axDist(i) = axes;

    axDist(i).Position = [ ...
        0.13, ...
        0.55 + 0.08*i - 0.06, ...
        0.35, ...
        0.06];

    hold(axDist(i),'on');

    histogram(axDist(i), ...
        cutoffData, ...
        binSize(i), ...
        'EdgeColor','none', ...
        'Normalization','pdf', ...
        'FaceColor',cmap(i,:));

    % Fit lognormal distribution.
    pd = fitdist(cutoffData(:),'Lognormal');

    % MATLAB lognormal parameters:
    % log(X) ~ Normal(pd.mu,pd.sigma)
    muLog = pd.mu;
    sigmaLog = pd.sigma;

    % Fitted mean and SD in the original units.
    fittedMean = exp(muLog + sigmaLog^2/2);

    fittedSD = sqrt( ...
        (exp(sigmaLog^2)-1) .* ...
        exp(2*muLog + sigmaLog^2));

    fittedMedian = exp(muLog);

    % Fitted PDF.
    xFit = 0.01:0.01:25;
    yFit = pdf(pd,xFit);

    p1 = plot(axDist(i), ...
        xFit,yFit, ...
        '-k', ...
        'LineWidth',1);

    % Fitted mean line.
    meanHeight = pdf(pd,fittedMean);

    p2 = plot(axDist(i), ...
        [fittedMean fittedMean], ...
        [0 meanHeight], ...
        ':k', ...
        'LineWidth',1);

    % Fitted median line.
    medianHeight = pdf(pd,fittedMedian);

    p3 = plot(axDist(i), ...
        [fittedMedian fittedMedian], ...
        [0 medianHeight], ...
        '--k', ...
        'LineWidth',1);

    xlim(axDist(i),[0 20]);

    % Group name on the left.
    % text(axDist(i), ...
    %     0.02,0.78, ...
    %     grpName{i}, ...
    %     'Units','normalized', ...
    %     'HorizontalAlignment','left', ...
    %     'VerticalAlignment','top', ...
    %     'FontSize',8, ...
    %     'FontWeight','bold', ...
    %     'Color',cmap(i,:));
    text(0.35, 0.16*i+0.1,grpName(i),'unit','normalized');

    % Mean and SD on the right.
    %
    % The statistics and group name occupy separate parts of the axes,
    % preventing them from overlapping.
    statText = sprintf( ...
        'mean = %.2f,  SD = %.2f', ...
        fittedMean,fittedSD);

    text(axDist(i), ...
        0.98,0.78, ...
        statText, ...
        'Units','normalized', ...
        'HorizontalAlignment','right', ...
        'VerticalAlignment','top', ...
        'FontSize',7.5, ...
        'Color','k');

    % Only show the x-axis on the bottom distribution.
    if i ~= 1
        axDist(i).XColor = 'none';
        axDist(i).XTickLabel = [];
    end

    if i > 1
        axDist(i).Color = 'none';
    end

    if i == 1
        xlabel(axDist(i),'normalized cutoff distance');
    end

    if i == 3
        ylabel(axDist(i),'PDF');
    end

    if i == 5
        text(axDist(i), ...
            0.01,0.98,'a', ...
            'Units','normalized', ...
            'HorizontalAlignment','left', ...
            'VerticalAlignment','top', ...
            'FontSize',9);
    end

    set(axDist(i), ...
        'Box','off', ...
        'Layer','top');
end

% Synchronize x-axis limits.
linkaxes(axDist,'x');


%% Panel b: empirical CDF

threshold = 1;

figure(3);

subplot(2,6,[4 5 6]);
hold on;

for i = 1:5

    cutoffData = cfDn(grps == i);

    cutoffData = cutoffData( ...
        isfinite(cutoffData) & cutoffData > 0);

    [f,x] = ecdf(cutoffData);

    plot(x,f, ...
        'Color',cmap(i,:), ...
        'LineWidth',1);

    % Empirical CDF value at normalized cutoff distance = 1.
    idxThreshold = find(x <= threshold,1,'last');

    if isempty(idxThreshold)
        fInter = 0;
    else
        fInter = f(idxThreshold);
    end

    plot([1e-1 threshold], ...
        [fInter fInter], ...
        ':', ...
        'Color',cmap(i,:), ...
        'LineWidth',1.5);
end


%% Overall empirical CDF

allCutoffData = cfDn;

allCutoffData = allCutoffData( ...
    isfinite(allCutoffData) & allCutoffData > 0);

[f,x] = ecdf(allCutoffData);

plot(x,f, ...
    '--k', ...
    'LineWidth',2);

set(gca,'XScale','log');


%% Overall CDF at the threshold

idxThreshold = find(x <= threshold,1,'last');

if isempty(idxThreshold)
    fInter = 0;
else
    fInter = f(idxThreshold);
end

plot([threshold threshold], ...
    [0 1], ...
    '-k');

plot([1e-1 threshold], ...
    [fInter fInter], ...
    '-k', ...
    'LineWidth',2);


%% Format panel b

xlim([1e-1 1e2]);

% A CDF must remain between zero and one.
ylim([0 1]);

yticks(0:0.2:1);

text(0.05,0.95,'b', ...
    'Units','normalized');

text(0.05,0.50,'neck cutoff', ...
    'Units','normalized');

text(0.65,0.50,'chute cutoff', ...
    'Units','normalized');

xlabel('normalized cutoff distance');
ylabel('CDF');
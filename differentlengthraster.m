function differentlengthraster(start_list, stop_list, labels, fps)

for i = 1:length(labels)
    starts = start_list{i};
    stops  = stop_list{i};

    for k = 1:length(starts)
        t1 = starts(k) / fps;
        t2 = stops(k)  / fps;
        if t2-t1<1
            continue
        end
        patch([t1 t2 t2 t1], [i-0.2 i-0.2 i+0.2 i+0.2], 'white', 'FaceAlpha', 0.6, 'EdgeColor', 'none');
    end
end

yticks(1:length(labels));
yticklabels(labels);
%xlabel('Time (s)');
ylabel('Behavior Type');
box off;
end
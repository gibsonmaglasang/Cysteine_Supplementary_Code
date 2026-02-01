function  new_title = wraptitle(old_title)
    lineLen = 55; % Specify the minimum length of each line
    our_delimiter = '$'; % Use a character that does not occur in the title
    prev = 1;
    indices = strfind(old_title,' ');
    for i=1:length(indices)
        current = indices(i);
        if current>prev+lineLen
            old_title(current) = our_delimiter;
            prev = current;
        end
    end
    new_title = strsplit(old_title, our_delimiter);
end

function voiceGenderClassifierGUI
    % =================== MAIN FIGURE =================== %
    f = figure('Name', 'Voice Gender Classifier', ...
               'Units', 'normalized', ...
               'Position', [0.3 0.1 0.4 0.8], ...
               'NumberTitle', 'off', ...
               'MenuBar', 'none', ...
               'Resize', 'on', ...
               'Color', [0.96 0.97 0.98]);

    % =================== HEADER =================== %
    headerPanel = uipanel('Parent', f, 'Units', 'normalized', ...
        'Position', [0 0.91 1 0.09], 'BackgroundColor', [0.2 0.45 0.7], ...
        'BorderType', 'none');
    uicontrol('Parent', headerPanel, 'Style', 'text', ...
        'String', 'VOICE GENDER CLASSIFIER', ...
        'Units', 'normalized', 'Position', [0.05 0.3 0.9 0.6], ...
        'FontSize', 18, 'FontWeight', 'bold', 'ForegroundColor', 'white', ...
        'BackgroundColor', [0.2 0.45 0.7]);
    uicontrol('Parent', headerPanel, 'Style', 'text', ...
        'String', 'Record or Upload Audio File', ...
        'Units', 'normalized', 'Position', [0.05 0.05 0.9 0.25], ...
        'FontSize', 12, 'ForegroundColor', [0.95 0.95 0.95], ...
        'BackgroundColor', [0.2 0.45 0.7]);

    % =================== RECORDING PANEL =================== %
    recordPanel = uipanel('Parent', f, 'Title', 'Audio Input Controls', ...
        'Units', 'normalized', 'Position', [0.05 0.76 0.9 0.14], ...
        'FontSize', 12, 'FontWeight', 'bold', 'BackgroundColor', [0.98 0.98 0.98]);

    % Create two buttons side by side
    recordBtn = uicontrol('Parent', recordPanel, 'Style', 'pushbutton', ...
        'String', 'START RECORDING', 'Units', 'normalized', ...
        'Position', [0.05 0.45 0.45 0.4], 'FontSize', 12, 'FontWeight', 'bold', ...
        'BackgroundColor', [0.1 0.6 0.3], 'ForegroundColor', 'white', ...
        'Callback', @recordAndClassify);

    uploadBtn = uicontrol('Parent', recordPanel, 'Style', 'pushbutton', ...
        'String', 'UPLOAD AUDIO FILE', 'Units', 'normalized', ...
        'Position', [0.5 0.45 0.45 0.4], 'FontSize', 12, 'FontWeight', 'bold', ...
        'BackgroundColor', [0.2 0.4 0.8], 'ForegroundColor', 'white', ...
        'Callback', @uploadAndClassify);

    statusText = uicontrol('Parent', recordPanel, 'Style', 'text', ...
        'String', 'Ready to record or upload audio file', 'Units', 'normalized', ...
        'Position', [0.05 0.1 0.9 0.25], 'FontSize', 11, 'FontWeight', 'bold', ...
        'ForegroundColor', [0.1 0.6 0.1], 'BackgroundColor', [0.98 0.98 0.98]);

    % =================== RESULTS PANEL =================== %
    resultsPanel = uipanel('Parent', f, 'Title', 'Analysis Results', ...
        'Units', 'normalized', 'Position', [0.05 0.5 0.9 0.25], ...
        'FontSize', 12, 'FontWeight', 'bold', 'BackgroundColor', [0.98 0.98 0.98]);

    resultText = uicontrol('Parent', resultsPanel, 'Style', 'text', ...
        'String', 'No Analysis Performed', 'Units', 'normalized', ...
        'Position', [0.05 0.55 0.9 0.35], 'FontSize', 16, 'FontWeight', 'bold', ...
        'ForegroundColor', [0.5 0.5 0.5], 'BackgroundColor', [0.98 0.98 0.98]);

    freqText = uicontrol('Parent', resultsPanel, 'Style', 'text', ...
        'String', 'Fundamental Frequency: -- Hz', 'Units', 'normalized', ...
        'Position', [0.05 0.25 0.9 0.2], 'FontSize', 12, ...
        'ForegroundColor', [0.3 0.3 0.3], 'BackgroundColor', [0.98 0.98 0.98]);

    confidenceText = uicontrol('Parent', resultsPanel, 'Style', 'text', ...
        'String', 'Confidence Level: --', 'Units', 'normalized', ...
        'Position', [0.05 0.05 0.9 0.2], 'FontSize', 12, ...
        'ForegroundColor', [0.3 0.3 0.3], 'BackgroundColor', [0.98 0.98 0.98]);

    % =================== WAVEFORM PANEL =================== %
    waveformPanel = uipanel('Parent', f, 'Title', '', ...
        'Units', 'normalized', 'Position', [0.05 0.25 0.9 0.22], ...
        'FontSize', 12, 'FontWeight', 'bold', 'BackgroundColor', [1 1 1]);
    axWave = axes('Parent', waveformPanel, 'Position', [0.08 0.15 0.88 0.75]);

    % =================== INFO PANEL =================== %
    infoPanel = uipanel('Parent', f, 'Title', 'Voice Frequency Ranges', ...
        'Units', 'normalized', 'Position', [0.05 0.05 0.9 0.18], ...
        'FontSize', 11, 'FontWeight', 'bold', 'BackgroundColor', [0.98 0.98 0.98]);

    uicontrol('Parent', infoPanel, 'Style', 'text', 'String', 'Male: 85 - 155 Hz', ...
        'Units', 'normalized', 'Position', [0.1 0.6 0.35 0.3], ...
        'FontSize', 12, 'FontWeight', 'bold', 'ForegroundColor', [0.1 0.3 0.8], ...
        'BackgroundColor', [0.9 0.95 1]);

    uicontrol('Parent', infoPanel, 'Style', 'text', 'String', 'Female: 165 - 255 Hz', ...
        'Units', 'normalized', 'Position', [0.55 0.6 0.35 0.3], ...
        'FontSize', 12, 'FontWeight', 'bold', 'ForegroundColor', [0.8 0.1 0.5], ...
        'BackgroundColor', [1 0.95 0.98]);

    % File info display
    fileInfoText = uicontrol('Parent', infoPanel, 'Style', 'text', ...
        'String', 'No file loaded', 'Units', 'normalized', ...
        'Position', [0.1 0.2 0.8 0.3], 'FontSize', 10, ...
        'ForegroundColor', [0.4 0.4 0.4], 'BackgroundColor', [0.98 0.98 0.98]);

    % =================== RECORD CALLBACK =================== %
    function recordAndClassify(~,~)
        try
            % Disable buttons
            set(recordBtn, 'Enable', 'off', 'String', 'Recording...', 'BackgroundColor', [0.8 0.1 0.1]);
            set(uploadBtn, 'Enable', 'off');
            set(statusText, 'String', 'Recording... Speak now!', 'ForegroundColor', [0.9 0.6 0.1]);
            set(fileInfoText, 'String', 'Recording audio...');
            drawnow;

            % Record
            Fs = 16000; nBits = 16; ch = 1;
            recObj = audiorecorder(Fs, nBits, ch);
            record(recObj);

            % Animated audio level bar
            for t = 1:3
                pause(0.05);
                data = getaudiodata(recObj);
                if ~isempty(data)
                    level = max(abs(data));
                    cla(axWave);
                    rectangle('Parent', axWave, 'Position', [0 0 1 level], 'FaceColor', [0.2 0.6 0.2]);
                    ylim(axWave, [0 1]);
                    xlim(axWave, [0 1]);
                    drawnow;
                end
                pause(0.95);
            end
            stop(recObj);

            y = getaudiodata(recObj);
            set(fileInfoText, 'String', sprintf('Recorded audio: %.1f seconds, %d Hz', length(y)/Fs, Fs));

            % Process the audio
            processAudioData(y, Fs, 'recording');

        catch ME
            set(statusText,'String','Error','ForegroundColor',[0.8 0.1 0.1]);
            set(resultText,'String',sprintf('Error: %s',ME.message),'ForegroundColor',[0.8 0.1 0.1]);
            resetButtons();
        end
    end

    % =================== UPLOAD CALLBACK =================== %
    function uploadAndClassify(~,~)
        try
            % Disable buttons
            set(uploadBtn, 'Enable', 'off', 'String', 'Loading...', 'BackgroundColor', [0.8 0.1 0.1]);
            set(recordBtn, 'Enable', 'off');
            set(statusText, 'String', 'Selecting audio file...', 'ForegroundColor', [0.9 0.6 0.1]);
            drawnow;

            % File selection dialog - WAV
            [filename, pathname] = uigetfile({ ...
                '*.wav', 'WAV files (*.wav)'; ...
                '*.mp3', 'MP3 files (*.mp3)'; ...
                '*.*', 'All Files (*.*)'}, ...
                'Select Audio File (WAV recommended)');

            if isequal(filename, 0) || isequal(pathname, 0)
                % User cancelled
                set(statusText, 'String', 'File selection cancelled', 'ForegroundColor', [0.8 0.1 0.1]);
                resetButtons();
                return;
            end

            fullpath = fullfile(pathname, filename);
            set(fileInfoText, 'String', sprintf('Loading: %s', filename));
            drawnow;

            % Check file extension and handle accordingly
            [~, ~, ext] = fileparts(fullpath);
            ext = lower(ext);

            if strcmp(ext, '.m4a') || strcmp(ext, '.flac') || strcmp(ext, '.ogg')
                set(statusText, 'String', 'Format not supported. Please convert to WAV or MP3.', 'ForegroundColor', [0.8 0.1 0.1]);
                set(fileInfoText, 'String', sprintf('Unsupported format: %s', ext));
                resetButtons();
                return;
            end

            % Read audio file
            try
                [y, Fs] = audioread(fullpath);
            catch
                set(statusText, 'String', 'Error reading file format', 'ForegroundColor', [0.8 0.1 0.1]);
                set(fileInfoText, 'String', 'Format not supported by MATLAB');
                resetButtons();
                return;
            end

            % If stereo, convert to mono
            if size(y, 2) > 1
                y = mean(y, 2);
            end

            % High sample rate
            if Fs > 48000
                set(fileInfoText, 'String', sprintf('High sample rate (%d Hz). Analysis may be slow.', Fs));
                drawnow;
            end

            fileInfo = audioinfo(fullpath);
            set(fileInfoText, 'String', sprintf('Loaded: %s (%.1f sec, %d Hz)', ...
                filename, fileInfo.Duration, Fs));

            % Process the audio
            processAudioData(y, Fs, filename);

        catch ME
            set(statusText,'String','Error loading file','ForegroundColor',[0.8 0.1 0.1]);
            set(resultText,'String',sprintf('Error: %s',ME.message),'ForegroundColor',[0.8 0.1 0.1]);
            resetButtons();
        end
    end

    % =================== PROCESS AUDIO DATA =================== %
    function processAudioData(y, Fs, source)
        try
            set(statusText, 'String', 'Analyzing audio...', 'ForegroundColor', [0.9 0.6 0.1]);
            drawnow;

            % ================= ANALYSIS ================= %
            [f0, conf, gender, ~] = simpleVoiceAnalysis(y, Fs);

            % ================= DISPLAY RESULTS ================= %
            if strcmp(gender,'Male')
                c = [0.1 0.3 0.8];
                set(resultText,'String','MALE VOICE DETECTED','ForegroundColor',c);
            elseif strcmp(gender,'Female')
                c = [0.8 0.1 0.5];
                set(resultText,'String','FEMALE VOICE DETECTED','ForegroundColor',c);
            else
                c = [0.5 0.5 0.5];
                set(resultText,'String','UNCERTAIN VOICE','ForegroundColor',c);
            end
            set(freqText,'String',sprintf('Fundamental Frequency: %.1f Hz',f0));
            set(confidenceText,'String',sprintf('Confidence: %.1f%%',conf*100));
            set(statusText,'String','Analysis Complete','ForegroundColor',[0.1 0.6 0.1]);

            % ================= WAVEFORM ================= %
            cla(axWave);
            plot(axWave, y, 'b');
            xlim(axWave,[1 length(y)]);
            ylim(axWave,[-1 1]);
            if ischar(source) && ~strcmp(source, 'recording')
                title(axWave, sprintf('Waveform: %s', source));
            else
                title(axWave, 'Recorded Voice Waveform');
            end

            resetButtons();

        catch ME
            set(statusText,'String','Analysis Error','ForegroundColor',[0.8 0.1 0.1]);
            set(resultText,'String',sprintf('Error: %s',ME.message),'ForegroundColor',[0.8 0.1 0.1]);
            resetButtons();
        end
    end

    % =================== RESET BUTTONS =================== %
    function resetButtons()
        set(recordBtn, 'Enable', 'on', 'String', 'START RECORDING', 'BackgroundColor', [0.1 0.6 0.3]);
        set(uploadBtn, 'Enable', 'on', 'String', 'UPLOAD AUDIO FILE', 'BackgroundColor', [0.2 0.4 0.8]);
    end

end

% ================= SIMPLE ANALYSIS ================= %
function [fundamentalFreq, confidence, gender, info] = simpleVoiceAnalysis(audioData, Fs)
    try
        audioData = audioData - mean(audioData);
        if max(abs(audioData)) > 0
            audioData = audioData / max(abs(audioData));
        end

        % High sample rate
        if Fs > 16000
            % Simple downsampling:
            factor = floor(Fs / 16000);
            if factor > 1
                audioData = audioData(1:factor:end);
                Fs = Fs / factor;
            end
        end

        N = length(audioData);
        window = hamming(N)';
        audioData = audioData(:)' .* window;
        NFFT = 2^nextpow2(N);
        Y = fft(audioData, NFFT);
        mag = abs(Y(1:NFFT/2+1));
        f = Fs*(0:(NFFT/2))/NFFT;
        idx = find(f >= 75 & f <= 300);
        f_voice = f(idx);
        mag_voice = mag(idx);
        [~, peak] = max(mag_voice);
        fundamentalFreq = f_voice(peak);
        if fundamentalFreq >= 85 && fundamentalFreq <= 155
            gender = 'Male';
            confidence = 0.9;
        elseif fundamentalFreq >= 165 && fundamentalFreq <= 255
            gender = 'Female';
            confidence = 0.9;
        else
            gender = 'Uncertain';
            confidence = 0.5;
        end
        info = 'ok';
    catch
        fundamentalFreq = 0;
        confidence = 0;
        gender = 'Error';
        info = 'error';
    end
end

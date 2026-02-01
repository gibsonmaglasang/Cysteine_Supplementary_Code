function msd = MSD_FFT(r)
%tic
    % MSD calculation using FFT
    % Input:
    %   r: NxD matrix where N is the number of time steps, and D is the dimension of the trajectory
    % Output:
    %   msd: Mean squared displacement as a function of lag time

    [N, ~] = size(r);  % N: number of time steps, D: dimensionality

    % Step 1: Compute squared displacements
    squared_displacements = sum(r.^2,2); % Sum of squares for each time step
    squared_displacements = [squared_displacements; 0]; % Append zero as in Python

    % Step 2: Compute the sum of autocorrelations across all dimensions
   
    S2 = autocorrFFT(r);
    %S2 = autocorr_fft(r);

    % Step 3: Compute the mean squared displacement (MSD)
    Q = 2 * sum(squared_displacements); % Total sum of squared displacements
    S1 = zeros(N, 1);
    %S1(1) = Q;

    for m = 1:N
        Q = Q - squared_displacements(m) - squared_displacements(N-m+1); % Update Q
        S1(m) = Q / (N - m); % Normalize by the number of remaining pairs
    end

    % Final MSD calculation
    msd = S1 - 2 * S2;
    %msd = 0.5*msd;
end

function acf = autocorrFFT(x)
    % Compute the autocorrelation of vector x using FFT
    N = length(x);
    %x = x - mean(x); % Demean the signal
    f_x = fft(x, 2*N); % FFT with zero-padding to 2N
    acf = ifft(abs(f_x).^2); % Inverse FFT of squared magnitude
    NN = repmat(N,N,1) - (0:N-1)';
    acf = real(acf(1:N)) ./ NN; % Normalize and keep first N points
 %toc
end


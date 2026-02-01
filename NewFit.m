function NewFit(msd,species,type,initial_params)
%  Create a fit.
%
%  Data for 'Theoretical' fit:
%      Y Output: msd_bacillus
%  Output:
%      fitresult : a fit object representing the fit.
%      gof : structure with goodness-of fit info.
%
%  See also FIT, CFIT, SFIT.



x_data = 1:length(msd)';
y_data = msd';


# Perform the fitting
[fitted_params, residuals, jacobian, covariance, mse, error_model] = nlinfit(x_data, y_data, @my_model, initial_params);

# Print the fitted parameters
disp('Fitted Parameters:');
disp(fitted_params);

# Generate predicted values
predicted_y = my_model(fitted_params, x_data);

# Plot the results
 hold on
  plot(y_data,'.','Color','black');
  plot(x_data,predicted_y,'Color','red','LineWidth',3);
  title(wraptitle(sprintf(['MSD fitting for %s %s'...
              ' with a = %.0f, b = %.4f, and c = %.0f'],species,type,fitted_params(1),fitted_params(2),fitted_params(3))),'Color',"black",'FontSize',18);
  legend( 'Empirical', 'Theoretical', 'Location', 'NorthEast', 'Interpreter', 'none' );
  xlabel('L','Color',"black",'FontSize',20);
  ylabel( 'MSD', 'Interpreter', 'none','Color',"black",'FontSize',20);
  grid on


endfunction


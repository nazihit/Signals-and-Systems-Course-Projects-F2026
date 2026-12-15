%% Q2-4 : Accuracy of the trained machine on the new (validation) data
% We can't use "clear" here, otherwise TrainedModel is deleted
clc;

diabetesValidation = readtable('diabetes-validation.csv');

X = diabetesValidation(:,1:6);
true_label = table2array(diabetesValidation(:,7));

predicted_label = TrainedModel.predictFcn(X);

correct = sum(predicted_label == true_label);
test_accuracy = correct / length(true_label) * 100

%% Q2-3 : Accuracy of the trained machine on the training data
% We can't use "clear" here, otherwise TrainedModel is deleted
clc;

diabetesTraining = readtable('diabetes-training.csv');

X = diabetesTraining(:,1:6);                          
true_label = table2array(diabetesTraining(:,7));

predicted_label = TrainedModel.predictFcn(X);         

correct = sum(predicted_label == true_label);
training_accuracy = correct / length(true_label) * 100

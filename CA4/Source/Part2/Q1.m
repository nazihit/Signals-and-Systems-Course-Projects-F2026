%% Q2-1 : Loading the data and opening Classification Learner
clc;
clear;
close all;

diabetesTraining = readtable('diabetes-training.csv');
diabetesValidation = readtable('diabetes-validation.csv');

head(diabetesTraining)
classificationLearner

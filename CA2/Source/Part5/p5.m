clc;
close all;
clear;
%% SELECTING THE INPUTS
[file,path]=uigetfile({'*.jpg;*.bmp;*.png;*.tif'},'Choose the IC image');
if isequal(file,0)
    error('No IC image was chosen');
end
ICimage=imread([path,file]);
[file,path]=uigetfile({'*.jpg;*.bmp;*.png;*.tif'},'Choose the PCB image');
if isequal(file,0)
    error('No PCB image was chosen');
end
PCBimage=imread([path,file]);
%% FINDING THE ICs ON THE PCB
boxes=ICrecognition(ICimage,PCBimage);

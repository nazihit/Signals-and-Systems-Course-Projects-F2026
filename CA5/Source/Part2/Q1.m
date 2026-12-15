%% Q1 : Building the Mapset cell
clc;
clear;
close all;

Nch = 32;
Mapset = cell(2,Nch);
Alphabet = ['abcdefghijklmnopqrstuvwxyz' ' .,!;"'];

for i = 1:Nch
    Mapset{1,i} = Alphabet(i);
    Mapset{2,i} = dec2bin(i-1,5);
end
save Mapset Mapset

Mapset(:,1:3)
Mapset(:,27:32)

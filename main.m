% File name           : main.m
% Author              : Gibson Maglasang
% Date last modified  : August 20, 2025
% Description         : This program generates the fluctations of separation
%                       distance of nearest TGT/TGC motif from bacterial and
%                       protist genomes and calculates its corresponding MSD

% Usage               :
%  [occur, msd] = main({'Ecoli_IH5.fasta','Bacillus_PS832.fasta','Staphylococcus_MRSA252.fasta','Enterococcus_EGM183.fasta'},1);


function [occurence,msd] = main(FILE,TYPE)

%%%%%%%%%%%%%%%%%%%%%%%%%% Separation distance fluctuations of TGT/TGC for bacterial or protists species %%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%


for i =  1:numel(FILE)

  if TYPE == 1
    occurence{i} = dna_codons(FILE{i});
    msd{i} = MSD_FFT(occurence{i});
  else
    occurence{i} = chromosome(FILE{i});
    msd{i} = MSD_FFT(occurence{i});
  end
end


%%%%%%%%%%%%%%%%%%%%%%%%%% Plots for Occurence number vs Occurence ditance of bacterial species %%%%%%%%%%%%%%%%%%%%%%%%%%
figure(1)
hold on
subplot(2,2,1)
plot(occurence{1},'-o','Color','black');
xlabel('Occurence number','Color','black','FontSize',20); ylabel('Occurence distance','Color','black','FontSize',20)
title(wraptitle('Occurence distance vs Occurence number of cysteine codons for species 1'),'Color',"black",'FontSize',18)
subplot(2,2,2)
plot(occurence{2},'-o','Color','black');
xlabel('Occurence number','Color','black','FontSize',20); ylabel('Occurence distance','Color','black','FontSize',20)
title(wraptitle('Occurence distance vs Occurence number of cysteine codons for species 2'),'Color',"black",'FontSize',18)
subplot(2,2,3)
plot(occurence{3},'-o','Color','black');
xlabel('Occurence number','Color','black','FontSize',20); ylabel('Occurence distance','Color','black','FontSize',20)
title(wraptitle('Occurence distance vs Occurence number of cysteine codons for species 3'),'Color',"black",'FontSize',18)
subplot(2,2,4)
plot(occurence{4},'-o','Color','black');
xlabel('Occurence number','Color','black','FontSize',20); ylabel('Occurence distance','Color','black','FontSize',20)
title(wraptitle('Occurence distance vs Occurence number of cysteine codons for species 4'),'Color',"black",'FontSize',18)
hold off



%%%%%%%%%%%%%%%%%%%%%%%%%% MSD of separation distance fluctuations of TGT/TGC for four different species of bacteria %%%%%%%%%%%%%%%%%%%%%%%%%%
figure(2)
hold on
subplot(2,2,1)
NewFit(msd{1}(2:5000),'species 1', '(whole genome)', [1820 0.0165 30]);
subplot(2,2,2)
NewFit(msd{2}(2:5000),'species 2', '(whole genome)', [1927 0.0333 49]);
subplot(2,2,3)
NewFit(msd{3}(2:5000),'species 3', '(whole genome)', [2102 0.0016 43]);
subplot(2,2,4)
NewFit(msd{4}(2:5000),'species 4', '(whole genome)', [2306 0.0282 64]);
hold off














































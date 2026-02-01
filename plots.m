function plots(DATA1, DATA2)


figure(1)
for i = 1:numel(DATA1)
  hold on
  subplot(2,2,i)
  plot(DATA1{i},'-o','Color','black');
  xlabel('Occurence number','Color','black','FontSize',20); ylabel('Occurence distance','Color','black','FontSize',20)
  %title(wraptitle('Occurence distance vs Occurence number of cysteine codons for {\it Escherichia coli} str. IH5'),'Color',"black",'FontSize',18)
endfor

figure(2)
for i = 1:numel(DATA2)
  hold on
  subplot(2,2,i)
  NewFit(DATA2{i}(2:5000),'{\it Escherichia coli} strain IH5','(whole genome)',[1820 0.0165 30]);
endfor



% File name     : dna_codons.m
% Date modified : August 25, 2025
% Author        : Gibson T. Maglasang
% Description   : This program outputs separation distances between two nearest
%                 neighbors of TGT/TGC trinucleotides in the entire genome


function d = dna_codons(file)

      % reads the fasta file
      seq = fastaread(file);

      % removes unwanted data in the file e.g. N
      seq{1}.Sequence(seq{1}.Sequence(:) == 'N') = [];

      nuc_group1 = 'TGT'; % first nucleotide group of interest
      nuc_group2 = 'TGC'; % second nucleotide group of interest
      nuc_count = length(nuc_group1); % number of nucleotides in each group

      index = [];
      for i = 1:length(seq{1}.Sequence)-2
         if strcmp(seq{1}.Sequence(i:i+(nuc_count-1)), nuc_group1) || strcmp(seq{1}.Sequence(i:i+(nuc_count-1)), nuc_group2)
            index = [index i];
         end
      end
      d = (index(2:end) - index(1:end-1));
      d = d';
end

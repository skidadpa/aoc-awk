.PHONY: test clean update fullclean

test : expected.txt results.txt reference.txt output.txt
	: COMPARING RESULTS
	diff -s expected.txt results.txt && diff -s reference.txt output.txt

reference.txt : | input.txt
	: GENERATING INITIAL OUTPUT REFERENCE $@
	./one.awk input.txt > $@
	./two.awk input.txt >> $@

PROGRAMS = one.awk two.awk
SAMPLES = sample01.txt sample02.txt sample03.txt sample04.txt sample05.txt \
	  sample06.txt sample07.txt sample08.txt sample09.txt sample10.txt \
	  sample11.txt sample12.txt sample13.txt sample14.txt sample15.txt \
	  sample16.txt sample17.txt

results.txt : $(PROGRAMS) $(SAMPLES) Makefile
	: GENERATING SAMPLE RESULTS $@
	./one.awk sample01.txt > $@
	./one.awk sample02.txt >> $@
	./one.awk sample03.txt >> $@
	./one.awk sample04.txt >> $@
	./one.awk sample05.txt >> $@
	./one.awk sample06.txt >> $@
	./one.awk sample07.txt >> $@
	./one.awk sample08.txt >> $@
	./one.awk sample09.txt >> $@
	./one.awk sample10.txt >> $@
	./two.awk sample01.txt >> $@
	./two.awk sample11.txt >> $@
	./two.awk sample12.txt >> $@
	./two.awk sample13.txt >> $@
	./two.awk sample14.txt >> $@
	./two.awk sample15.txt >> $@
	./two.awk sample16.txt >> $@
	./two.awk sample17.txt >> $@
	cat $@

output.txt : $(PROGRAMS) input.txt Makefile
	: GENERATING TEST RESULTS $@
	./one.awk input.txt > $@
	./two.awk input.txt >> $@
	cat $@

clean:
	$(RM) results.txt output.txt

fullclean: clean
	$(RM) input.txt reference.txt

update: results.txt output.txt
	: UPDATING REFERENCE FILES
	cp results.txt expected.txt
	cp output.txt reference.txt

input.txt :
	: DOWNLOADING TEST INPUT $@
	aocd $(notdir $(patsubst %/,%,$(dir $(CURDIR)))) $(subst day,,$(notdir $(CURDIR))) > $@

.PHONY: AFL, AFLplus, driver, server, grammar, post_library.so, lab2, clean

AFL:
	cd afl; $(MAKE) clean; $(MAKE)
AFLplus:
	cd AFLplusplus; $(MAKE) clean; $(MAKE) distrib
driver:
	cd part2; $(MAKE) clean; $(MAKE) step1
post_library.so:
	cd part2; $(MAKE) clean; $(MAKE) step2
server:
	cd part3/lighttpd-template; ./configbyAFL.sh; $(MAKE)
grammar:
	cd part3/Grammar-Mutator; $(MAKE) clean; $(MAKE) GRAMMAR_FILE=grammars/http.json
lab2:
	$(MAKE) driver;
	$(MAKE) post_library.so;
	$(MAKE) grammar;
	$(MAKE) server;
clean:
	cd part2; $(MAKE) clean;
	cd part3/lighttpd-template; $(MAKE) clean;
	cd part3/Grammar-Mutator; $(MAKE) clean;

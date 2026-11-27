main_notes.pdf:
	typst compile main_notes.typ --pdf-standard ua-1 --deps test.dep --deps-format make

main_notes.html: main_notes.typ
	typst compile main_notes.typ --format html --features html --input html-frames=true

htmls: chapters/chapter_5/section5_2.html chapters/chapter_5/section5_5.html chapters/chapter_6/section6_1.html 
htmls: chapters/chapter_6/section6_2a.html chapters/chapter_6/section6_2b.html chapters/chapter_6/section6_3.html
htmls: chapters/chapter_6/section6_4a.html chapters/chapter_6/section6_4b.html chapters/chapter_6/section6_5.html
htmls: chapters/chapter_7/section7_1a.html chapters/chapter_7/section7_1b.html chapters/chapter_7/section7_2.html
htmls: chapters/chapter_7/section7_3a.html chapters/chapter_7/section7_3b.html chapters/chapter_7/section7_4a.html
htmls: chapters/chapter_7/section7_4b.html chapters/chapter_7/section7_5.html chapters/chapter_7/section7_7.html
htmls: chapters/chapter_8/section8_3.html chapters/chapter_4/section4_4a.html chapters/chapter_4/section4_4b.html
htmls: chapters/chapter_7/section7_8a.html chapters/chapter_7/section7_8b.html chapters/chapter_8/section8_5.html 
htmls: chapters/chapter_11/section11_1a.html chapters/chapter_11/section11_1b.html chapters/chapter_11/section11_2a.html
htmls: chapters/chapter_11/section11_2b.html chapters/chapter_11/section11_3.html chapters/chapter_11/section11_4a.html
htmls: chapters/chapter_11/section11_4b.html chapters/chapter_11/section11_5a.html chapters/chapter_11/section11_5b.html
htmls: chapters/chapter_11/section11_6a.html chapters/chapter_11/section11_6b.html chapters/chapter_11/section11_7.html
htmls: chapters/chapter_11/section11_8.html chapters/chapter_11/section11_9a.html chapters/chapter_11/section11_9b.html
htmls: chapters/chapter_11/section11_10a.html chapters/chapter_11/section11_10b.html chapters/chapter_11/section11_11a.html
htmls: chapters/chapter_10/section10_1.html chapters/chapter_10/section10_2.html chapters/chapter_10/section10_3a.html
htmls: chapters/chapter_10/section10_3b.html

%.html: %.typ
	typst compile $*.typ --format html --features html --root ../.. --input root=../../ --input html-frames=true --input individualchs=true

pdfs: chapters/chapter_5/section5_2.pdf chapters/chapter_5/section5_5.pdf chapters/chapter_6/section6_1.pdf 
pdfs: chapters/chapter_6/section6_2a.pdf chapters/chapter_6/section6_2b.pdf chapters/chapter_6/section6_3.pdf
pdfs: chapters/chapter_6/section6_4a.pdf chapters/chapter_6/section6_4b.pdf chapters/chapter_6/section6_5.pdf
pdfs: chapters/chapter_7/section7_1a.pdf chapters/chapter_7/section7_1b.pdf chapters/chapter_7/section7_2.pdf
pdfs: chapters/chapter_7/section7_3a.pdf  chapters/chapter_7/section7_3b.pdf chapters/chapter_7/section7_4a.pdf 
pdfs: chapters/chapter_7/section7_4b.pdf chapters/chapter_7/section7_5.pdf chapters/chapter_7/section7_7.pdf
pdfs: chapters/chapter_8/section8_3.pdf chapters/chapter_4/section4_4a.pdf chapters/chapter_4/section4_4b.pdf
pdfs: chapters/chapter_7/section7_8a.pdf chapters/chapter_7/section7_8b.pdf chapters/chapter_8/section8_5.pdf
pdfs: chapters/chapter_11/section11_1a.pdf chapters/chapter_11/section11_1b.pdf chapters/chapter_11/section11_2a.pdf 
pdfs: chapters/chapter_11/section11_2b.pdf chapters/chapter_11/section11_3.pdf chapters/chapter_11/section11_4a.pdf 
pdfs: chapters/chapter_11/section11_4b.pdf chapters/chapter_11/section11_5a.pdf chapters/chapter_11/section11_5b.pdf
pdfs: chapters/chapter_11/section11_6a.pdf  chapters/chapter_11/section11_6b.pdf chapters/chapter_11/section11_7.pdf
pdfs: chapters/chapter_11/section11_8.pdf chapters/chapter_11/section11_9a.pdf chapters/chapter_11/section11_9b.pdf
pdfs: chapters/chapter_11/section11_10a.pdf chapters/chapter_11/section11_10b.pdf chapters/chapter_11/section11_11a.pdf
pdfs: chapters/chapter_10/section10_1.pdf chapters/chapter_10/section10_2.pdf chapters/chapter_10/section10_3a.pdf
pdfs: chapters/chapter_10/section10_3b.pdf

%.pdf: %.typ
	typst compile $*.typ --pdf-standard ua-1 --root ../.. --input individualchs=true

clean:
	del /s /q *.html

clean_main: 
	del main_notes.pdf
	del main_notes.html

main_notes: main_notes.html main_notes.pdf

include test.dep

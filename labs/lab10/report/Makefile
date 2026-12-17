SRC = report10.md

all: report10.pdf report10.docx

report10.pdf: $(SRC)
	pandoc $(SRC) -o report10.pdf --pdf-engine=xelatex -V mainfont="Times New Roman"

report10.docx: $(SRC)
	pandoc $(SRC) -o report10.docx

clean:
	rm -f report10.pdf report10.docx

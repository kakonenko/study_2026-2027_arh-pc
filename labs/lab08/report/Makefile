SRC = report8.md

all: report8.pdf report8.docx

report8.pdf: $(SRC)
	pandoc $(SRC) -o report8.pdf --pdf-engine=xelatex -V mainfont="Times New Roman"

report8.docx: $(SRC)
	pandoc $(SRC) -o report8.docx

clean:
	rm -f report8.pdf report8.docx

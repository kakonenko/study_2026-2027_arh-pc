SRC = report9.md

all: report9.pdf report9.docx

report9.pdf: $(SRC)
	pandoc $(SRC) -o report9.pdf --pdf-engine=xelatex -V mainfont="Times New Roman"

report9.docx: $(SRC)
	pandoc $(SRC) -o report9.docx

clean:
	rm -f report9.pdf report9.docx

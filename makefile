README.md: guessinggame.sh
	@echo "# Guessing Game" > README.md
	@echo "" >> README.md
	@date "+Date et heure d execution de make : %Y-%m-%d %H:%M:%S" >> README.md
	@echo "" >> README.md
	@echo "Nombre de lignes dans guessinggame.sh : $$(wc -l < guessinggame.sh)" >> README.md

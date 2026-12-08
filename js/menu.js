// Met en évidence l'onglet affiché
let liens = document.querySelectorAll("#menu a");

for (let i = 0; i < liens.length; i++) {
	liens[i].onclick = function () {
		for (let j = 0; j < liens.length; j++) {
			liens[j].classList.remove("actif");
		}
		this.classList.add("actif");
	};
}

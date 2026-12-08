let formulaire = document.getElementById("quiz");
let resultat = document.getElementById("resultat");

formulaire.onsubmit = function () {
	let questions = document.querySelectorAll(".question");
	let note = 0;
	let liste = document.createElement("ol");

	for (let question of questions) {
		let choix = question.querySelector("input:checked");
		let bonne = question.querySelector("input[value='1']");
		note += Number(choix.value);

		let ligne = document.createElement("li");
		ligne.className = choix === bonne ? "correct" : "faux";
		ligne.textContent = (choix === bonne ? "Juste" : "Faux") + ". Réponse correcte : " + bonne.labels[0].textContent;
		liste.appendChild(ligne);
	}

	resultat.innerHTML = "<h2>Votre note : " + note + " / " + questions.length + "</h2>";
	resultat.appendChild(liste);
	resultat.scrollIntoView();

	return false; // empêche le rechargement de la page
};

// Efface la note quand on recommence
formulaire.onreset = function () {
	resultat.innerHTML = "";
};

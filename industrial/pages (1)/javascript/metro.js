// =====================================================
// BOTÃO ENTRAR
// =====================================================

const btnEntrar = document.getElementById("btnEntrar");

if (btnEntrar) {

    btnEntrar.addEventListener("click", function () {

        window.location.href = "home.html";

    });

}


// =====================================================
// SISTEMA DE ÁUDIO DA HOME
// =====================================================

const telaAudio = document.getElementById("telaAudio");
const btnAudio = document.getElementById("btnAudio");
const musica = document.getElementById("musica");


// Verifica se estamos na Home
if (telaAudio && btnAudio && musica) {

    // Volume
    musica.volume = 0.3;

    // O áudio não fica em loop
    musica.loop = false;


    // =============================================
    // BOTÃO "ENTRAR COM ÁUDIO"
    // =============================================

    btnAudio.addEventListener("click", function () {

        // Toca o áudio
        musica.currentTime = 0;

        musica.play()
            .then(function () {

                console.log("Áudio iniciado!");

            })
            .catch(function (erro) {

                console.error(
                    "Não foi possível tocar o áudio:",
                    erro
                );

            });


        // Remove a tela de blur
        telaAudio.classList.add("sumir");


        // Depois da animação, remove completamente
        setTimeout(function () {

            telaAudio.style.display = "none";

        }, 500);

    });

}
// =====================================================
// AUDIOBOOK
// =====================================================

const btnAudiobook = document.getElementById("btnAudiobook");
const audiobook = document.getElementById("audiobook");

if (btnAudiobook && audiobook) {

    btnAudiobook.addEventListener("click", function () {

        // Ainda sem arquivo de áudio
        if (!audiobook.querySelector("source")) {
            return;
        }

        if (audiobook.paused) {
            audiobook.play();
            btnAudiobook.textContent = "⏸ Pausar";
        } else {
            audiobook.pause();
            btnAudiobook.textContent = "🎧 Ouvir audiobook";
        }

    });

    audiobook.addEventListener("ended", function () {
        btnAudiobook.textContent = "🎧 Ouvir audiobook";
    });

}
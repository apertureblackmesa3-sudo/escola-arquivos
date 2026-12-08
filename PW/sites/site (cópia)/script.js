alert("Scroll down to read the game rules!");

const boardSize = 5; // Grade 5x5
const board = document.getElementById("game-board");
const resetButton = document.getElementById("reset-button");
let grid = [];

// Cria o tabuleiro do jogo
function createBoard() {
    board.innerHTML = ""; // Limpa o tabuleiro
    grid = Array.from({ length: boardSize }, () =>
        Array.from({ length: boardSize }, () => Math.random() > 0.5) // Luzes aleatórias (ligadas/desligadas)
    );

    for (let row = 0; row < boardSize; row++) {
        for (let col = 0; col < boardSize; col++) {
            const cell = document.createElement("div");
            cell.classList.add("cell");
            
            if (!grid[row][col]) {
                cell.classList.add("off"); // Se estiver desligada, adiciona a classe 'off'
            }
            
            cell.dataset.row = row;
            cell.dataset.col = col;
            cell.addEventListener("click", () => toggleLights(row, col));
            board.appendChild(cell);
        }
    }
}

// Alterna a luz clicada e suas vizinhas
function toggleLights(row, col) {
    const directions = [
        [0, 0],  // Célula atual
        [-1, 0], // Cima
        [1, 0],  // Baixo
        [0, -1], // Esquerda
        [0, 1]   // Direita
    ];

    directions.forEach(([dx, dy]) => {
        const newRow = row + dx;
        const newCol = col + dy;

        if (newRow >= 0 && newRow < boardSize && newCol >= 0 && newCol < boardSize) {
            grid[newRow][newCol] = !grid[newRow][newCol];
            const cell = document.querySelector(`[data-row='${newRow}'][data-col='${newCol}']`);
            cell.classList.toggle("off");
        }
    });

    checkWin();
}

// Verifica se o jogador venceu
function checkWin() {
    const allOff = grid.every(row => row.every(light => !light));
    if (allOff) {
        setTimeout(() => alert("Congratulations! You turned off all the lights!"), 100);
    }
}

// Reinicia o jogo
resetButton.addEventListener("click", createBoard);

// Inicializa o tabuleiro ao carregar a página
createBoard();
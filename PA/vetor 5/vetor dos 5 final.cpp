#include <iostream>

using namespace std;

// Função para preencher o vetor com 10 valores informados pelo usuário (Exercício 1)
void preencherVetorInicial(int vetor[], int tamanho) {
    cout << "Digite os 10 valores inteiros para o vetor:\n";
    for (int i = 0; i < tamanho; i++) {
        cout << "Elemento " << i + 1 << ": ";
        cin >> vetor[i];
    }
}

// Função para buscar um valor no vetor (Exercício 2)
void buscarValor(const int vetor[], int tamanho) {
    int valor;
    cout << "Digite um valor para buscar: ";
    cin >> valor;

    bool encontrado = false;
    for (int i = 0; i < tamanho; i++) {
        if (vetor[i] == valor) {
            encontrado = true;
            break;
        }
    }

    if (encontrado) {
        cout << "SAIDA: Valor encontrado no vetor\n";
    } else {
        cout << "SAIDA: Valor nao encontrado no vetor\n";
    }
}

// Função para contar quantos elementos pares existem no vetor (Exercício 3)
void contarPares(const int vetor[], int tamanho) {
    int contador = 0;
    for (int i = 0; i < tamanho; i++) {
        if (vetor[i] % 2 == 0) {
            contador++;
        }
    }
    cout << "SAIDA: Ha " << contador << " elementos pares no vetor\n";
}

// Função para preencher todo o vetor com um único valor informado (Exercício 4)
void preencherComValorUnico(int vetor[], int tamanho) {
    int valor;
    cout << "Digite um valor para preencher todo o vetor: ";
    cin >> valor;

    for (int i = 0; i < tamanho; i++) {
        vetor[i] = valor;
    }

    cout << "SAIDA: ";
    for (int i = 0; i < tamanho; i++) {
        cout << vetor[i] << " ";
    }
    cout << "\n";
}

// Função para exibir o conteúdo atual do vetor (Exercício 5)
void exibirVetor(const int vetor[], int tamanho) {
    cout << "SAIDA do vetor atual: ";
    for (int i = 0; i < tamanho; i++) {
        cout << vetor[i] << " ";
    }
    cout << "\n";
}

int main() {
    const int TAMANHO = 10;
    int vetor[TAMANHO];
    int opcao;

    // 1. O usuário preenche o vetor inicialmente
    preencherVetorInicial(vetor, TAMANHO);

    // Menu interativo
    do {
        cout << "\n=== MENU ===\n";
        cout << "1. Buscar valor no vetor\n";
        cout << "2. Contar elementos pares\n";
        cout << "3. Preencher vetor com um unico valor\n";
        cout << "4. Exibir conteudo do vetor\n";
        cout << "5. Sair\n";
        cout << "Escolha uma opcao (1-5): ";
        cin >> opcao;

        switch (opcao) {
            case 1:
                buscarValor(vetor, TAMANHO);
                break;
            case 2:
                contarPares(vetor, TAMANHO);
                break;
            case 3:
                preencherComValorUnico(vetor, TAMANHO);
                break;
            case 4:
                exibirVetor(vetor, TAMANHO);
                break;
            case 5:
                cout << "Saindo do programa. Ate mais!\n";
                break;
            default:
                cout << "Opcao invalida! Escolha um numero entre 1 e 5.\n";
        }
    } while (opcao != 5);

    return 0;
}
// Exemplo de circuito lógico em linguagem C
// Implementação da função: S = (A AND B) OR (C AND D)

#include <stdio.h>

// Função que implementa a lógica booleana
int esteira(int A, int B, int C, int D) {
    return (A & B) | (C & D);
}

int main() {
    printf("Teste da Esteira de Transporte\n");
    printf("S = (A AND B) OR (C AND D)\n\n");
    
    printf("A | B | C | D | S\n");
    printf("-----------\n");
    
    for (int A = 0; A <= 1; A++) {
        for (int B = 0; B <= 1; B++) {
            for (int C = 0; C <= 1; C++) {
                for (int D = 0; D <= 1; D++) {
                    int S = esteira(A, B, C, D);
                    printf("%d | %d | %d | %d | %d\n", A, B, C, D, S);
                }
            }
        }
    }
    
    return 0;
}

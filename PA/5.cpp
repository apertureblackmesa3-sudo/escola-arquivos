#include <stdio.h>
#include <string.h>
int main()
{
	int v, c, n, e, es;
	printf ("ola");
	char frase[50];
	printf("frase");
	gets(frase);
	for (int a = 0 ; a < strlen (frase); a++ )
	{
		if (frase[a] == 'a' || frase[a] == 'e' || frase[a] == 'i' || frase[a] == 'o' || frase[a] == 'u' ||
    frase[a] == 'A' || frase[a] == 'E' || frase[a] == 'I' || frase[a] == 'O' || frase[a] == 'U') {
     printf("%c - vogal\n", frase[a]);
     v=v+1;
} else {
if (frase[a] == 'b' || frase[a] == 'c' || frase[a] == 'd' || frase[a] == 'f' ||
    frase[a] == 'g' || frase[a] == 'h' || frase[a] == 'j' || frase[a] == 'k' ||
    frase[a] == 'l' || frase[a] == 'm' || frase[a] == 'n' || frase[a] == 'p' ||
    frase[a] == 'q' || frase[a] == 'r' || frase[a] == 's' || frase[a] == 't' ||
    frase[a] == 'v' || frase[a] == 'w' || frase[a] == 'x' || frase[a] == 'y' ||
    frase[a] == 'z' ||
    frase[a] == 'B' || frase[a] == 'C' || frase[a] == 'D' || frase[a] == 'F' ||
    frase[a] == 'G' || frase[a] == 'H' || frase[a] == 'J' || frase[a] == 'K' ||
    frase[a] == 'L' || frase[a] == 'M' || frase[a] == 'N' || frase[a] == 'P' ||
    frase[a] == 'Q' || frase[a] == 'R' || frase[a] == 'S' || frase[a] == 'T' ||
    frase[a] == 'V' || frase[a] == 'W' || frase[a] == 'X' || frase[a] == 'Y' ||
    frase[a] == 'Z') {
    printf("%c - consoante\n", frase[a]);
    c=c+1;
} else {
if (frase[a] == '0' || frase[a] == '1' || frase[a] == '2' || frase[a] == '3' ||
    frase[a] == '4' || frase[a] == '5' || frase[a] == '6' || frase[a] == '7' ||
    frase[a] == '8' || frase[a] == '9') {
    printf("%c - Número:\n", frase[a]);
    n=n+1;
} else {
if (frase[a]== ' '){
    printf("%c - espaco\n", frase[a]);
    e=e+1;
} else {
 printf ("especial");
 es=es+1;
}
 printf("Vogais: %d | Consoantes: %d | Números: %d
Espaços: %d | Caracteres especiais: %d", v, c, n, e, es);
}
}

#include <stdio.h>
#include <string.h>
int main()
{
	int n, i;
	char frase[50];
	printf("frase");
	gets(frase);
	for (int a = 0 ; a < strlen (frase); a++ )
	{
		if (frase[a] >= 'A' && frase[a] <= 'Z') {
			n=n+1;
} else { if (frase[a] >= 'a' && frase[a] <= 'z') {
	i=i+1;}}
}
	printf ("maiusculas:=%d\n minusculas: %d", n, i);	
	} 
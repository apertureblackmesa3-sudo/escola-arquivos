#include<stdio.h>
int media(int n1, int n2, int n3)
{
	int me;
	me=(n1+n2+n3)/3;
	return me;
}
int main()
{
	int na,nb,nc, vf, va;
	printf("digite os tres numero para ter a media deles:");
		scanf("%d", &na);
	    scanf("%d", &nb);
		scanf("%d", &nc);
		vf=media(na, nb, nc);
			printf("media:%d\n", vf);
		vf = media(88, 17, 86);
	        printf("media vu:%d\n", va);
		printf("media p:%d\n", media(na, nb, nc));
	
}
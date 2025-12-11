#include <stdio.h>    
#include <string.h>
#include <stdlib.h>
#define ll long long

int toInt(char* c) {
    return (c[0]-'a') + 26 * (c[1]-'a') + 26 * 26 * (c[2]-'a');
}
ll numPaths[26*26*26];
int* edges[26*26*26];

ll calc(int i) {
    if (numPaths[i]>=0) return numPaths[i];
    numPaths[i] = 0;
    if (!edges[i]) return 0;
    for(int j=1;j<=edges[i][0];j++) numPaths[i] += calc(edges[i][j]); 
    return numPaths[i];
}  

int main() { 
    memset(edges,0,sizeof(edges));
    char s[5];
    int cur;
    while (scanf("%4s",s) > 0) {
        if (s[3]) {
            cur = toInt(s);
            edges[cur] = (int*)malloc(sizeof(int) * 32);
            edges[cur][0] = 0;
        }else {
            edges[cur][++edges[cur][0]] = toInt(s);
        }
    }
    memset(numPaths,255,sizeof(numPaths));
    numPaths[toInt("out")] = 1;
    printf("%lld\n",calc(toInt("you")));    
    return 0;
}

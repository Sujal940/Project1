#include <stdio.h>

int compute_value(int x) {
    return x * 2;
}

int main(void) {
    printf("%d\n", compute_value(21));
    return 0;
}

#include <stdio.h>
#include <stdlib.h>

double calculate_refund(double amount, double rate_percent) {
    return amount * (rate_percent / 100.0);
}

int main(int argc, char *argv[]) {
    double amount = 100.0;
    double rate = 15.0;

    if (argc >= 3) {
        amount = atof(argv[1]);
        rate = atof(argv[2]);
    }

    double refund = calculate_refund(amount, rate);
    printf("%.2f\n", refund);
    return 0;
}

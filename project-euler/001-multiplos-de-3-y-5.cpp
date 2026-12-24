/*
 * Problema 001: Múltiplos de 3 y 5
 * Fuente: https://projecteuler.net/problem=1
 *
 * Idea: generar 1..999 con un rango de C++20, filtrar múltiplos de 3 o 5 y sumarlos.
 * Resultado: 233168
 */
#include <iostream>
#include <ranges>

int main() {
    auto multiplos = std::views::iota(1, 1000)
                   | std::views::filter([](int n) { return n % 3 == 0 || n % 5 == 0; });

    long suma = 0;
    for (int n : multiplos) {
        suma += n;
    }
    std::cout << suma << '\n';
    return 0;
}

#include <iostream>

struct Mixed {
    char a;
    int b;
    char c;
    double d;
    short e;
};

#pragma pack(push, 1)
struct MixedPacked {
    char a;
    int b;
    char c;
    double d;
    short e;
};
#pragma pack(pop)

int main() {
    std::cout << "sizeof(Mixed): " << sizeof(Mixed) << "\n";
    std::cout << "sizeof(MixedPacked): " << sizeof(MixedPacked) << "\n";

    MixedPacked p{'x', 42, 'y', 3.14, 7};
    int* ptr = &p.b;

    std::cout << "Address of p.b: " << ptr << "\n";

    return 0;
}
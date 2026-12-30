#include <algorithm>
#include <chrono>
#include <cstdint>
#include <iostream>
#include <vector>

using Clock = std::chrono::steady_clock;

constexpr std::size_t N = 10'000'000;
constexpr int RUNS = 5;

struct Particle {
    float x, y, z;
    float vx, vy, vz;
    std::uint32_t color;
};

struct ParticlesSoA {
    std::vector<float> x, y, z;
    std::vector<float> vx, vy, vz;
    std::vector<std::uint32_t> color;
};

int main() {
    std::vector<double> aos_times(RUNS), soa_times(RUNS);
    double sink = 0.0;

    {
        std::vector<Particle> aos(N, {1.0f, 2.0f, 3.0f, 0.1f, 0.2f, 0.3f, 42});

        for (int r = 0; r < RUNS; ++r) {
            auto t0 = Clock::now();
            for (std::size_t i = 0; i < N; ++i) {
                aos[i].x += aos[i].vx;
                aos[i].y += aos[i].vy;
                aos[i].z += aos[i].vz;
            }
            auto t1 = Clock::now();
            aos_times[r] = std::chrono::duration<double, std::milli>(t1 - t0).count();
        }
        for (const auto& p : aos) sink += p.x + p.y + p.z;
    }

    {
        ParticlesSoA soa{
            std::vector<float>(N, 1.0f), std::vector<float>(N, 2.0f), std::vector<float>(N, 3.0f),
            std::vector<float>(N, 0.1f), std::vector<float>(N, 0.2f), std::vector<float>(N, 0.3f),
            std::vector<std::uint32_t>(N, 42)
        };

        for (int r = 0; r < RUNS; ++r) {
            auto t0 = Clock::now();
            for (std::size_t i = 0; i < N; ++i) {
                soa.x[i] += soa.vx[i];
                soa.y[i] += soa.vy[i];
                soa.z[i] += soa.vz[i];
            }
            auto t1 = Clock::now();
            soa_times[r] = std::chrono::duration<double, std::milli>(t1 - t0).count();
        }
        for (std::size_t i = 0; i < N; ++i) sink += soa.x[i] + soa.y[i] + soa.z[i];
    }

    std::sort(aos_times.begin(), aos_times.end());
    std::sort(soa_times.begin(), soa_times.end());

    std::cout << "AoS (ms): min = " << aos_times.front()
              << ", median = " << aos_times[RUNS / 2] << "\n";
    std::cout << "SoA (ms): min = " << soa_times.front()
              << ", median = " << soa_times[RUNS / 2] << "\n";
    std::cout << "Speedup (median): " << aos_times[RUNS / 2] / soa_times[RUNS / 2] << "x\n";
    std::cout << "Check: " << sink << "\n";

    return 0;
}
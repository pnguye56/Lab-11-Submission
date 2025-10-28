#include <stdio.h>
#include <sys/mman.h>
#include <fcntl.h>
#include <unistd.h>

#define RADIO_PERIPH_ADDRESS 0x43c00000

// HW register map

#define REG_FAKE_ADC_PINC   0   // 0x00
#define REG_TUNER_PINC      1   // 0x04
#define REG_VOLUME_WORD     2   // 0x08
#define REG_TIMER           3   // 0x0C

// Mapping /dev/mem 
volatile unsigned int * get_a_pointer(unsigned int phys_addr)
{
    int mem_fd = open("/dev/mem", O_RDWR | O_SYNC);
    void *map_base = mmap(0, 4096, PROT_READ | PROT_WRITE,
                          MAP_SHARED, mem_fd, phys_addr);
    volatile unsigned int *radio_base = (volatile unsigned int *)map_base;
    return radio_base;
}

// Writing the DDS phase increment register

void radioTuner_setAdcFreq_Hz(volatile unsigned int* ptrToRadio, float freq_hz)
{
    float pinc = freq_hz * (float)(1<<27) / 125.0e6f;
    *(ptrToRadio + REG_FAKE_ADC_PINC) = (unsigned int)pinc;
}

// Volume Setter
// 0x0000 = mute
void radioTuner_setVolume(volatile unsigned int* ptrToRadio, unsigned int vol_word)
{
    *(ptrToRadio + REG_VOLUME_WORD) = vol_word;
}

void radioTuner_setTunerWord(volatile unsigned int *ptrToRadio, unsigned int word)
{
    *(ptrToRadio + REG_TUNER_PINC) = word;
}

// Play a short melody 
void play_tune(volatile unsigned int *ptrToRadio)
{
    int i;
    float freqs[16] = {
        1760.0,1567.98,1396.91,1318.51,
        1174.66,1318.51,1396.91,1567.98,
        1760.0,0,1760.0,0,
        1760.0,1975.53,2093.0,0
    };
    float durations[16] = {
        1,1,1,1,1,1,1,1,
        .5,0.0001,.5,0.0001,
        1,1,2,0.0001
    };

    for (i = 0; i < 16; i++) {
        radioTuner_setAdcFreq_Hz(ptrToRadio, freqs[i]);
        usleep((int)(durations[i] * 500000));
    }
}

	// Measurements
void print_benchmark(volatile unsigned int *periph_base)
{
    unsigned int start_time = *(periph_base + REG_TIMER);
    unsigned int stop_time  = start_time;

    for (int i = 0; i < 2048; i++) {
        stop_time = *(periph_base + REG_TIMER);
    }

    unsigned int clocks_elapsed = stop_time - start_time;
    printf("Elapsed time in clocks = %u\n", clocks_elapsed);

    unsigned int bytes_transferred = 2048 * 4;

    float seconds = (float)clocks_elapsed / 125.0e6f;

    // Converting throughput to MB/s
    float mbytes_per_sec = (bytes_transferred / seconds) / (1024.0f * 1024.0f);

    printf("Transferred %u bytes of data in %f seconds\n",
           bytes_transferred, seconds);
    printf("Measured Transfer throughput = %f Mbytes/sec\n", mbytes_per_sec);
}

int main()
{
    volatile unsigned int *my_periph = get_a_pointer(RADIO_PERIPH_ADDRESS);

    printf("\n\nLab 10 - Phillip Nguyen\n");

    radioTuner_setVolume(my_periph, 0x00005000);

    radioTuner_setTunerWord(my_periph, 0);

    radioTuner_setAdcFreq_Hz(my_periph, 1000.0f);

    printf("Playing melody...\n");
    play_tune(my_periph);

    printf("Running AXI-Lite throughput benchmark...\n");
    print_benchmark(my_periph);

    return 0;
}

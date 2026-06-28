
void print_string(const char *str, int *pointer, char foreground);


void kernel_main(void) {
    char *video_memory = (char *) 0xB8000;
    int ptr = 0;

    const char *str = "Hello world from Kernel";
    print_string(str, &ptr, 0x02);

    ptr = ((ptr / 80) + 1) * 80;

    const char *str2 = "Wilkommen von Kernel";
     print_string(str2, &ptr, 0x04);
   

     ptr = ((ptr / 80) + 1) * 80;

    const char *str3 = "Loading system ...";
    print_string(str3, &ptr, 0x0E);
    
}

void print_string(const char *str, int *ptr, char foreground) {
     char *video_memory = (char *) 0xB8000;
    
     for(int i = 0; str[i] != '\0'; i++) {
        video_memory[*ptr * 2] = str[i];

        video_memory[*ptr * 2 + 1] = foreground;
        (*ptr)++;
    }
}


// begin nikolib.c v2.7.0
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

// Debugging
/// Set this to 0 to disable all `wtf()` calls
const uint8_t NIKOLIBC_DEBUGGING = 1;
/// Writes a debug message to stdout, stderr, and an optional file
///
/// Set `additional_file` to `NULL` to skip writing
void wtf(const char *message, const char *additional_file) {
    if (NIKOLIBC_DEBUGGING) {
        fprintf(stdout, "\n\x1b[1;33m[debug:stdout@%s] %s\x1b[0m\n", __TIME__, message);
        fprintf(stderr, "\n\x1b[1;33m[debug:stderr@%s] %s\x1b[0m\n", __TIME__, message);

        if (additional_file != NULL) {
            FILE *file = fopen(additional_file, "a");
            fprintf(file, "\n[debug:x@%s] %s\n", __TIME__, message);
            fclose(file);
        }
    }
}


// Internal functions
/// Immediately halts the program with message
void panic(char *message) {
    fprintf(stderr, "\n\x1b[1;31m[nikolib.c@%s:%d] %s\x1b[0m\n", __FILE__, __LINE__, message);
    abort();
}


// LinkedList and Queue
/// A linked list node
typedef struct LinkedListNode_struct {
    void *data;
    struct LinkedListNode_struct *next;
} LinkedListNode;

/// A linked-list-based queue
typedef struct Queue_struct {
    LinkedListNode *start;
    LinkedListNode *end;
    size_t size;
} Queue;

/// Creates a new queue
Queue new_queue() {
    Queue q = {.start = NULL, .end = NULL, .size = 0};
    return q;
}

/// Pushes a void pointer into a queue
void push_queue(Queue *into, void *it) {
    LinkedListNode *new_node = malloc(sizeof(LinkedListNode));
    new_node->data = it;
    new_node->next = NULL;

    if (into->start == NULL) {
        if (into->end != NULL) {
            panic("unexpected state: info->start is NULL but into->end was not NULL");
        }

        into->start = new_node;
        into->end = new_node;
    } else {
        into->end->next = new_node;
        into->end = new_node;
    }

    into->size++;
}

/// Pops a queue, returing its data pointer
void *pop_queue(Queue *from) {
    if (from->start == NULL) {
        panic("attempted to pop empty queue");
    }

    void *to_return = from->start->data;
    LinkedListNode *maybe_new_start = from->start->next;

    free(from->start);

    if (maybe_new_start == NULL) {
        from->start = NULL;
        from->end = NULL;
        from->size = 0;
    } else {
        from->start = maybe_new_start;
        from->size--;
    }

    return to_return;
}


// Helpers

/// Reads a line from a `FILE*`, stripping newlines
/// 1 = Read was successful
/// 0 = End-of-file was reached
uint8_t read_line_stripped(char *buffer, int size, FILE *from) {
    fgets(buffer, size, from);

    if (buffer[0] == '\0') {
        return 0;
    }

    int index = size - 1;
    while (
        buffer[index] == '\n' || buffer[index] == '\r' || buffer[index] == '\0'
    ) {
        buffer[index--] = '\0';

        if (index < 0) {
            panic("read_line_stripped almost wrote out of bounds");
        }
    }

    return 1;
}

// end nikolib.c

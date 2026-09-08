#ifndef __LEXER_H_INCLUDED__
#define __LEXER_H_INCLUDED__

#include <stdbool.h>
#include <stddef.h>

#define IDENTIFIER_MAX_LENGTH 1023
#define STRING_MAX_LENGTH 1023

typedef enum token_t {
    T_EOF,
    T_NEW_LINE,
    T_CHAR,
    T_STRING,
    T_LITERAL,
    T_IDENTIFIER,
    T_LONG,
    T_DOUBLE,
    T_PLUS,
    T_MINUS,
    T_MULT,
    T_DIV,
    T_POW,
    T_OPAREN,
    T_CPAREN,
    T_OBRACKET,
    T_CBRACKET,
    T_ASSIGN,
    T_EQUAL,
    T_NEQUAL,
    T_LESS,
    T_LEQUAL,
    T_GREATER,
    T_GEQUAL,
    T_END,
    T_FUNC,
    T_EXPORT,
    T_IF,
    T_ELSE,
    T_WHILE,
    T_RETURN,
    T_DEREF,
    T_AND,
    T_OR,
    T_SHIFTL,
    T_SHIFTR,
} TokenType;

typedef struct token {
    TokenType type;

    long long_value;
    double double_value;
    char literal_value;
    char char_value;

    char identifier_value[IDENTIFIER_MAX_LENGTH + 1];
    int identifier_size;

    char string_value[STRING_MAX_LENGTH + 1];
    int string_size;

    long indentation;
} Token;

typedef struct reader {
    char *reader;
    long position;
    long size;
    long row;
    long col;

    long indentation;
    long lastIndentation;
    TokenType lastType;
} Reader;

typedef struct lexer {
    const char *path;

    Token token;
    Reader reader;
} Lexer;

#define LEXER_ERROR_PRINT(l, fmt, ...)                                                                                 \
    fprintf(stderr, "[ERROR]: %s:%d:%d => " fmt, l->path, l->reader.row + 1, l->reader.col, ##__VA_ARGS__)

bool lexer_init(Lexer *lexer, const char *path);
void lexer_close(Lexer *lexer);
Reader lexer_save_reader(Lexer *lexer);
void lexer_rewind_reader(Lexer *lexer, Reader reader);
bool lexer_is_eof(Lexer *lexer);
bool lexer_next_token(Lexer *lexer);
void lexer_expect_token(Lexer *lexer, TokenType type);
void lexer_expect_literal(Lexer *lexer, char value);
Token lexer_peek_next_token(Lexer *lexer);

#endif // __LEXER_H_INCLUDED__

#ifndef __LEXER_H_IMP__
#define __LEXER_H_IMP__

#include "utils/file.h"
#include <assert.h>
#include <ctype.h>
#include <errno.h>
#include <execinfo.h>
#include <stdbool.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#define get_char(l) (l->reader.reader[l->reader.position])
#define is_eof(l)                                                                                                      \
    ((!l->reader.reader || l->reader.position >= l->reader.size || l->reader.position >= 0 && get_char(l) == 0))
#define is_identifier_char(c) (isalnum(c) || (c) == '_')

#define char_to_int(c) ((c) - '0')

bool lexer_is_eof(Lexer *lexer) { return is_eof(lexer); }

char lexer_peek_next_char(Lexer *lexer);
char *_lexer_token_type_str(TokenType type);

bool lexer_init(Lexer *lexer, const char *path) {
    memset(lexer, 0, sizeof(*lexer));

    lexer->path = path;
    lexer->reader.reader = file_read(path, &lexer->reader.size);
    lexer->reader.position = -1;

    if (!lexer->reader.reader || lexer->reader.size <= 0) {
        LEXER_ERROR_PRINT(lexer, "Failed to read %s: %s\n", path, strerror(errno));
        return false;
    }

    return true;
}

void lexer_close(Lexer *lexer) { free((void *)lexer->reader.reader); }

Reader lexer_save_reader(Lexer *lexer) { return lexer->reader; }
void lexer_rewind_reader(Lexer *lexer, Reader reader) {
    lexer->reader = reader;
    lexer->token.type = reader.lastType;
    lexer->token.indentation = reader.lastIndentation;
}

static char next_char(Lexer *lexer) {
    if (lexer->reader.position >= 0 && get_char(lexer) == '\n') {
        lexer->reader.row++;
        lexer->reader.col = 0;
        lexer->reader.indentation = 0;
    }
    lexer->reader.col++;
    lexer->reader.position++;
    if (is_eof(lexer)) {
        return 0;
    }
    char c = get_char(lexer);
    if (c == '\t') {
        lexer->reader.indentation++;
    }
    return get_char(lexer);
}

static bool skip_space(Lexer *lexer) {
    while (!is_eof(lexer) && isspace(get_char(lexer))) {
        if (get_char(lexer) == '\n') {
            return true;
        }
        next_char(lexer);
    }
    return !is_eof(lexer);
}

static bool parse_char(Lexer *lexer) {
    next_char(lexer);
    if (is_eof(lexer)) {
        LEXER_ERROR_PRINT(lexer, "Expected a character but got EOF\n");
        return false;
    }

    lexer->token.type = T_CHAR;
    lexer->token.char_value = get_char(lexer);

    next_char(lexer);
    if (is_eof(lexer)) {
        LEXER_ERROR_PRINT(lexer, "Expected a ' character but got EOF\n");
        return false;
    }
    if (get_char(lexer) == 'n') {
        lexer->token.char_value = '\n';
        return true;
    }
    if (get_char(lexer) != '\'') {
        LEXER_ERROR_PRINT(lexer, "Expected a ' character but got %c\n", get_char(lexer));
        return false;
    }
    return true;
}

static bool parse_string(Lexer *lexer) {
    lexer->token.type = T_STRING;
    lexer->token.string_size = 0;

    while (1) {
        char value = next_char(lexer);
        if (is_eof(lexer)) {
            LEXER_ERROR_PRINT(lexer, "Expected \" closing string but got EOF\n");
            return false;
        }
        if (value == '"') {
            break;
        }
        char scaped_value = value;

        if (value == '\\') {
            if (lexer_peek_next_char(lexer) == 'n') {
                next_char(lexer);
                value = '\n';
            }
        }

        if (lexer->token.string_size + 1 > STRING_MAX_LENGTH) {
            LEXER_ERROR_PRINT(lexer, "String size cant be greater than %d characters\n", STRING_MAX_LENGTH - 1);
            return false;
        }
        lexer->token.string_value[lexer->token.string_size++] = value;
    }

    lexer->token.string_value[lexer->token.string_size] = '\0';
    return true;
}

static bool parse_literal(Lexer *lexer) {
    lexer->token.literal_value = get_char(lexer);
    lexer->token.type = T_LITERAL;

    switch (get_char(lexer)) {
    case '+':
        lexer->token.type = T_PLUS;
        break;
    case '-':
        lexer->token.type = T_MINUS;
        break;
    case '*':
        lexer->token.type = T_MULT;

        if (lexer_peek_next_char(lexer) == '*') {
            lexer_next_token(lexer);
            lexer->token.type = T_POW;
        }
        break;
    case '/':
        lexer->token.type = T_DIV;
        break;
    case '{':
        lexer->token.type = T_OBRACKET;
        break;
    case '}':
        lexer->token.type = T_CBRACKET;
        break;
    case '(':
        lexer->token.type = T_OPAREN;
        break;
    case ')':
        lexer->token.type = T_CPAREN;
        break;
    case '=': {
        lexer->token.type = T_ASSIGN;
        if (lexer_peek_next_char(lexer) == '=') {
            lexer->token.type = T_EQUAL;
            next_char(lexer);
        }
        break;
    }
    case '!': {
        if (lexer_peek_next_char(lexer) == '=') {
            lexer->token.type = T_NEQUAL;
            next_char(lexer);
        }
        break;
    }
    case '<': {
        lexer->token.type = T_LESS;
        switch (lexer_peek_next_char(lexer)) {
        case '=':
            lexer->token.type = T_LEQUAL;
            next_char(lexer);
            break;
        case '<':
            lexer->token.type = T_SHIFTL;
            next_char(lexer);
            break;
        }
        break;
    }
    case '>': {
        lexer->token.type = T_GREATER;
        switch (lexer_peek_next_char(lexer)) {
        case '=':
            lexer->token.type = T_GEQUAL;
            next_char(lexer);
            break;
        case '>':
            lexer->token.type = T_SHIFTR;
            next_char(lexer);
            break;
        }
        break;
    }
    }
    return true;
}

static bool parse_identifier(Lexer *lexer) {
    lexer->token.identifier_size = 0;
    lexer->token.identifier_value[lexer->token.identifier_size++] = get_char(lexer);

    while (1) {
        Reader r = lexer_save_reader(lexer);

        next_char(lexer);
        if (is_eof(lexer) || !is_identifier_char(get_char(lexer))) {
            lexer_rewind_reader(lexer, r);
            break;
        }

        if (lexer->token.identifier_size + 1 > IDENTIFIER_MAX_LENGTH) {
            fprintf(stderr, "[LEXER]: %s:%d:%d => Unexpected identifier size too large\n", lexer->path,
                    lexer->reader.row, lexer->reader.col);
            return false;
        }
        lexer->token.identifier_value[lexer->token.identifier_size++] = get_char(lexer);
    }

    lexer->token.type = T_IDENTIFIER;
    lexer->token.identifier_value[lexer->token.identifier_size] = 0;

    char *id = lexer->token.identifier_value;
    if (strcmp(id, "func") == 0) {
        lexer->token.type = T_FUNC;
    } else if (strcmp(id, "se") == 0) {
        lexer->token.type = T_IF;
    } else if (strcmp(id, "senao") == 0) {
        lexer->token.type = T_ELSE;
    } else if (strcmp(id, "enquanto") == 0) {
        lexer->token.type = T_WHILE;
    } else if (strcmp(id, "retorne") == 0) {
        lexer->token.type = T_RETURN;
    } else if (strcmp(id, "e") == 0) {
        lexer->token.type = T_AND;
    } else if (strcmp(id, "ou") == 0) {
        lexer->token.type = T_OR;
    } else if (strcmp(id, "exporte") == 0) {
        lexer->token.type = T_EXPORT;
    }

    return true;
}

static bool parse_number(Lexer *lexer, int factor) {
    char *start = &lexer->reader.reader[lexer->reader.position];
    bool isDouble = false;

    while (1) {
        Reader r = lexer_save_reader(lexer);
        next_char(lexer);

        if (!is_eof(lexer) && !isDouble && get_char(lexer) == '.') {
            isDouble = true;
            continue;
        }

        if (is_eof(lexer) || !isdigit(get_char(lexer))) {
            lexer_rewind_reader(lexer, r);
            break;
        }
    }

    if (isDouble) {
        lexer->token.type = T_DOUBLE;
        lexer->token.double_value = factor * strtod(start, NULL);
        return true;
    }
    lexer->token.type = T_LONG;
    lexer->token.long_value = factor * strtol(start, NULL, 10);
    return true;
}

bool lexer_next_token(Lexer *lexer) {
    lexer->reader.lastType = lexer->token.type;
    lexer->reader.lastIndentation = lexer->token.indentation;

    lexer->token.type = T_EOF;

    next_char(lexer);

    if (is_eof(lexer)) return false;

    if (!skip_space(lexer)) return false;

    if (get_char(lexer) == '\n') {
        lexer->token.type = T_NEW_LINE;
        return true;
    }

    if (lexer->reader.lastType == T_NEW_LINE) {
        lexer->token.indentation = lexer->reader.indentation;
        printf("IND => %d\n", lexer->token.indentation);
        if (lexer->token.indentation < lexer->reader.lastIndentation) {
            printf("  END\n", lexer->token.indentation);
            lexer->token.type = T_END;
            return true;
        }
    }

    if (isdigit(get_char(lexer))) {
        return parse_number(lexer, 1);
    }
    if (is_identifier_char(get_char(lexer))) {
        return parse_identifier(lexer);
    }
    if (get_char(lexer) == '\'') {
        return parse_char(lexer);
    }
    if (get_char(lexer) == '"') {
        return parse_string(lexer);
    }
    return parse_literal(lexer);
}

void printerr_stacktrace() {
    void *buffer[100];

    int nptrs = backtrace(buffer, 100);
    char **strings = backtrace_symbols(buffer, nptrs);
    if (strings == NULL) {
        return;
    }
    for (size_t j = 0; j < nptrs; j++)
        fprintf(stderr, "%s\n", strings[j]);

    free(strings);
}

void lexer_expect_token_or_eof(Lexer *lexer, TokenType type) {
    if (!lexer_next_token(lexer)) {
        return;
    }
    if (lexer->token.type != type) {
        LEXER_ERROR_PRINT(lexer, "Expected token %s or eof but got token %d\n", _lexer_token_type_str(type),
                          lexer->token.type);
        printerr_stacktrace();
        assert(0 && "expected token");
    }
}

void lexer_expect_token(Lexer *lexer, TokenType type) {
    if (!lexer_next_token(lexer) || lexer->token.type != type) {
        LEXER_ERROR_PRINT(lexer, "Expected token %s but got token %s\n", _lexer_token_type_str(type),
                          _lexer_token_type_str(lexer->token.type));
        printerr_stacktrace();
        assert(0 && "expected token");
    }
}

void lexer_expect_literal(Lexer *lexer, char value) {
    lexer_expect_token(lexer, T_LITERAL);
    if (lexer->token.literal_value != value) {
        LEXER_ERROR_PRINT(lexer, "Expected literal %c but got literal %c\n", value, lexer->token.literal_value);
        printerr_stacktrace();
        assert(0 && "expected token");
    }
}

char lexer_peek_next_char(Lexer *lexer) {
    Reader r = lexer_save_reader(lexer);
    char value = next_char(lexer);
    lexer_rewind_reader(lexer, r);
    return value;
}

Token lexer_peek_next_token(Lexer *lexer) {
    Reader r = lexer_save_reader(lexer);
    Token t = lexer->token;
    lexer_next_token(lexer);
    Token next_token = lexer->token;
    lexer->token = t;
    lexer_rewind_reader(lexer, r);
    return next_token;
}

char *_lexer_token_type_str(TokenType type) {
    switch (type) {
    case T_EOF:
        return "EOF";
    case T_NEW_LINE:
        return "NEW_LINE";
    case T_CHAR:
        return "CHAR";
    case T_STRING:
        return "STRING";
    case T_LITERAL:
        return "LITERAL";
    case T_IDENTIFIER:
        return "IDENTIFIER";
    case T_LONG:
        return "LONG";
    case T_DOUBLE:
        return "DOUBLE";
    case T_PLUS:
        return "PLUS";
    case T_MINUS:
        return "MINUS";
    case T_MULT:
        return "MULT";
    case T_DIV:
        return "DIV";
    case T_POW:
        return "POW";
    case T_OPAREN:
        return "OPAREN";
    case T_CPAREN:
        return "CPAREN";
    case T_OBRACKET:
        return "OBRACKET";
    case T_CBRACKET:
        return "CBRACKET";
    case T_ASSIGN:
        return "ASSIGN";
    case T_EQUAL:
        return "EQUAL";
    case T_NEQUAL:
        return "NEQUAL";
    case T_LESS:
        return "LESS";
    case T_LEQUAL:
        return "LEQUAL";
    case T_GREATER:
        return "GREATER";
    case T_GEQUAL:
        return "GEQUAL";
    case T_END:
        return "END";
    case T_FUNC:
        return "FUNC";
    case T_EXPORT:
        return "EXPORT";
    case T_IF:
        return "IF";
    case T_ELSE:
        return "ELSE";
    case T_WHILE:
        return "WHILE";
    case T_RETURN:
        return "RETURN";
    case T_DEREF:
        return "DEREF";
    case T_AND:
        return "AND";
    case T_OR:
        return "OR";
    case T_SHIFTL:
        return "SHIFTL";
    case T_SHIFTR:
        return "SHIFTR";
    default:
        fprintf(stderr, "Not implemented type: %d\n", type);
        assert(0 && "not implemented");
    }
}

#endif //__LEXER_H_IMP__
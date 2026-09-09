## PyPT

### Exemplos

- Fibonacci
```rust
func fibonacci(n):
	a = 0
	b = 1
	tmp = 0

	escrevaf("%d ", b)

	i = 0
	enquanto i < n:
		tmp = a + b
		a = b
		b = tmp
		i = i+1
		escrevaf("%d ", b)
 

	escreva("\n")



escreval("Sequencia de fibonacci de 20 elementos")
fibonacci(20)
```

- Fatorial
```rust
func fatorial(n):
	resultado = 1
	i = 1
	enquanto i <= n:
		resultado = resultado * i
		i = i+1
	

	retorne resultado

escrevaf("Fatorial de 5 é %d\n", fatorial(5))
```
- [Rule110](examples/rule110.pypt)
- [Raylib](examples/raylib/README.md)

### TODO

- [-] - Variaveis
  - [x] - Inteiro 64bits
  - [] - Inteiro 32bits
  - [] - Inteiro 16bits
  - [] - Inteiro 8bits
  - [] - Float 64bits
  - [] - Float 32bits
- [-] - Condicional
  - [x] - If
  - [x] - Else
  - [] - Else if
- [x] - Repetição
  - [x] - While
  - [] - For
- [x] - Funções
- [x] - Operadores lógicos
- [-] - Arrays
  - [x] - Arrays de 64bits
    - [x] - Alocação na stack
    - [x] - Acesso em indice
    - [x] - Atribuição em indice
  - [-] - Arrays de 32bits
  - [-] - Arrays de 16bits
  - [x] - Arrays de 8bits
- [x] - Ponteiros
  - [x] - Dereferenciamento
- [-] - Strings
  - [x] - Strings fixas
  - [] - Strings modificaveis (depende de suporte a arrays de 1 byte)
- [] - Comentários
- [x] - Link com a GLIBC
- [] - Construção de uma biblioteca padrão
  - [] - IO
    - [x] - escreva(a, b, ...) / print()
    - [] - leia()
- [] - Melhorias
  - [] - Se assemelhar a sintaxe do python
    - [x] - Remover necessidade de colocar 'fim' no final dos blocos
    - [] - Adicionar : no senao
  - [] - Mensagens de erro com arquivo, linha e coluna
  - [] - Traduzir enums
  - [] - Resetar stack na repetição/saida do while
- [] - Otimização
  - [] - Otimizar escolha de registrador
  - [] - Pré calcular expressões em tempo de compilação
  - [] - ...

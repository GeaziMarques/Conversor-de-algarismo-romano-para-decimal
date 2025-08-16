algoritmo "Conversor de algarismo romano para decimal"
var
   romano: caractere
   decimal, contador, valor, outrovalor : inteiro
funcao valorR(letra: caractere): inteiro
var
   letramaiusc: caractere
   retornoint: inteiro
inicio
      letramaiusc <- maiusc(letra)
      Escolha letramaiusc
              caso "I"
                   retornoint <- 1
              caso "V"
                   retornoint <- 5
              caso "X"
                   retornoint <- 10
              caso "L"
                   retornoint <- 50
              caso "C"
                   retornoint <- 100
              caso "D"
                   retornoint <- 500
              caso "M"
                   retornoint <- 1000
              outrocaso
                   retornoint <- 0
      Fimescolha
      Retorne retornoint
Fimfuncao
inicio
      Escreva("Digite um número romano que deseja converter para decimal: ")
      Leia(romano)
      decimal <- 0
      contador <- 1
      Enquanto (contador <= compr(romano)) Faca
               valor <- valorR (copia(romano, contador, 1))
      Se (contador + 1 <= compr(romano)) Entao
         outrovalor <- valorR (copia(romano, contador + 1, 1))
         Se ( valor < outrovalor) Entao
            decimal <- decimal - valor
         Senao
            decimal <- decimal + valor
         Fimse
      senao
           decimal <- decimal + valor
      Fimse
         contador <-  contador + 1
      Fimenquanto
      Escreva("O número decimal é: ", decimal)
      

fimalgoritmo
# u ovoj verziji polazim od pretpostavke da korisnik funkciji prosleđuje odgovarajuću vrednost n.
# dakle, nisam dodao proveru da li je n zaista ceo broj veći ili jednak 1.
# funkcija radi za predviđene ulaze, ali ne kontroliše sve nepravilne ulaze.

fizzbuzz <- function(n) {
  rezultat <- character(n)
  
  for (i in 1:n) {
    if (i %% 3 == 0 & i %% 5 == 0) {
      rezultat[i] <- "FizzBuzz"
    } else if (i %% 3 == 0) {
      rezultat[i] <- "Fizz"
    } else if (i %% 5 == 0) {
      rezultat[i] <- "Buzz"
    } else {
      rezultat[i] <- as.character(i)
    }
  }
  
  return(rezultat)
}
fizzbuzz(15)

# Druga verzija: dodata je provera tipa, duzine i vrednosti argumenta n.

fizzbuzz <- function(n) {
  
  if (!is.integer(n) || length(n) != 1 || is.na(n) || n < 1) {
    stop("n mora biti jedan integer broj veci ili jednak 1")
  }
  
  rezultat <- character(n)
  
  for (i in 1:n) {
    if (i %% 3 == 0 & i %% 5 == 0) {
      rezultat[i] <- "FizzBuzz"
    } else if (i %% 3 == 0) {
      rezultat[i] <- "Fizz"
    } else if (i %% 5 == 0) {
      rezultat[i] <- "Buzz"
    } else {
      rezultat[i] <- as.character(i)
    }
  }
  
  return(rezultat)
}

fizzbuzz(2.5)
fizzbuzz(20L)
fizzbuzz(30L)
fizzbuzz(-10)
fizzbuzz(1L)

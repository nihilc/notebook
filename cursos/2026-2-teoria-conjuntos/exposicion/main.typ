// ========================================================================================
// Packages
// ========================================================================================

#import "template.typ": *
#show: slides.with(
  title: "Construccion de numeros racionales",
  subtitle: "Teoria de Conjuntos",
  author: (
    "Xiomara Dibbeth Romero González",
    "Angelica Milena Verano Espitia",
    "Jose Miguel López Muñoz",
    "Christian Mauricio Cardenas Baron",
  ),
  lang: "es",
  scale: 1.25,
)

#import "@preview/theorion:0.6.0": *
#import cosmos.simple: *
#show: show-theorion
#set-inherited-levels(0)
#set-qed-symbol([#math.qed])

#import "@preview/fitchcraft:1.0.1": assume, close, open, proof as fitchproof
#let fproof(..args) = fitchproof(..args,  assumption-mode: "dynamic-single", framing: (length: 1.75em))


// ========================================================================================
// SHORTHANDS
// ========================================================================================

#let rel = $tilde.eq$
#let uplus = $union.plus$

// ========================================================================================
// CONTENIDO
// ========================================================================================

= Construcción de números racionales

Sea 
$ B= ZZ times ZZ^* = { (m,n) | m,n in ZZ and n!=0 } $
Defina en $B$ las dos operaciones 
$
&(m,n) uplus (p,q) = (m q + n p, n q) \
&(m,n) times.o (p,q) = (m p, n q)
$
Considere en $B$ la relación 
$ (m,n) rel (p,q) <==> m q = n p $


#pagebreak()
#proposition(number: 7)[
  Las dos operaciones anteriores ($uplus$ y $times.o$) son conmutativas y asociativas
]
#proof[
  Sean $(m,n),(p,q),(r,s) in B$
  #grid(columns: (1fr, 1fr), row-gutter: 1em)[
    Conmutativa $uplus$
    #fproof((
      $(m,n) uplus (p,q)$,
      assume,
      ($(m q + n p, n q)$, [Definición $uplus$]),
      ($(n p + m q, n q)$, [Conmutativa suma en $ZZ$]),
      ($(p n + q m, q n)$, [Conmutativa producto in $ZZ$]),
      ($(p,q) uplus (m,n)$, [Definición $uplus$]),
    ))
  ][
    Conmutativa $times.o$
    #fproof((
      $(m,n) times.o (p,q)$,
      assume,
      ($(m p, n q)$, [Definición $times.o$]),
      ($(p m, q n)$, [Conmutativa producto en $ZZ$]),
      ($(p,q) times.o (m,n)$, [Definición $times.o$]),
    ))
    #v(9em)
  ][
    Asociativa $uplus$
    #set par(leading: 0.2em)
    #fitchproof(framing: (length: 2.25em), (
      $(m,n) uplus ((p,q) uplus (r,s))$,
      assume,
      ($(m,n) uplus (p s + q r, q s)$,       text(0.9em)[Definición $uplus$]),
      ($(m(q s) + n(p s + q r), n(q s))$,    text(0.9em)[Definición $uplus$]),
      ($(m(q s) + n(p s) + n(q r), n(q s))$, text(0.9em)[Distributiva \ producto en $ZZ$]),
      ($((m q)s + (n p)s + (n q)r, (n q)s)$, text(0.9em)[Asociativa \ producto en $ZZ$]),
      ($((m q + n p)s + (n q)r, (n q)s)$,    text(0.9em)[Distributiva \ producto en $ZZ$]),
      ($(m q + n p, n q) uplus (r,s)$,       text(0.9em)[Definición $uplus$]),
      ($((m,n) uplus (p,q)) uplus (r,s)$,    text(0.9em)[Definición $uplus$]),
    ))
  ][
    Asociativa $times.o$
    #set par(leading: 0.2em)
    #fitchproof(framing: (length: 2.25em), (
      $(m,n) times.o ((p,q) times.o (r,s))$,
      assume,
      ($(m,n) times.o (p r,q s)$,             text(0.9em)[Definición $times.o$]),
      ($(m(p r),n(q s))$,                     text(0.9em)[Definición $times.o$]),
      ($((m p)r,(n q)s)$,                     text(0.9em)[Asociativa \ producto en $ZZ$]),
      ($(m p, n q) times.o (r,s)$,            text(0.9em)[Definición $times.o$]),
      ($((m,n) times.o (p,q)) times.o (r,s)$, text(0.9em)[Definición $times.o$]),
    ))
  ]
  Por tanto $uplus$ y $times.o$ son conmutativas y asociativas
]



// =====================================================================================================
// OPCION 1
// =====================================================================================================
/*

#pagebreak()
#proposition(number: 8)[
  La relación $rel$ es de equivalencia en $B$
]
#proof[
  Sean $(m,n),(p,q),(r,s) in B$, donde $B = ZZ times ZZ^*$, lo que significa que $m, n, p, q, r, s in ZZ$ y los denominadores son distintos de cero: $n != 0$, $q != 0$, $s != 0$. 
  
  #enum[
    #v(0.8em)
    *Propiedad reflexiva:*
     $forall (m, n) in B, quad (m, n) rel (m, n)$.

    #table(
      columns: (auto, 1fr),
      inset: 5pt,
      stroke: none,
      [1) $m, n in ZZ$], [Por definición del conjunto $B = ZZ times ZZ^*$.],
      [2) $m n = n m$], [Por propiedad conmutativa de la multiplicación en $ZZ$.],
      [3) $therefore (m, n) rel (m, n)$], [Por la definición de la relación $rel$.],
    )
  ][
    #v(0.8em)
    *Propiedad simétrica:*
     $forall (m, n), (p, q) in B, quad (m, n) rel (p, q) -> (p, q) rel (m, n)$.

    #table(
      columns: (auto, 1fr),
      inset: 5pt,
      stroke: none,
      [1) $(m, n) rel (p, q)$], [Por hipótesis.],
      [2) $m q = n p$], [Por la definición de la relación $rel$.],
      [3) $n p = m q$], [Por propiedad simétrica de la igualdad en $ZZ$.],
      [4) $p n = q m$], [Por propiedad conmutativa de la multiplicación en $ZZ$.],
      [5) $therefore (p, q) rel (m, n)$], [Por la definición de la relación $rel$.],
    )
  ][
    #v(0.8em)
    *Propiedad transitiva:*
    $forall (m, n), (p, q), (r, s) in B, quad [(m, n) rel (p, q) and (p, q) rel (r, s)] -> (m, n) rel (r, s)$.

    Para esta demostración se evalúan dos casos posibles para el valor de $p$.
    #v(0.8em)
    *Caso A: Cuando $p != 0$*

    #table(
      columns: (auto, 1fr),
      inset: 5pt,
      stroke: none,
      [1) $(m, n) rel (p, q) and (p, q) rel (r, s)$], [Por hipótesis.],
      [2) $m q = n p and p s = q r$], [Por definición de la relación $rel$.],
      [3) $(m q)(p s) = (n p)(q r)$, es decir, $m q p s = n p q r$], [Multiplicando ambas ecuaciones miembro a miembro.],
      [4) $(p q)(m s) = (p q)(n r)$], [Reordenando por conmutatividad y asociatividad en $ZZ$.],
      [5) $p q != 0$], [Como $p != 0$ y $q != 0$ (en $ZZ^*$), su producto no es cero.],
      [6) $m s = n r$], [Aplicando la ley de cancelación para $p q$.],
      [7) $therefore (m, n) rel (r, s)$], [Por la definición de la relación $rel$.],
    )
  
    #v(0.8em)
    #strong[Caso B: Si $p = 0$]

    #table(
      columns: (auto, 1fr),
      inset: 5pt,
      stroke: none,
      [1\) $(m, n) rel (p, q) and (p, q) rel (r, s)$], [Por hipótesis.],
      [2\) $m q = n p and p s = q r$], [Por definición de la relación $rel$ aplicada a (1).],
      [3\) $p = 0$], [Suposición del Caso B.],
      [4\) $m q = n (0) and (0) s = q r$], [Sustituyendo $p = 0$ (paso 3) en las ecuaciones de (2).],
      [5\) $m q = 0 and q r = 0$], [Propiedad absorbente del cero en $ZZ$ ($a dot 0 = 0$) y simetría de la igualdad.],
      [6\) $q != 0$], [Porque $(p, q) in ZZ times ZZ^*$, por lo que $q in ZZ^*$.],
      [7\) $m = 0 and r = 0$], [Si $m q = 0$ y $q != 0$, entonces $m = 0$; análogamente, si $q r = 0$ y $q != 0$, entonces $r = 0$.],
      [8\) $m s = (0) s = 0 and n r = n (0) = 0$], [Sustituyendo $m = 0$ y $r = 0$ (paso 7) y aplicando propiedad absorbente del cero en $ZZ$.],
      [9\) $m s = n r$], [Por transitividad de la igualdad en $ZZ$ (ambos productos son iguales a $0$).],
      [10\) $therefore (m, n) rel (r, s)$], [Por definición de la relación $rel$ aplicada a (9).],
    )
    
    #v(0.8em)
    Como la relación cumple con las propiedades reflexiva, simétrica y transitiva en ambos casos, queda demostrado que $rel$ es una relación de equivalencia en $B$.
  ]
]
*/

// =====================================================================================================
// OPCION 2
// =====================================================================================================

#pagebreak()
#proposition(number: 8)[
  La relación $rel$ es de equivalencia en $B$
]
#proof[
  Sean $(m,n),(p,q),(r,s) in B$
  #set enum(numbering: n => strong(numbering("1.", n)))
  #grid(
    columns: (1fr, 1fr),
    row-gutter: 7em,
    [
      1. *Reflexividad* 
      #set par(leading: 0.2em)
      #fitchproof(framing: (length: 2em), (
        ($m = m$,           [Reflexividad igualdad]),
        ($m n = m n$,       [Compatibilidad producto \ e igualdad en $ZZ$]),
        ($m n = n m$,       [Conmutativa producto en $ZZ$]),
        ($(m,n) rel (m,n)$, [Definición $rel$]),
      ))
    ],
    [
      2. *Simetría* 
      #fitchproof(framing: (length: 2em), (
        $(m,n) rel (p,q)$,
        assume,
        ($m q = n p$,       [Definición $rel$]),
        ($n p = m q$,       [Simetría igualdad]),
        ($p n = q m$,       [Conmutativa producto en $ZZ$]),
        ($(p,q) rel (m,n)$, [Definición $rel$]),
      ))
    ],
    grid.cell(colspan: 2)[
      3. *Transitiva* 
      #fitchproof(framing: (length: 2em), (
        $(m,n) rel (p,q) and (p,q) rel (r,s)$,
        assume,
        ($(m,n) rel (p,q)$, [Eliminación $and$ en 1]),
        ($(p,q) rel (r,s)$, [Eliminación $and$ en 1]),
        ($m q = n p$, [Definición $rel$ en 2]),
        ($p s = q r$, [Definición $rel$ en 3]),
        ($(m q)(p s) = (n p)(q r)$, [Compatibilidad producto e igualdad en $ZZ$, con 4,5]),
        ($(m s)(p q) = (n r)(p q)$, [Asociativa y Conmutativa producto en $ZZ$]),
        ($p != 0 or p = 0$, [Tercero excluido $(p in ZZ)$]),
        ($q!=0$, [$q in ZZ^*$]),
        open,
        ($p!=0$, [Suposición]), 
        assume,
        ($p q != 0$, [Producto de no nulos en $ZZ$, con 8 y 9]),
        ($m s = n r$, [Cancelación producto en $ZZ$ para $p q$ en 7]),
        ($(m,n) rel (r,s)$, [Definición $rel$ en 12]),
        close,
        open,
        ($p=0$, [Suposición]), 
        assume,
        ($m q = n(0)$, [Sustituyendo $p=0$ de 13 en 4]),
        ($m q = 0$, [Elemento absorbente producto en $ZZ$]),
        ($m = 0$, [Producto nulo en $ZZ$ ($a dot b = 0 --> a=0 or b=0$) en 9 y 15]),
        ($m s=0$, [Elemento absorbente producto en $ZZ$]),
        ($(0) s = q r$, [Sustituyendo $p=0$ en 5]),
        ($0 = q r$, [Elemento absorbente producto en $ZZ$]),
        ($0 = r$, [Producto nulo en $ZZ$ ($a dot b = 0 --> a=0 or b=0$) en 9 y 20]),
        ($0 = n r$, [Elemento absorbente producto en $ZZ$]),
        ($m s = n r$, [Transitividad igualdad con 18 y 22]),
        ($(m,n) rel (r,s)$, [Definición $rel$]),
        close,
        ($(m,n) rel (r,s)$, [Eliminación $or$ en 8, 10-13, 14-24 ]),
      ))
    ],
  )
  La relación $rel$ cumple con las propiedades reflexiva, simétrica y transitiva.

  Por tanto $rel$ es una relación de equivalencia en $B$.
]
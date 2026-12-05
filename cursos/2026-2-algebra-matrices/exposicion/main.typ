#import "template.typ": *

#show: slides.with(
  title: "Modelo Leontief Insumo-Producto",
  subtitle: "Algebra de Matrices",
  author: (
    "Christian Mauricio Cardenas Baron",
    "Danna Samantha Castañeda Cadavid",
    "Johan Stiven Soriano Ramos",
    "Jose Miguel López Muñoz"
  ),
  lang: "es",
  scale: 1.25,
)

// =====================================================================================================
// SHORTHANDS
// =====================================================================================================

#let adj=math.op("adj")
#let cof=math.op("cof")

// =====================================================================================================
// CONTENIDO
// =====================================================================================================

= Historia

== Wassily Leontief

#grid(
  columns: 2,
  gutter: 2em,
  {
    set par(justify: true)
    par[El modelo de Insumo-Producto fue concebido por el economista ruso-estadounidense Wassily Leontief durante la década de 1930, trabajo por el cual fue galardonado con el Premio Nobel de Economía en 1973.]
    par[En una época donde la teoría económica tendía a analizar los mercados de forma aislada (equilibrio parcial) o mediante modelos teóricos muy abstractos, Leontief buscaba una herramienta empírica y cuantitativa que permitiera observar la economía como un sistema interconectado de producción.]
    par[Durante la Segunda Guerra Mundial y el periodo de posguerra, el modelo se convirtió en una herramienta fundamental para la planificación económica y la movilización industrial, permitiendo a los gobiernos anticipar qué insumos y recursos se necesitarían para satisfacer metas de producción masivas. Hoy en día, la matriz insumo-producto constituye la base matemática del sistema de cuentas nacionales de casi todos los países del mundo.]
  },
  figure(block(clip: true, radius: 1em,image("Wassily_Leontief_1973.jpg", height: 80%)),caption: [Wassily Leontief - 1973], supplement: none)
)

// =====================================================================================================
// =====================================================================================================

= El Modelo Insumo-Producto

== Idea del Modelo

#grid(
  columns: 2,
  gutter: 2em,
  [
    #set par(justify: true)
    #set text(hyphenate: false)
    El modelo Insumo-Producto de Leontief, es un modelo matemático que permite estudiar las interdependencias existentes entre los distintos sectores productivos de una economía.

    Su principio fundamental establece que los sectores económicos no operan de manera independiente, sino que mantienen relaciones de dependencia entre sí, debido a que la producción de un sector requiere bienes y servicios generados por otros sectores.

    En este sentido, el modelo busca determinar los niveles de producción necesarios para satisfacer una determinada demanda de bienes y servicios, teniendo en cuenta tanto el consumo final como los requerimientos intermedios de los sectores productivos
  ],
  align(horizon, image("Diagrama_Industria.jpg", height: 75%))
)

#[
#set page(columns: 2)

== Fundamentos del Modelo

Para formular el modelo, se considera una economía dividida en $n$ sectores productivos. Cada sector produce un determinado bien o servicio, que puede destinarse a dos propósitos

- Demanda intermedia (Insumo o Input): bienes y servicios que son utilizados por otros sectores como insumos necesarios para sus respectivos procesos productivos.
- Demanda final (Producto u Output): bienes y servicios destinados al consumo final, la inversión, el gasto público o las exportaciones, es decir, aquellos que no se utilizan como insumos en los procesos productivos considerados.

Por consiguiente, la producción total de cada sector debe ser suficiente para satisfacer ambos tipos de demanda

=== Matriz de coeficientes técnicos

Se define la matriz de coeficientes técnicos $A$, de dimensión $n times n$, como
$
  A = mat(
    a_11, a_12, dots.c, a_(1n);
    a_21, a_22, dots.c, a_(2n);
    dots.v, dots.v, dots.down, dots.v;
    a_(n 1), a_(n 2), dots.c, a_(n n)
  )
$
Cada elemento $a_(i j)$ representa la cantidad del producto generado por el sector $i$ que se requiere para producir una unidad del producto correspondiente al sector $j$

=== Vector Demanda Final

Se define el vector de demanda final $d$ como
$ d = mat(d_1;dots.v;d_n) $
Donde $d_i$ representa la cantidad del producto del sector $i$ requerida por los consumidores finales.

=== Vector de Producción Total

Se define el vector de producción total $x$ como
$ x = mat(x_1;dots.v;x_n) $
Donde $x_i$ representa la cantidad total producida por el sector $i$

La producción total de cada sector comprende tanto los bienes destinados a satisfacer la demanda intermedia como aquellos destinados a satisfacer la demanda final.

=== Demanda Intermedia

La demanda intermedia está determinada por la cantidad de insumos que necesitan los distintos sectores para llevar a cabo sus procesos productivos.

Dado que $a_(i j)$ representa la cantidad del producto del sector $i$ necesaria para producir una unidad en el sector $j$, la demanda intermedia total del producto $i$ está dada por 
$ sum_(j=1)^n a_(i j)x_j $
En consecuencia, el vector de demanda intermedia se expresa matricialmente como
$ A x $

=== Ecuación Fundamental del Modelo

Como se estableció anteriormente, la producción total de cada sector debe satisfacer tanto la demanda intermedia como la demanda final.

Por lo tanto, se obtiene la siguiente relación:
$
underbrace(x, "Produccion\nTotal")  = underbrace(A x, "Demanda\nIntermedia") +  underbrace(d, "Demanda\nFinal") 
$
Esta expresión constituye la ecuación fundamental del modelo Insumo-Producto 

#colbreak()

Reorganizando términos
$ x - A x = d $
Factorizando el vector de producción
$ (I-A)x = d $
Donde $I$ es la matriz identidad de orden $n$

Si la matriz $(I-A)$ es invertible, multiplicando ambos lados de la ecuación por su inversa
#align(center, rect($ x=(I-A)^(-1) d $))
Esta expresión permite determinar el nivel de producción total necesario en cada sector para satisfacer una determinada demanda final

#pagebreak()

== Matriz Inversa de Leontief

Se denomina matriz inversa de Leontief
#align(center, rect($ L=(I-A)^(-1) $))
La matriz inversa de Leontief representa el efecto total que tiene una variación en la demanda final sobre los niveles de producción de los distintos sectores económicos. \
En particular, cada elemento $l_(i j)$ de esta matriz representa el requerimiento total de producción del sector $i$ necesario para satisfacer una unidad adicional de demanda final del sector $j$ \
Es importante destacar que este efecto comprende tanto los requerimientos directos de producción como los indirectos, derivados de las relaciones de dependencia entre los sectores

== Condiciones de Viabilidad

Para que el modelo tenga sentido tanto matemático como económico, es necesario considerar determinadas condiciones

#enum(numbering: n => strong(str(n) + "."))[
  *Existencia de la inversa:* \
  La matriz $I-A$ debe ser no singular
  $ det(I-A) != 0 $
  Esta condición garantiza la existencia de una solución única para el sistema de ecuaciones
][
  *No negatividad de los coeficientes técnicos* \
  Los coeficientes de la matriz $A$ deben cumplir
  $ a_(i j)>=0 $
  Esto responde a que los requerimientos de insumos no pueden representar cantidades negativas de bienes o servicios
]
]

// =====================================================================================================
// =====================================================================================================

= Problema Propuesto
#set math.mat(align: right)

=== Problema base 
Una economía tiene agricultura e industria. Por cada peso que produce, agricultura usa $0.2$ de si misma y $0.4$ de industria; Industria usa $0.3$ de agricultura y $0.1$ de si misma. La demanda externa es de $90$ y $60$ millones de pesos

$ A = mat(0.2,0.3;0.4,0.1), quad d=mat(90;60), quad x=(I-A)^(-1) d $

=== Solución
Primero calculamos $I-A$ 
$ I-A = mat(1,0;0,1) - mat(0.2,0.3;0.4,0.1) = mat(0.8,-0.3;-0.4, 0.9) $

Verificamos si $I-A$ es invertible 
$ det (I-A) = det mat(0.8,-0.3;-0.4, 0.9) = 0.72-0.12=0.60 $

Encontramos la inversa de Leontief $(I-A)^(-1)$
$ (I-A)^(-1) = 1/det(I-A) adj(I-A) =  1/0.6 mat(0.9,0.3;0.4,0.8) = mat(1.5, 0.5; 0.dash(6), 1.dash(3)) $

Calculamos la producción total al multiplicar por el vector de demanda $d$
$
  x = (I-A)^(-1) d 
  = mat(1.5, 0.5; 0.dash(6), 1.dash(3)) mat(90;60) 
  = mat(1.5(90) + 0.5(60) ;0.dash(6)(90) + 1.dash(3)(60))
  = mat(135+30;60+80)
  = mat(165;140)
$

Así $x=(165,140)$ millones: Por tanto agricultura debe producir $165$ e industria $140$

=== Reto
#enum(numbering: n => strong(str(n) + "."))[
  *Explicar porque hay que producir más que la demanda externa* \
  Cada sector debe producir tanto para suplir la demanda externa como la demanda intermedia de los otros sectores y si mismo. Ya que como se estableció ningún sector es completamente independiente y requiere de materia prima o servicios de otros sectores para funciona.
][
  *¿Qué pasa si la demanda externa de industria se duplica?* \
  Al duplicarse la demanda externa de industria, como depende también de agricultura, entonces la producción de ambas va a crecer para suplir la demanda intermedia y externa

  El nuevo vector de demanda seria 
  $ d_2=mat(90;120) $
  Como solo ha cambiado la demanda y no como interactúan cada sector entre si, solamente calculamos la nueva producción total con la matriz inversa de Leontief que ya tenemos
  $ 
    x_2 = (I-A)^(-1) d_2 
    = mat(1.5, 0.5; 0.dash(6), 1.dash(3)) mat(90;120) 
    = mat(1.5(90) + 0.5(120) ;0.dash(6)(90) + 1.dash(3)(120))
    = mat(135 &+ 60; 60 &+ 160)
    = mat(195;220)
  $
  Así $x_2=(195,220)$ millones: Por tanto agricultura debe producir $195$ e industria $220$

  Note que el duplicar la demanda externa de industria no implica que su producción se duplique.
]


// =====================================================================================================
// =====================================================================================================

= Aplicaciones del Modelo 

== ¿Para que se utiliza?

El modelo de Leontief se utiliza para analizar las relaciones de interdependencia entre los distintos sectores productivos de una economía. Su principal utilidad consiste en estudiar cómo las variaciones en la demanda o producción de un sector repercuten sobre los demás, considerando tanto los efectos directos como los indirectos

Entre sus principales aplicaciones se encuentran:

#grid(
  columns: 2,
  row-gutter: 1.5em,
  column-gutter: 2em,
  inset: (left: 0.75em),
  stroke: (left: (paint: theme.accent-primary, thickness: 1.5pt, cap: "round"))
)[
  *Planificación económica:* \
  #set text(size: 0.9em, hyphenate: true)
  Permite determinar los niveles de producción necesarios para satisfacer la demanda final, teniendo en cuenta los requerimientos de insumos de cada sector
][
  *Análisis Impacto Económico:* \
  #set text(size: 0.9em, hyphenate: true)
  permite estudiar cómo el incremento o la disminución de la demanda de un sector afecta la producción del resto de la economía
][
  *Cadenas de suministro:* \
  #set text(size: 0.9em, hyphenate: true)
  facilita la identificación de las dependencias entre sectores productivos, permitiendo reconocer posibles vulnerabilidades ante interrupciones en el suministro de materias primas o servicios.
][
  *Evaluación de Políticas Económicas:* \
  #set text(size: 0.9em, hyphenate: true)
  permite estimar las repercusiones que determinadas decisiones gubernamentales, inversiones o cambios en la actividad económica pueden tener sobre los distintos sectores
]

// =====================================================================================================
// =====================================================================================================

= Problema Propio

=== Problema

Una economía está compuesta por tres sectores productivos: _agricultura_, _industria_ y _servicios_. \
Por cada peso que produce un sector, consume de otros:

- Agricultura: consume $0.2$ de si mismo, $0.3$ de industria y $0.1$ de servicios.
- Industria: consume $0.2$ de si mismo, $0.1$ de agricultura y $0.2$ de servicios.
- Servicio: consume $0.2$ de si mismo, $0.1$ de agricultura y $0.2$ de industria.

La demanda externa en millones es de $120$ agricultura, $180$ industria y $100$ servicios.

¿Cual es la producción que debe tener cada sector?

=== Solución

Planteando la matriz de coeficientes técnicos, el vector de demanda final
$ A= mat(0.2,0.1,0.1;0.3,0.2,0.2;0.1,0.2,0.2), quad d=mat(120;180;100)  $
#pagebreak()
Sea $C=I-A$
$
  C = I-A 
  = mat(1,0,0;0,1,0;0,0,1) - mat(0.2,0.1,0.1;0.3,0.2,0.2;0.1,0.2,0.2) 
  = mat(0.8,-0.1,-0.1;-0.3,0.8,-0.2;-0.1,-0.2,0.8) 
$
Verificamos que $C$ sea invertible, encontramos 3 cofactores de $C$
$
  C_11 &= (-1)^(1+1) det mat( 0.8,-0.2;-0.2, 0.8) = 0.64 - 0.04     &&= 0.6 \
  C_12 &= (-1)^(1+2) det mat(-0.3,-0.2;-0.1, 0.8) = -(-0.24 - 0.02) &&= 0.26 \
  C_13 &= (-1)^(1+3) det mat(-0.3, 0.8;-0.1,-0.2) = 0.06 - (-0.08)  &&= 0.14 \
$
Calculamos $det C$
$
det C
&= (0.8)(0.6) + (-0.1)(0.26) + (-0.1)(0.14) \
&= 0.48 - 0.026 - 0.014 \
&= 0.44
$
Como $det C != 0$, entonce $C$ tiene inversa, hallamos los demás cofactores
$
  C_21 &= (-1)^(2+1) det mat(-0.1,-0.1;-0.2, 0.8) = -(-0.08 - 0.02) &&= 0.1 \
  C_22 &= (-1)^(2+2) det mat( 0.8,-0.1;-0.1, 0.8) = 0.64 - 0.01     &&= 0.63 \
  C_23 &= (-1)^(2+3) det mat( 0.8, 0.1;-0.1,-0.2) = -(-0.16 - 0.01) &&= 0.17\
  \
  C_31 &= (-1)^(3+1) det mat(-0.1,-0.1; 0.8,-0.2) = 0.02 - (-0.08)  &&= 0.1 \
  C_32 &= (-1)^(3+2) det mat( 0.8,-0.1;-0.3,-0.2) = -(-0.16-0.03)   &&= 0.19 \
  C_33 &= (-1)^(3+3) det mat( 0.8,-0.1;-0.3, 0.8) = 0.64 - 0.03     &&= 0.61\
$


#pagebreak()
Armando la matriz de cofactores y la adjunta de $C$
$  
cof C =  mat(0.6,0.26,0.14; 0.1, 0.63, 0.17; 0.1, 0.19, 0.61), quad 
adj C =  mat(0.6,0.1,0.1; 0.26, 0.63, 0.19; 0.14, 0.17, 0.61)
$
Así Tenemos que
$
(I-A)^(-1) = C^(-1) = 1/det(C) adj(C)
= 1/0.44 mat(0.6,0.1,0.1; 0.26, 0.63, 0.19; 0.14, 0.17, 0.61)
= mat(
  1.dash(36),  0.2dash(27),  0.2dash(27);
  0.5dash(90), 1.43dash(18), 0.43dash(18);
  0.3dash(18), 0.38dash(63), 1.38dash(63);
)
$
Con la inversa de Leontief $(I-A)^(-1)$, podemos calcular la producción necesaria de cada sector para satisfacer la demanda intermedia y externa
$
x = (I-A)^(-1) d 
= mat(
    1.dash(36), 0.2dash(27), 0.2dash(27); 
    0.5dash(90), 1.43dash(18), 0.43dash(18);
    0.3dash(18), 0.38dash(63), 1.38dash(63);
  ) mat(120;180;100)
= mat(227.dash(27);371.dash(81);246.dash(36))
$
Por tanto cada sector debe producir en millones: Agricultura $227.dash(27)$, Industria $371.dash(81)$ y Servicio $246.dash(36)$


// =====================================================================================================
// =====================================================================================================

= Actividad

=== Problema

Una economía está compuesta por tres sectores productivos: _Agricultura_, _Industria_ y _Energía_. \
Por cada peso que produce un sector, consume de otros:

- Agricultura: $0.2$ de si misma y $0.1$ de industria.
- Industria: $0.3$ de si misma, $0.2$ de agricultura y 0.2 de energía.
- Energía: $0.2$ de si misma y $0.2$ de industria.


+ Calcule la producción total necesaria para satisfacer una demanda externas (en millones): \
  $70$ de Agricultura, $50$ de Industria, $45$ de Energía
  
+ Si se duplica la demanda de Energía ¿Cual es nueva la producción total necesaria? ¿Por que si el Sector de Energía no consume Agricultura esta igual aumenta su producción?


/* 

#pagebreak()
=== Solución
Matriz de Coeficientes y Vectores de demanda externa
$ A=mat(0.2,0.2,0;0.1,0.3,0.2;0,0.2,0.2), quad d_1=mat(70;50;45), quad d_2=mat(70;50;90) $
Verificar si $I-A$ es invertible
$ det(I-A) = det mat(0.8,-0.2,0; -0.1,0.7,-0.2;0, -0.2,0.8) = 0.4 $
Cofactores y Adjunta de $I-A$
$ 
  cof(I-A) = mat(0.52,0.08,0.02; 0.16,0.64,0.16; 0.04,0.16,0.54), quad quad 
  adj(I-A) = mat(0.52,0.16,0.04; 0.08,0.64,0.16; 0.02,0.16,0.54)
$
#pagebreak()
Inversa de Leontief $(I-A)^(-1)$
$
  (I-A)^(-1) = 1/0.4 mat(0.52,0.16,0.04; 0.08,0.64,0.16; 0.02,0.16,0.54) 
  = mat(1.3,0.4,0.1;0.2,1.6,0.4;0.05,0.4,1.35)
$
Calcular producción total para suplir la demanda externas
$
  x_1 = (I-A)^(-1) d_1 = mat(1.3,0.4,0.1;0.2,1.6,0.4;0.05,0.4,1.35) mat(70;50;45) = mat(115.5;112;84.25) \
  x_2 = (I-A)^(-1) d_2 = mat(1.3,0.4,0.1;0.2,1.6,0.4;0.05,0.4,1.35) mat(70;50;90) = mat(120;130;145)
$
- Para la demanda base se deben producir en millones: Agricultura $115.5$, Industria $112$, Energía $84.25$
- Si se duplica la demanda de Energía la producción nueva producción debe ser: \
  Agricultura $120$, Industria $140$, Energía $145$.
  La agricultura aumenta ya que aunque la energía no consume directamente Agricultura si consume industria y esta a si ves consume agricultura.

*/

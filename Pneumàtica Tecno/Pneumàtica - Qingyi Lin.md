### Índex
1. Obrir i tancar la porta amb 4 botons......................................................................2
2. Obrir i tancar la porta amb 2 botons......................................................................3
3. Sistema d'emergència...........................................................................................4
4. Circuit A+ B+ B- A- ................................................................................................5
5. Circuit A+ B+ C+ B- C- A-......................................................................................7
6. Circuit A+ B+ A- B- (electromecànica)...................................................................9

<!-- Salto de pàgina real: l'índex queda sol a la pàgina 1 -->
<div style="break-after: page; page-break-after: always;"></div>

### 1. Obrir i tancar la porta amb 4 botons:
![[4 botons.png]]

<u>Resum del sistema</u>:
Els 2 botons de l'esquerra obren el pistó i els altres 2 botons de la dreta tanquen el pistó.

En una aplicació real pot ser en qualsevol porta, un exemple concret serien les portes al magatzem del Carrefour o Mercadona; on al prémer un botó, una porta s'obre i tanca verticalment. En aquest cas s'emplearien 2 botons a cada costat (1 de obertura i l'altre de tancament). 
Perquè una porta del magatzem? Perquè els treballadors al portar un carro amb productes manipulin la porta ràpidament i amb facilitat, no com les manetes.

<!-- salt de pàgina -->
<div style="break-after: page; page-break-after: always;"></div>

### 2. Obrir i tancar la porta amb 2 botons
![[2 botons.png]]

<u>Resum del sistema</u>:
El funcionament és el mateix que el circuit anterior, només s'han tret 2 botons. Per assolir el mateix funcionament, s'han posat 2 rodets mecànics que detecten la posició del pistó.

L'aplicació real seria el mateix que en el sistema anterior, ja que fan lo mateix.


<!-- salt de pàgina -->
<div style="break-after: page; page-break-after: always;"></div>

### 3. Sistema d'emergència

![[Botó d'emergència.png]]
<u>Resum del sistema</u>:
S'implanta a un circuit (he agafat l'anterior, d'obrir i tancar portes amb 2 botons) un sistema d'emergència, on en aquest cas deixa el pistó/porta oberta (1) i els altres botons deixen de ser efectius fins que es torni a prémer el botó d'emergència.

Una possible aplicació en la vida real seria en un hotel (Hotel Ibis si es requereix un hotel en específic). Les portes de les habitacions s'obririen amb un botó a cada costat sempre que el client porti la clau d'accés (la targeta típica que utilitzen els hotels). Si hi ha una averia en el circuit, per evitar que els clients es quedin atrapats dins de les habitacions, el personal activarà l'interruptor d'emergència i totes les portes s'obriràn. 
Com a solució temporal es donaria als usuaris la clau (tradicional) de la porta.

<!-- salt de pàgina -->
<div style="break-after: page; page-break-after: always;"></div>

### 4. Circuit A+ B+ B- A-
#### Diagrama espai fase:
![[E-F ABBA]]

#### Resolució de SP mitjançant vàlvules 3/2
![[A+ B+ B- A- amb 3-2 intuïtiu.png|684]]
<u>Resum del sistema</u>:
Aquest circuit fa la seqüència A+ B+ B- A- gràcies amb els rodets mecànics. Es corregeix les senyals permanents (en a1 i b0) afegint 2 vàlvules 3/2 a on es produeixen els conflictes.

#### Resolució de SP mitjançant teoria de grups
![[A+ B+ B- A- teoria de grups.png|673]]
<u>Resum del sistema</u>:
Aquest circuit també fa la seqüència A+ B+ B- A-. En aquest cas es corregeix les senyals permanents (en a1 i b0) dividint en 2 grups, un obre i l'altre tanca la "porta" evitant els conflictes.

Una aplicació interessant seria un semàfor on:
- A+ talla el pas als cotxes
- B+ dona pas als vianants
- B- talla el pas als vianants
- A- dona el pas als cotxes

<!-- salt de pàgina -->
<div style="break-after: page; page-break-after: always;"></div>

### 5. Circuit A+ B+ C+ B- C- A-
#### Diagrama espai-fase
![[E-F ABCBCA]]

#### Resolució de SP mitjançant teoria de grups
![[ABCCBA teoria de grups.png]]
<u>Resum del sistema</u>:
Aquest circuit segueix la sequència A+ B+ C+ B- C- A-, corregeix les senyals permanents dividint en 3 grups (1 grup per cada pistó/porta), on cada grup obre i tanca la porta.

Es podria aplicar aquest circuit per a una estació d'ensamblatge, es podria aplicar en la Nestlé per ensamblar productes com un envàs amb pols de cafè. Per exemple:
- **A** com és el que més temps està actiu, serà l'elevador del producte per emplenar-ho.
- **B** i **C** seràn braços neumàtics que aplicaràn la tapa al envàs i el que aplicarà l'etiqueta al recipient.

<!-- salt de pàgina -->
<div style="break-after: page; page-break-after: always;"></div>

### 6. Circuit A+ B+ A- B-
#### Diagrama espai fase
![[E-F ABAB]]
#### Circuit electromecànic
![[Pasted image 20261208225239.png]]
<u>Resum del sistema</u>:
Aquest circuit fa la sequència A+ B+ A- B- a partir de electropneumàtica en vers de pneumàtica. El circuit elèctric també hi ha elements que treballen en funció de la posició dels pistons i els relés, que activen les vàlvules si hi passa corrent en ell.

La aplicació en la vida real és el típic braç robòtic d'una planta d'ensamblatge, podria ser un braç robòtic que mou les caixes de pomes de l'empresa "Giropoma", on:
- A+ puja verticalment el braç per agafar la caixa.
- B+ mou horitzontalment per moure la caixa.
- A- baixa verticalment per deixar la caixa en un punt d'interés.
- B- mou horitzontalment por tornar a la zona de les caixes.
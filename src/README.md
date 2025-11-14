Tema 2, Antoniu Karina-Maria 311CC

Pentru rezolvarea temei am folosit indicatiile din fisierul cu enunturi.

Task 1

In prima cerinta a primului task am facut media aritmetica pe randurii si dupa am normat vectorul final. Pentru functia spectogram mi-am calculat numarul de portiuni de semnal in functie de dimensiunea semnalului si a ferestrei. Am luat apoi bucata cu bucata din semnalul originial pe baza indicilor pe care i-am calculat la fiecare iteratie. Ulterior am aplicat pentru fiecare bucata metoda hanning() care netezeste marginile portiunii de semnal pentru a o face mai realista. Calculez transformata Fourier si inlatur partile conjugate si salvez rezultatul pe coloane individuale. Pentru vectorul de timp si cel de frecventa imi calculez un pas si iterez prin numarul de ferestre. In functia oscillator mi-am calculat numarul total de probe si l-am rotunjit la un numar intreg. Asemanator cerintei anterioare am facut vectorul de timp. Pe baza informatiilor mi-am calculat numarul de esantioane si apoi vectorii (liniari sau constanti) pentru fiecare categorie. Le-am concatenat intr-un vector final si am aplicat amplitudinea inainte sa il returnez. COMENTEAZA HIGHPASS . La signal convertesc impulsul primit ca parametru cu ajutorul functiei stereo to mono, apoi fac convolutia intre cele doua semnale primite ca parametru si o normez.

Interpretarea graficelor:
	Graficul 2 (Plain sound)
Aceasta spectograma prezinta semnalul audio in forma sa neprelucrata. Se observa ca energia sonora este concentrata in principal in partea de jos, sub 2500 Hz, ceea ce inseamna ca semnalul contine tonuri grave. Graficul este uniform, fara variatii de intensitate. Culoarea albastra indica intensitate moderata, fara varfuri.
	Graficul 3 (High pass sound)
Dupa aplicarea functiei high-pass, spectograma s-a modificat vizibil. Desi frecventele joase sunt inca prezente, apar si frecventele inalte, peste 2500-3000 Hz. Culorile reci se mai tempereaza, iar cele calde se accentueaza in partea de sus, semn al aparitiei unor sunete inalte.
	Graficul 4 (Reverb sound)
Aceasta spectograma prezinta o intensitate mult mai mare a semnalului, caracterizata prin culorile extrem de intense (rosu si galben). Intensitatea sunetului este mult mai mare si trece de 15000 de Hz. Culorile reci sunt aproape eliminate complet, semn ca sunetul este foarte puternic.
	Graficul 1
Ultima spectograma prezinta cel mai complex pattern dintre toate graficele, cu activitate distribuita in mod egal pe gama de frecvente.  Exista zone de intensitate ridicata (desenate cu rosu si galben) ce altereaza cu regiuni de intensitate moderata (conturate cu verde si albastru). Variabilitatea temporala este mult mai pronuntata decat in celelalte grafice si indica modificari mult mai rapide in semnal. Asemanator este si graficul High Pass tech, dar care are si mai putine sunete cu intensitate moderata, intrucat culoarea albastru lipseste complet.

Figurile 12 si 13 sunt asemanatoare cu cele 2 descrise mai sus si variaza si ele in intensitate. In schimb, graficul figurii 11, Reverb Tech este predominant colorat in rosu si galben, adica semnalul are intensitate extrem de ridicata si se mentine constanta pe toata perioada masurarii intrucat nu alterneaza cu alte culori mai reci.


Task 2

Pentru ce-a dea doua cerinta am folosit in principal materialul suport, dar si laboratorul unde am facut niste exercitii asemanatoare. Am implementat formulele respective pentru functiile P_spline si spline_c2, iar in functia de citire am folosit aceeasi metoda ca si la tema anterioara.

Task 3

Pentru functia preprocess mi-am construit un vector de 1 si 0 in care sa memorez daca randul respectiv indeplineste conditia din cerinta, adica daca are sau nu mai mult decat min_reviews. Pe baza acestui vector imi construiesc si matricea finala, copiind din cea originala rand cu rand. In cosine_similarity imi normez vectorii si il transpun pe unul din ei sa pot efectua inmultirea. Apoi calculez normele de ordin 2 si scriu rezultatul final. Pentru ultima cerinta folosesc metoda svds() care imparte matricea in 3 matrici cu proprietati diferite (SVD). Dintre acestea folosesc doar mat V. iau vectorul corespundator temei preferate si il transpun pentru ca mai apoi sa pot aplica pe el si pe celelalte randurii din vector functia de cosine_similarity. Sortez recomandarile descrescator  si imi construiesc un vector de indici. Concatenez cele mai bune recomandari fara sa iau in calcul si tema transmisa ca parametru.


# Page68_2

Պարզ վեբ հավելված ուսանողների տվյալների կառավարման համար (CRUD), գրված Java (JSP), Maven և MySQL տեխնոլոգիաներով։

## Հնարավորություններ
- Ուսանողների ցուցակի դիտում (`index.jsp`)
- Նոր ուսանողի ավելացում (`add.jsp`)
- Տվյալների խմբագրում (`edit.jsp`)
- Գրառման ջնջում (`delete.jsp`)

## Տեխնոլոգիաներ
- Java / JSP (`jsp-api` 2.0)
- Maven (`war`)
- MySQL (`mysql-connector-java` 8.0.33)

## Կարգավորում
Տվյալների բազայի միացումը սահմանված է `src/main/java/My_Package/ConnectionDB.java` ֆայլում (`jdbc:mysql://localhost:3305/company`)։ Հավաքելու համար օգտագործել՝

```bash
mvn package
```

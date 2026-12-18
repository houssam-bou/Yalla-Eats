## <font color="#245bdb">Project background</font>

Yalla Eats is a young meal delivery start-up. Here, you don't look for a dish directly: you choose <font color="#00b050">a restaurant</font>, then you compose your <font color="#00b050">order</font> (Tajine, Pizza, Street food, Healthy, Dessert).



### <font color="#245bdb">Data Modeling The MLD:</font>




![MLD](/Yalla-merise/Untitled-Diagram.svg)


 ``` sql
resturant(PK id, name, pseudo_manager, cuisine type, open, registration_date)
dishes (id PK, name, category, price, preparation time, calories, number of orders, date added, #id_resturant FK -> resturant.id)
 ```

### <font color="#245bdb">docker exec -it houssam_container psql -U postgres</font>

- `docker exec -it` The command to run a command to a running container. The `it` flags open an interactive tty. Basically it will cause to attach to the terminal. If you wanted to open the bash terminal you can do this.

- `houssam_container` The container name (you could use the container id instead).

- `psql -U postgres` The command to execute to the running container.

- `U` user.

- `postgres` Database Name.
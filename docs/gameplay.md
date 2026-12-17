# Gameplay

## Mindset
*Pizza Boss* has many goals as it applies to gameplay mechanics. A lot of tycoon and simulation games on Roblox
are mindless and don't require as much input from the player as one would like. As such, the main
aim of this game is to be fun, and fun games don't tend to be mindnumblingly easy.

One of the "philosophies" of the game is failure. Most fun games require active participation from the player. In
*Pizza Boss*, if you are not active, you will fail. How failure looks like can vary depending on the situation but
will be outlined in this document. An important thing to note is that failure for failure's sake isn't what makes
a game fun, but being able to see your actions (or inaction in this case) can have consequences, but you
can also come back from failure. A big reason that this is its own item is that many Roblox tycoon and simulation games 
do not let the player experience failure. It's mostly walking on or clicking on buttons, waiting to get money to unlock the next button, and then also being pointed on where the next button is at. That is hardly a game.

## Definitions
- **Player** - person playing the game
- **Pizza Parlor** (Parlor) - the restaurant that the **Player** owns
- **Money** - main success indicator
- **Rating** - a score that determines **Parlor** success akin to a multiplier for **Money**
- **Popularity** - **Customer** spawn rate
- **Service** - rating aspect that affects tip amount
- **Customer** - entity in the game that orders food from the **Player**
- **VIP** - **Customers** that give extra money, **rating**, **popularity**, etc
- **Employee** - entities that do various jobs around the restaurant; different types of employees

---

## Game loop
The server is lobby based. Players can play alone or with up to 8 other friends. They choose a lot on the map and the 
Parlor gets spawned in that area. Parlor progress is saved in "saves".

When in a multiplayer lobby, Players can run a parlor with their friends, or they can run their own individual Parlors. Players can
leave their friend's Parlor, but (likely) not for free. Players can choose who will be the Boss of the Parlor and who are 
employees. The Parlor can have multiple bosses, but profits are split among them (possible sharing mechanic?).

When a Player joins a lobby, they have the option to 

Games are set in a day. Players can choose when to open/close the Parlor, but the day ends at 12am no matter what. For example,
the day starts at 8 am, the Player opens at 9 am, then closes at 4pm, and finally ends the day at 5pm. The entire day goes from
8am to 12am. The whole day goes for 10-20 minutes (TBD) in actual time.

During the prep time, the Player would ideally be setting up their kitchen. This means making sure there are clean plates and utensils,
that ingredients are ready to be used, fresh dough is made, ingredients are bought, etc. This is also a good time to order
anything that is needed. After the Player is ready, they may start the day officially.

The operation time of the parlor is the most important as this is how Players make money. Customers walk around the map and if they're
interested, they'll step inside and order something. This is why it is crucial for ingredients to be prepared and for 
utensils and other things should be clean. If there is less time for cooking, then there are longer wait times, and negative 
consequences for the Player later on. Of course, the player can still make more fresh dough and wash dishes during operation time.

The last stage of the day is post-operation. The Player should be washing dishes, sweeping and mopping the floors, and overall cleaning
the Parlor for the next day. Orders placed after a certain time will not arrive until the next morning.

---

## Rating
The **Pizza Parlor's** success is determined by its **Rating**. The **Rating** determines how much money you make in the future. It is broken down into:
- Atmosphere
- Popularity
- Service
- Quality

### **Rating** - Atmosphere
How nice does the Parlor look? Decorations, lighting, etc. Basically visual. Honestly this is a little fuzzy and will need to be workshopped.

### **Rating** - Popularity
How much do people like the Parlor? The map will have NPCs walking and driving around, but not all of them will be visiting the Parlor of course.

### **Rating** - Service
How fast were Customers attended to? 

### **Rating** - Quality
How good are the ingredients used? Was the pizza burnt or not even cooked enough? Ingredient quality and amount of time spent in the oven
are key indicators of quality. Good quality can also get the Owner extra tip money.

---

## Customers
Their lifecycle is as follows:
- Spawn in and go to restaurant
- Wait to be seated             (F)
- Order food                    (F)
- Wait for food and receive it  (F)
- Pay and optionally leave tip

(F) indicates that this part of the lifecycle is a possible failure point. They each affect the Popularity and Service aspects of the rating. 

### **Customer** Lifecycle - Spawning
**Customers** can spawn in by walking in or by car. By having a parking lot, **Players** can have a higher **Customer** spawn rate. 

### **Customer** Lifecycle - Waiting
When **Customers** enter the **Player's** lot, they need to be attended to. If a certain amount of time passes and they aren't seated, they will leave and negatively impact **Popularity**. 

It's possible that the **Player** will not have available seats at their restaurant. If this is the case, **Customers** will leave
but this will not affect their rating. After X chances (TBD), however, **Popularity** will decrease.

### **Customer** Lifecycle - Order food
Basically just being sat at a table and then look through the menu. If the **Customer's** order isn't received in a certain amount
of time, they will leave.

### **Customer** Lifecycle - Waiting for food
They got seated and their order was taken. If the cooks take too long with their food though, they're just going to leave.

This is the worst possible outcome because service and popularity will go down, but the Parlor will also lose money.

### **Customer** Lifecycle - Payment
Customers leave their seat and pay you. The Player may receive a tip as well. 

All in all, the basic theme is that Customers need to be attended in a timely manner. They will affect the Popularity and Service
aspects of the Parlor's Rating. 

There are essentially the following time limits where attention matters: 

- 0 to green: Service increases and Popularity increases, with tip
- green to yellow: Service increases, with tip
- yellow to red: Service increases, no tip
- red: No tip, Service and Popularity decreases

---

## Cooking
There is a lot to manage in this game, but cooking is the most important. 

First, the dough is rolled and flattened into a circle (like most pizzas look like). Next, the sauce is spread
over the dough. Finally, cheese and other toppings are added. After the raw pizza is done, the Player then places the raw pizza 
onto the holder and then into the oven.  It is finally taken out, cut, and served. 

As mentioned in the Quality Rating section, ingredient freshness matters. Players can order premade dough and sauces from
the shop, which will be cheaper for the player, but also in quality for the Customer, resulting in less of a tip and the Quality
rating not increasing.
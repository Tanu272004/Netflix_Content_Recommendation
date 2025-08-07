import pandas as pd
import random
from faker import Faker
from textblob import TextBlob

fake = Faker()

# Create users
users = [f"user_{i}" for i in range(1, 101)]
df_users = pd.DataFrame({"user_id": users})

# Create movies
genres = ['Action', 'Comedy', 'Drama', 'Thriller', 'Sci-Fi', 'Romance']
movies = []
for i in range(1, 31):
    movies.append({
        "movie_id": f"m_{i}",
        "movie_title": fake.sentence(nb_words=2).replace('.', ''),
        "genre": random.choice(genres)
    })
df_movies = pd.DataFrame(movies)

# Create ratings and sentiment
ratings = []
for user in users:
    watched = random.sample(movies, k=random.randint(10, 20))
    for movie in watched:
        rating = random.randint(1, 5)
        review = fake.sentence(nb_words=random.randint(8, 20))
        polarity = round(TextBlob(review).sentiment.polarity, 2)
        sentiment = "Positive" if polarity > 0.2 else "Negative" if polarity < -0.2 else "Neutral"
        ratings.append({
            "user_id": user,
            "movie_id": movie["movie_id"],
            "rating": rating,
            "review_text": review,
            "polarity": polarity,
            "sentiment": sentiment
        })
df_ratings = pd.DataFrame(ratings)

# Create recommendations
recommendations = []
for user in df_ratings["user_id"].unique():
    top = df_ratings[df_ratings["user_id"] == user].sort_values(by="rating", ascending=False).head(5)
    for _, row in top.iterrows():
        movie_info = df_movies[df_movies["movie_id"] == row["movie_id"]].iloc[0]
        recommendations.append({
            "user_id": row["user_id"],
            "movie_id": row["movie_id"],
            "movie_title": movie_info["movie_title"],
            "genre": movie_info["genre"],
            "rating": row["rating"]
        })
df_recommendations = pd.DataFrame(recommendations)

# Save to CSV
df_users.to_csv("users.csv", index=False)
df_movies.to_csv("movies.csv", index=False)
df_ratings.to_csv("ratings.csv", index=False)
df_recommendations.to_csv("netflix_recommendations.csv", index=False)

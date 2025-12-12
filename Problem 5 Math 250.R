---
  title: "Problem 5 Anora O"
---
  
  ## Problem 5 
  
  ```{r}
library(gt)
```
```{r}
#| label: prep-billboard
#| message: false


billboard_1 <- billboard %>%
  mutate(
    year   = as.integer(format(date, "%Y")),
    decade = 10 * (year %/% 10),
    weeks_at_1 = weeks_at_number_one)
```

```{r}
#| label: highlight-song
#| message: false

highlight_song <- billboard_1 %>%
  slice_max(weeks_at_1, n = 1)

highlight_song
```
```{r}
highlight_song <- billboard_1 %>%
  filter(song == "Old Town Road",
         artist == "Lil Nas X ft. Billy Ray Cyrus") %>%
  slice(1)
```

```{r}
highlight_song$weeks_at_1
```
```{r}
#| label: table-top-songs
#| tbl-cap: "Songs with the most weeks at number one on the Billboard Hot 100."

top_songs <- billboard_1 %>%
  arrange(desc(weeks_at_1)) %>%
  slice_head(n = 10) %>%
  select(song, artist, decade, weeks_at_1)

top_songs %>%
  gt()
```
```{r}
#| label: decade-summary
#| message: false

decade_summary <- billboard_1 %>%
  group_by(decade) %>%
  summarise(
    median_weeks_at_1 = median(weeks_at_1),
    .groups = "drop")
```
```{r}
#| label: plot-decades
#| fig-alt: "Line plot of median weeks at number one by decade, with Old Town Road highlighted."

ggplot(decade_summary, aes(x = decade, y = median_weeks_at_1)) +
  geom_line() +
  geom_point() +
  geom_point(data = highlight_song,
             aes(x = decade, y = weeks_at_1),
             colour = "red", size = 3) +
  annotate("text",
           x = highlight_song$decade,
           y = highlight_song$weeks_at_1 + 0.4,
           label = highlight_song$song,
           colour = "red") +
  labs(title = "How long #1 songs stay at the top by decade",
       x = "Decade",
       y = "Median weeks at #1") +
  theme_minimal()
```

```{r}
#| label: plot-distribution
#| fig-alt: "Histogram of weeks spent at number one, with a vertical line for Old Town Road."

ggplot(billboard_1, aes(x = weeks_at_1)) +
  geom_histogram(binwidth = 1,
                 fill = "steelblue",
                 colour = "white") +
  geom_vline(
    xintercept = highlight_song$weeks_at_1,
    colour = "red",
    linewidth = 1
  ) +
  annotate(
    "text",
    x = highlight_song$weeks_at_1,
    y = Inf,
    label = highlight_song$song,
    vjust = 1.5,
    colour = "red"
  ) +
  labs(
    title = "How unusual is Old Town Road?",
    x = "Weeks at #1",
    y = "Number of songs"
  ) +
  theme_minimal()
```

This analysis looks at how long songs stay at number one on the Billboard Hot 100. The histogram shows that most songs only remain at number one for a short time, usually just one or two weeks. As the number of weeks increases, the number of songs drops off quickly, creating a long right tail.

“Old Town Road” by Lil Nas X ft. Billy Ray Cyrus stands out strongly in this distribution. It spent **19 weeks** at number one, which is far longer than the typical song and places it at the extreme right end of the chart. Only a handful of other songs in the data set reach even 15 or more weeks at the top.

The table of top songs confirms this pattern. While several well-known hits such as “One Sweet Day” and “Despacito” had long runs, very few songs match the 19-week streak achieved by “Old Town Road.” This song is unusually dominant compared to most Billboard number-one hits. Billboard charts are based on a combination of streaming, radio airplay, and sales, which helps explain why songs with broad appeal can remain at the top for extended periods.^[Billboard, “How the Hot 100 Works,” https://www.billboard.com/pro/billboard-hot-100-chart-rules/]

This exploration is descriptive only and is meant to highlight patterns in the data rather than draw statistical conclusions. 
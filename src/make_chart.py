import matplotlib.pyplot as plt

labels = ["On time", "Late"]
scores = [4.29, 2.27]   # from sql/03_delivery.sql

bars = plt.bar(labels, scores, color=["seagreen", "indianred"])
plt.bar_label(bars)
plt.ylim(0, 5)
plt.ylabel("Average review score")
plt.title("Late deliveries get much lower ratings")
plt.savefig("images/late_vs_ontime.png", dpi=150, bbox_inches="tight")
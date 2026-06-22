import matplotlib.pyplot as plt


class LiveChart:

    def __init__(self):

        plt.ion()

        self.fig, self.ax = plt.subplots(figsize=(12, 6))

        # Figure background
        self.fig.set_facecolor("#F4F6F7")

    def update(self, df):

        self.ax.clear()

        # Create Sales column
        df["Sales"] = df["Quantity"] * df["Price"]

        products = df["ProductName"]
        sales = df["Sales"]

        colors = [
            "#FF6B6B",
            "#4ECDC4",
            "#45B7D1",
            "#F9C74F",
            "#90BE6D",
            "#9D4EDD",
            "#F3722C",
            "#577590"
        ]

        bars = self.ax.bar(
            products,
            sales,
            color=colors[:len(products)],
            edgecolor="black",
            linewidth=1.5
        )

        # Display values above bars
        for bar in bars:

            height = bar.get_height()

            self.ax.text(
                bar.get_x() + bar.get_width() / 2,
                height,
                f"₹{height:,.0f}",
                ha="center",
                va="bottom",
                fontsize=10,
                fontweight="bold"
            )

        # Titles and labels
        self.ax.set_title(
            "Real-Time Product Sales Dashboard",
            fontsize=18,
            fontweight="bold",
            color="#1F4E79"
        )

        self.ax.set_xlabel(
            "Products",
            fontsize=12,
            fontweight="bold"
        )

        self.ax.set_ylabel(
            "Sales Amount (₹)",
            fontsize=12,
            fontweight="bold"
        )

        # Grid styling
        self.ax.grid(
            axis="y",
            linestyle="--",
            alpha=0.4
        )

        # Rotate x-axis labels
        self.ax.tick_params(
            axis="x",
            rotation=25
        )

        # Background color inside plot
        self.ax.set_facecolor("#FFFFFF")

        plt.tight_layout()

        self.fig.canvas.draw()
        self.fig.canvas.flush_events()
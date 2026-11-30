"""Blinkit Sales Dashboard

Analysis pipeline.

Scaffold generated from the Master Resume by the local Job Agent. Run it against your own copy of the dataset to reproduce the charts.
"""

import pandas as pd
import matplotlib.pyplot as plt

orders = pd.read_csv('data/orders.csv', parse_dates=['order_date'])
orders['revenue'] = orders['quantity'] * orders['price']

by_outlet = orders.groupby('outlet')['revenue'].sum().sort_values(
    ascending=False)
print(by_outlet)

by_hour = orders.groupby(orders['order_date'].dt.hour)
                    .agg(orders=('order_id', 'nunique'),
                         revenue=('revenue', 'sum'))
print(by_hour)

by_outlet.plot(kind='bar', figsize=(9, 5), title='Revenue by outlet')
plt.tight_layout()
plt.savefig('assets/revenue_by_outlet.png', dpi=150)

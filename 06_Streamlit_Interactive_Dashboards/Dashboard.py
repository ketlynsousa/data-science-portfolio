# importing libraries
import streamlit as st
import requests
import pandas as pd
import plotly.express as px

# function to perform the transformation of both metrics
def format_number(value:float, prefix:str = ''):
    for unit in ['', 'thousand']:
        if value < 1000:
            return f'{prefix} {value:.2f} {unit}'
        value /= 1000
    return f'{prefix} {value:.2f} million'

# Setting app config
st.set_page_config(layout="wide")

# Defining app title
st.title("SALES DASHBOARD :shopping_cart:")

# Data from an API
url = "https://labdados.com/produtos"

## Creates the sidebar Filter by region
regions = ["Brasil", "Centro-Oeste", "Nordeste", "Norte", "Sudeste", "Sul"]
st.sidebar.title("Filters")
region = st.sidebar.selectbox(label = "Region", options = regions)
if region == "Brasil":
    region = ""

## Creates the sidebar filter by year
every_year = st.sidebar.checkbox(label = "Data for the entire period", value = True)
if every_year:
    year = ""
else:
    year = st.sidebar.slider(label = "Year", min_value=2020, max_value=2023)

# Dictionary for modifying the URL based on defined region and year categories
query_string = {"regiao": region.lower(), "ano": year}

# Collecting data from the API
response = requests.get(url, params = query_string)

# Request > JSON > Dataframe
data = pd.DataFrame.from_dict(response.json())
data["Data da Compra"] = pd.to_datetime(data["Data da Compra"], format = "%d/%m/%Y")

## Creates the sidebar filter by salespeople
salespeople_filter = st.sidebar.multiselect(label = "Salespeople", options = data["Vendedor"].unique())
if salespeople_filter:
    data = data[data["Vendedor"].isin(salespeople_filter)]

# Creating the tables for revenues
## Table with revenue by state
states_revenue = data.groupby("Local da compra")[["Preço"]].sum()
states_revenue = data.drop_duplicates(subset="Local da compra")[["Local da compra", "lat", "lon"]].merge(states_revenue, left_on="Local da compra", right_index=True).sort_values("Preço", ascending=False)

## table with monthly revenue
monthly_revenue = data.set_index("Data da Compra").groupby(pd.Grouper(freq="ME"))["Preço"].sum().reset_index()
monthly_revenue["Ano"] = monthly_revenue["Data da Compra"].dt.year
monthly_revenue["Mes"] = monthly_revenue["Data da Compra"].dt.month_name()

## table with revenue by product category
categories_revenue = data.groupby("Categoria do Produto")[["Preço"]].sum().sort_values("Preço", ascending=False)

# Creating tables for salespeople
## table for number of sales and revenue by salesperson
salespeople = pd.DataFrame(data.groupby("Vendedor")["Preço"].agg(["sum", "count"]))

# Creating tables for sales volume
## table with number of sales by state
states_sales_volume = data.groupby("Local da compra")[["Preço"]].count()
states_sales_volume = data.drop_duplicates(subset="Local da compra")[["Local da compra", "lat", "lon"]].merge(states_sales_volume, left_on="Local da compra", right_index=True).sort_values("Preço", ascending=False)
states_sales_volume.columns = ["Local da Compra", "lat", "lon", "Count"]

## table with monthly number of sales
monthly_sales_volume = data.set_index("Data da Compra").groupby(pd.Grouper(freq = "ME"))["Preço"].count().reset_index()
monthly_sales_volume["Ano"] = monthly_sales_volume["Data da Compra"].dt.year
monthly_sales_volume["Mes"] = monthly_sales_volume["Data da Compra"].dt.month_name()
monthly_sales_volume.columns = ["Data da Compra", "Count", "Ano", "Mes"]

## table with number of sales by product category
categories_sales_volume = pd.DataFrame(data.groupby("Categoria do Produto")["Preço"].agg("count").sort_values(ascending=False))
categories_sales_volume.columns = ["Count"]

# Creating the charts for revenues
## Chart 1 = map figure of revenue by state
revenue_map_fig = px.scatter_geo(states_revenue,
                                 lat = "lat", lon = "lon",
                                 scope = "south america",
                                 size = "Preço",
                                 template = "seaborn",
                                 hover_name = "Local da compra",
                                 hover_data = {'lat': False, 'lon': False},
                                 title = "Revenue by state")

## Chart 2 = line chart for displaying of monthly revenue
monthly_revenue_fig = px.line(monthly_revenue,
                              x =  "Mes", y = "Preço",
                              markers = True,
                              range_y = (0, monthly_revenue.max()),
                              color = "Ano", line_dash = "Ano",
                              title = "Monthly revenue")
monthly_revenue_fig.update_layout(yaxis_title = "Revenue", xaxis_title = "Months")

## Chart 3 = bar chart for displaying the top 5 states with most revenue
revenue_states_fig = px.bar(states_revenue.head(),
                            x = "Local da compra", y = "Preço",
                            text_auto = True,
                            title = "Top 5 States (revenue)")
revenue_states_fig.update_layout(yaxis_title = "Revenue", xaxis_title = "States")

## Chart 4 = bar chart for displaying the revenue by product category
categories_revenue_fig = px.bar(categories_revenue,
                                x = categories_revenue.index, y = "Preço",
                                text_auto = True,
                                title = "Revenue by product category")
categories_revenue_fig.update_layout(yaxis_title = "Revenue", xaxis_title = "Categories")

# Creating the charts for sales volume
## Chart 7 = map chart of number of sales
sales_map_figure = px.scatter_geo(states_sales_volume,
                                  lat = "lat", lon = "lon",
                                  scope = "south america",
                                  fitbounds = "locations",
                                  size = "Count",
                                  template = "seaborn",
                                  hover_name = "Local da Compra",
                                  hover_data = {"lat": False, "lon": False},
                                  title = "Number of sales by state")

## Chart 8 = line chart for number of sales
monthly_sales_fig = px.line(monthly_sales_volume,
                            x = "Mes", y = "Count",
                            markers = True,
                            range_y = (0, monthly_sales_volume.max()),
                            color = "Ano", line_dash = "Ano",
                            title = "Monthly number of sales")
monthly_sales_fig.update_layout(yaxis_title = "Number of sales", xaxis_title = "Months")

## Chart 9 = bar chart for displaying the top 5 states with most number of sales
sales_volume_fig = px.bar(states_sales_volume.head(),
                          x = "Local da Compra", y = "Count",
                          text_auto = True,
                          title = "Top 5 states (number of sales)")
sales_volume_fig.update_layout(yaxis_title = "Number of sales", xaxis_title = "States")

## Chart 10 = bar chart for displaying number of sales by product category
categories_sales_fig = px.bar(categories_sales_volume,
                              x = categories_sales_volume.index, y = "Count",
                              text_auto = True,
                              title = "Number of Sales by product category")
categories_sales_fig.update_layout(yaxis_title = "Number of sales", xaxis_title = "Categories")

# Creating tabs within our app
tab1, tab2, tab3 =  st.tabs(["Sales revenue", "Sales Volume", "Salespeople"])
with tab1:
    ## Adding revenue metrics to the application
    column1, column2 = st.columns(2)
    with column1:
        st.metric(label="Sales Revenue", value=format_number(data["Preço"].sum(), 'R$'))
        st.plotly_chart(revenue_map_fig, use_container_width=True)
        st.plotly_chart(revenue_states_fig, use_container_width=True)
    with column2:
        st.metric(label="Sales Volume", value=format_number(data.shape[0]))
        st.plotly_chart(monthly_revenue_fig, use_container_width=True)
        st.plotly_chart(categories_revenue_fig, use_container_width=True)

with tab2:
    ## Adding sales volume metrics to the application
    column1, column2 = st.columns(2)
    with column1:
        st.metric(label="Sales Revenue", value=format_number(data["Preço"].sum(), 'R$'))
        st.plotly_chart(sales_map_figure, use_container_width=True)
        st.plotly_chart(sales_volume_fig, use_container_width=True)
    with column2:
        st.metric(label="Sales Volume", value=format_number(data.shape[0]))
        st.plotly_chart(monthly_sales_fig, use_container_width=True)
        st.plotly_chart(categories_sales_fig, use_container_width=True)

with tab3:
    # Creating interactions for the sellers tab
    qtt_salespeople = st.number_input(label="Salespeople amount", min_value=2, max_value=10, value=5)

    ## Adding information of salespeople to the application
    column1, column2 = st.columns(2)
    with column1:
        st.metric(label="Sales Revenue", value=format_number(data["Preço"].sum(), 'R$'))
        # Chart 5 = horizontal bar chart by salespeople revenue
        salespeople_revenue_fig = px.bar(salespeople[["sum"]].sort_values("sum", ascending=False).head(qtt_salespeople),
                                         x = "sum",
                                         y = salespeople[["sum"]].sort_values("sum", ascending=False).head(qtt_salespeople).index,
                                         text_auto = True,
                                         title = f"Top {qtt_salespeople} salespeople (revenue)")
        salespeople_revenue_fig.update_layout(yaxis_title = "Salesperson", xaxis_title = "Revenue")
        st.plotly_chart(salespeople_revenue_fig, use_container_width=True)

    with column2:
        st.metric(label="Sales Volume", value=format_number(data.shape[0]))
        # Chart 6 = horizontal bar chart by salespeople number of sales
        salespeople_sales_fig = px.bar(salespeople[["count"]].sort_values("count", ascending=False).head(qtt_salespeople),
                                       x = "count",
                                       y = salespeople[["count"]].sort_values("count", ascending=False).head(qtt_salespeople).index,
                                       text_auto = True,
                                       title = f"Top {qtt_salespeople} salespeople (number of sales)")
        salespeople_sales_fig.update_layout(yaxis_title = "Salesperson", xaxis_title = "Number of sales")
        st.plotly_chart(salespeople_sales_fig, use_container_width=True)

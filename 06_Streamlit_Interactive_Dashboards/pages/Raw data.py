# Importing libraries
import streamlit as st
import requests
import pandas as pd
import time

### Function that converts the dataframe into a CSV file, allowing it to be downloaded from the app page.
@st.cache_data
def convert_csv(df):
    return df.to_csv(index = False).encode("utf-8")

### Function that returns a success message once the download is complete on the app page.
def success_message():
    success = st.success(body = "File downloaded successfully", icon = "✅")
    time.sleep(5)
    success.empty()

# Creating a second page for the app

## Defining second page title
st.title("RAW DATA :file_folder:")

# Data from an API
url = "https://labdados.com/produtos"

# Collecting data from the API
response = requests.get(url)

# Request > JSON > Dataframe
data = pd.DataFrame.from_dict(response.json())
data["Data da Compra"] = pd.to_datetime(data["Data da Compra"], format = "%d/%m/%Y")

## Filter to select specific columns data
with st.expander("Columns"):
    columns = st.multiselect(label = "Select the columns", options = list(data.columns), default = list(data.columns))

## Creates the sidebar
st.sidebar.title("Filters")

with st.sidebar.expander("Product name"):
    ## Filter the df by product's name
    products = st.multiselect(label = "Select the products", options = list(data["Produto"].unique()), default = list(data["Produto"].unique()))

with st.sidebar.expander("Product Category"):
    ## Filter the df by products categories
    product_categories = st.multiselect(label = "Select the categories", options = list(data["Categoria do Produto"].unique()), default = list(data["Categoria do Produto"].unique()))

with st.sidebar.expander("Product price"):
    ## Filter the df by product's price
    price = st.slider(label = "Select the price", min_value = 0, max_value=5000, value = (0, 5000))

with st.sidebar.expander("Sales shipping fee"):
    ## Filter the df by shipping fee
    shipping = st.slider(label = "Shipping fee", min_value= 0, max_value = 250, value = (0, 250))

with st.sidebar.expander("Date of purchase"):
    ## Filter the df by date of purchase
    purchase_date = st.date_input(label = "Select the date", value = (data["Data da Compra"].min(), data["Data da Compra"].max()))

with st.sidebar.expander("Salespeople"):
    ## Filter the df by salesperson
    salesperson = st.multiselect(label = "Select the salespeople", options = list(data["Vendedor"].unique()), default = list(data["Vendedor"].unique()))

with st.sidebar.expander("Place of purchase"):
    ## Filter the df by place of purchase
    states = st.multiselect(label = "Select the place of purchase", options = list(data["Local da compra"].unique()), default = list(data["Local da compra"].unique()))

with st.sidebar.expander("Purchase review"):
    ## Filter the df by purchase review
    purchase_review = st.slider(label = "Select the purchase review", min_value = 1, max_value = 5, value = (1, 5))

with st.sidebar.expander("Payment method"):
    ## Filter the df by payment method
    payment_method = st.multiselect(label = "Select the payment method", options = list(data["Tipo de pagamento"].unique()), default = list(data["Tipo de pagamento"].unique()))

with st.sidebar.expander("Number of installments"):
    ## Filter the df by number of installments
    installments = st.slider(label = "Select the number of installments", min_value = 1, max_value =24 , value = (1, 24))

# Query to filter data by filter, in order to add functionality to the app's filters.
query = """
Produto in @products and \
`Categoria do Produto` in @product_categories and \
@price[0] <= Preço <= @price[1] and \
@shipping[0] <= Frete <= @shipping[1] and \
@purchase_date[0] <= `Data da Compra` <= @purchase_date[1] and \
Vendedor in @salesperson and \
`Local da compra` in @states and \
@purchase_review[0] <= `Avaliação da compra` <= @purchase_review[1] and \
`Tipo de pagamento` in @payment_method and \
@installments[0] <= `Quantidade de parcelas` <= @installments[1]
"""

filtered_data = data.query(query)

# Filtering top columns selection in order to add functionality in the app.
filtered_data = filtered_data[columns]

## Display the raw data dataframe
st.dataframe(filtered_data)

# Shows the number of rows and columns in the dataframe
st.markdown(f"The table has :blue[{filtered_data.shape[0]}] lines and :blue[{filtered_data.shape[1]}] columns")

## Creates a button to download the dataframe
st.markdown("Enter a name for the file")
col1, col2 = st.columns(2)
with col1:
    file_name = st.text_input(label = "", label_visibility = "collapsed", value = "data")
    file_name += ".csv"
with col2:
    st.download_button(label = "Download the table as a CSV file", data = convert_csv(filtered_data), file_name = file_name, mime = "text/csv", on_click = success_message)

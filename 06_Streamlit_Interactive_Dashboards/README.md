# 📈 Module 06: Interactive Dashboards with Streamlit

This folder contains the source code, multipage layout, theme configuration, and dependency specifications for an interactive sales dashboard built with **Streamlit** and deployed on Streamlit Community Cloud.

## 🚀 Live Application
* **App URL:** [Sales Dashboard on Streamlit](https://data-science-portfolio-sales-dashboard.streamlit.app/)

## 📁 Content Overview

* **`Dashboard.py`**: Main entry point of the web application, fetching sales data via API (`requests`), applying interactive sidebar filters, displaying key performance indicators (KPIs), and rendering dynamic charts with Plotly.
* **`pages/`**: Multipage navigation directory recognized natively by Streamlit.
  * `Raw data.py`: Secondary page dedicated to inspecting, filtering, and downloading the underlying tabular dataset.
* **`.streamlit/`**: Application configuration directory.
  * `config.toml`: Custom visual styling and theme settings for the dashboard interface.
* **`requirements.txt`**: Production dependencies required for cloud deployment (`streamlit`, `pandas`, `requests`, `plotly`).

## 🛠️ Tools & Libraries
* **Language:** Python 3.x

* **Web Framework:** Streamlit (1.66.1)

* **Data & API Integration:** Pandas (3.1.1), Requests (2.34.2)

* **Interactive Visualization:* Plotly (7.1.0)

## ⚙️ Running Locally

```bash
# Install dependencies
pip install -r requirements.txt

# Launch the Streamlit app
streamlit run Dashboard.py
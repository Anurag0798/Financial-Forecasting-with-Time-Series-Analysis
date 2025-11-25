# Financial Forecasting with Time Series Analysis

This project provides an interactive platform for forecasting financial market trends - specifically, S&P500 index prices - using statistical and deep learning models. It features a user-friendly Streamlit web application that empowers users to compare ARIMA and LSTM forecasts, visualize results, and experiment with custom forecast horizons.

## Features

- **End-to-End Workflow:**
  From data ingestion (using yfinance for S&P500 historical prices) to preprocessing, modeling, forecasting, and results visualization.
- **Multiple Modeling Approaches:**
  - **ARIMA**: Classical time series forecasting with statistical interpretability.
  - **LSTM**: Deep learning model using Keras for sequential data, suitable for capturing complex market patterns.
- **Interactive Web Application:**
  Developed with Streamlit for easy experimentation, visualization, and comparison of models.
- **Custom Forecasting:**
  Users can select forecast horizon (number of days) and view corresponding predictions plotted with historical data.
- **Visualization:**
  Matplotlib-based plots make comparison and trend analysis straightforward.
- **Automated Data Download:**
  Uses yfinance to fetch the latest available S&P500 historical data.

## Project Structure

```
.
├── application.py          # Main Streamlit application
├── requirements.txt        # List of required Python packages
├── README.md               # Project documentation
├── Dockerfile              # Containerization script for deployment
```

## Quick Start

### 1. Clone the Repository

```bash
git clone https://github.com/Anurag0798/Financial-Forecasting-with-Time-Series-Analysis.git

cd Financial-Forecasting-with-Time-Series-Analysis
```

### 2. (Optional) Set up a Virtual Environment

```bash
python -m venv .venv
source .venv/bin/activate     # On Windows: .venv\Scripts\activate
```

### 3. Install Dependencies

```bash
pip install -r requirements.txt
```

*Key packages:*
- streamlit
- pandas
- numpy
- scikit-learn
- matplotlib
- statsmodels
- yfinance
- keras
- tensorflow

### 4. Run the Application

```bash
streamlit run application.py
```

*Open the browser to the local Streamlit URL (default http://localhost:8501) to interact with the app.*

## How It Works

1. **Data Loading:**  
   Downloads daily closing prices for the S&P500 (symbol `^GSPC`) from 2020 to the present using yfinance.

2. **Forecasting Methods:**  
   - **ARIMA:**  
     Fits an ARIMA model to the close price series and makes predictions for a given horizon.  
   - **LSTM:**  
     Normalizes the data, creates input sequences, and trains a simple LSTM neural network (Keras). Uses sliding windows and back-transforms predictions for interpretability.

3. **User Interaction:**  
   - Select the number of days to forecast.
   - Choose the model (ARIMA or LSTM).
   - View the historic price series graph, with the forecast plotted forward.

4. **Visualization:**  
   Interactive Matplotlib plots show actual vs. predicted trends, and can be expanded/downloaded.

## Customization

- **Other Assets:** Modify `load_data()` to use a different ticker or data source.
- **Adjust Models:** Change ARIMA order or LSTM architecture in `application.py` as desired.
- **Longer Training:** Train LSTM models for more epochs (increase from the default 20 in the code) for better performance on larger/historical datasets.

## Deployment

### Docker

A Dockerfile is included for seamless production deployment.

**Build and run:**
```bash
docker build -t finance-forecast .

docker run -p 8080:8080 finance-forecast
```
*App will be available at http://localhost:8080.*

## License

MIT License added for more details.

## Contributing

Pull requests and suggestions are welcome!  
For bug reports or requests, please open an issue.  
If you use or build on this project, please ⭐ star the repository!
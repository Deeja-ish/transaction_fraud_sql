from flask import Flask, render_template
import mysql.connector
from flask_cors import CORS
import os
from dotenv import load_dotenv

load_dotenv()

app = Flask(__name__)
CORS(app)


def get_database_connection():
    conn = mysql.connector.connect(
        host = os.environ.get("DB_HOST"),
        user = os.environ.get("DB_USER"),
        password = os.environ.get("DB_PASSWORD"),
        database = os.environ.get("DB_NAME")
    )

    cursor = conn.cursor(dictionary=True)

    query_transaction_fraud = """
        WITH cleaned_transaction_logs AS (
        SELECT DISTINCT transaction_id AS new_transaction_id, LOWER(user_id) as new_user_id,
                REPLACE(REPLACE(REPLACE(REPLACE(TRIM(device_type), "mobile", "Mobile"), "Mbl", "Mobile"), 'desktop', "Desktop"), "DESKTOP", "Desktop")as new_device_type,
                REPLACE(REPLACE(REPLACE(REPLACE(TRIM(billing_country), "NIGERIA", "Nigeria"), "US", "United States"), "canada", "Canada"), "nigeria", "Nigeria")as new_billing_country,
                CAST(
                CASE WHEN purchase_amount = "invalid_amount" THEN "0.00" ELSE REPLACE(REPLACE(REPLACE(TRIM(purchase_amount), ",", ""), "$", ""), "usd", "") END AS DECIMAL(10, 2)) AS new_purchase_amount, 
                CASE WHEN transaction_timestamp LIKE "%/%" THEN STR_TO_DATE(transaction_timestamp, "%m/%d/%Y %H:%i:%s")
                    WHEN transaction_timestamp LIKE "%____-__-__%" THEN STR_TO_DATE(transaction_timestamp, "%Y-%m-%d %H:%i:%s")
                    WHEN transaction_timestamp LIKE "%__-__-___%" THEN str_to_date(transaction_timestamp, '%m-%d-%Y %H:%i:%s')
                    ELSE STR_TO_DATE(transaction_timestamp, "%Y-%m-%d %H:%i:%s") END AS new_transaction_timestamp
        FROM raw_transaction_logs
        ) 
        SELECT new_user_id, COUNT(*) AS total_transaction_per_user, 
        MIN(new_transaction_timestamp) AS first_transaction, 
        MAX(new_transaction_timestamp) AS last_transaction,
        timestampdiff(MINUTE, MIN(new_transaction_timestamp), MAX(new_transaction_timestamp)) as minutes_between
        FROM cleaned_transaction_logs
        GROUP BY new_user_id
        HAVING count(*) > 1 AND timestampdiff(MINUTE, MIN(new_transaction_timestamp), MAX(new_transaction_timestamp)) < 10;
    """

    query_country_fraud = """
        WITH cleaned_transaction_logs AS (
        SELECT DISTINCT transaction_id AS new_transaction_id, LOWER(user_id) as new_user_id,
                REPLACE(REPLACE(REPLACE(REPLACE(TRIM(device_type), "mobile", "Mobile"), "Mbl", "Mobile"), 'desktop', "Desktop"), "DESKTOP", "Desktop")as new_device_type,
                REPLACE(REPLACE(REPLACE(REPLACE(TRIM(billing_country), "NIGERIA", "Nigeria"), "US", "United States"), "canada", "Canada"), "nigeria", "Nigeria") as new_billing_country,
                CAST(
                CASE WHEN purchase_amount = "invalid_amount" THEN "0.00" ELSE REPLACE(REPLACE(REPLACE(TRIM(purchase_amount), ",", ""), "$", ""), "usd", "") END AS DECIMAL(10, 2)) AS new_purchase_amount, 
                CASE WHEN transaction_timestamp LIKE "%/%" THEN STR_TO_DATE(transaction_timestamp, "%m/%d/%Y %H:%i:%s")
                    WHEN transaction_timestamp LIKE "%____-__-__%" THEN STR_TO_DATE(transaction_timestamp, "%Y-%m-%d %H:%i:%s")
                    WHEN transaction_timestamp LIKE "%__-__-___%" THEN str_to_date(transaction_timestamp, '%m-%d-%Y %H:%i:%s')
                    ELSE STR_TO_DATE(transaction_timestamp, "%Y-%m-%d %H:%i:%s") END AS new_transaction_timestamp
        FROM raw_transaction_logs
        ) 
        SELECT t1.new_user_id, t1.new_billing_country as country1, 
        t2.new_billing_country as country2,
        t1.new_transaction_timestamp as transaction_1, 
        t2.new_transaction_timestamp as transaction_2,
        TIMESTAMPDIFF(MINUTE, t1.new_transaction_timestamp, t2.new_transaction_timestamp) AS minutes_diff
        FROM cleaned_transaction_logs t1
        JOIN cleaned_transaction_logs t2 ON t1.new_user_id = t2.new_user_id AND t1.new_billing_country <> t2.new_billing_country 
        AND t1.new_transaction_timestamp <> t2.new_transaction_timestamp
        WHERE TIMESTAMPDIFF(MINUTE, t1.new_transaction_timestamp, t2.new_transaction_timestamp) <= 30
    """

    cursor.execute(query_transaction_fraud)
    transaction_fraud = cursor.fetchall()

    cursor.execute(query_country_fraud)
    country_fraud = cursor.fetchall()

    cursor.close()
    conn.close()
    return transaction_fraud, country_fraud

@app.route("/")
def show_results():
    transaction_fraud, country_fraud = get_database_connection()

    return render_template("dashboard.html", transaction_fraud=transaction_fraud, country_fraud=country_fraud)

if __name__ == "__main__" :
    app.run(debug=True)
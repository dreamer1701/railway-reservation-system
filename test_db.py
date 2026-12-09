from config import get_db_connection

try:
    connection = get_db_connection()

    print("MySQL connected successfully!")
    print("Database:", connection.database)

    connection.close()
    print("Connection closed successfully!")

except Exception as error:
    print("Connection failed:", error)
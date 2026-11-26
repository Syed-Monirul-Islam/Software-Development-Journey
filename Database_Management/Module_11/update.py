import mysql.connector

db_name ="python_test_db"

mydbconnection =mysql.connector.connect(
     host ="localhost",
        user ="root",
        passwd = "admin123",
        database =db_name
    
)

mycursor = mydbconnection.cursor()

sqlquery = """
           UPDATE Student
           SET Name = 'Toni'
           WHERE Name = 'Moni'
           """

mycursor.execute(sqlquery)
mydbconnection.commit()
print("Update table successfull")
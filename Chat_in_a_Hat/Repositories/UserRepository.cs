using System.Configuration;
using System.Data.SQLite;

public class UserRepository
{
    private readonly string connectionString =
        ConfigurationManager.ConnectionStrings["SQLiteConnection"].ConnectionString;
    public void TestConnection()
    {
        using (SQLiteConnection connection = new SQLiteConnection(connectionString))
        {
            connection.Open();

            // If no exception is thrown, the connection worked.

            connection.Close();
        }
    }

}
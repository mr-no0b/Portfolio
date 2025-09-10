using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class DbTester : System.Web.UI.Page
{
    // Try to read connection string from Web.config; fallback to inline value if missing
    private readonly string _connString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (string.IsNullOrEmpty(_connString))
        {
            // initialize from config on first load
            var cs = ConfigurationManager.ConnectionStrings["PortfolioDB"]?.ConnectionString;
            if (!string.IsNullOrEmpty(cs))
            {
                // set backing field via reflection-like assignment (constructor not available here)
                System.Reflection.FieldInfo f = this.GetType().GetField("_connString", System.Reflection.BindingFlags.NonPublic | System.Reflection.BindingFlags.Instance);
                if (f != null) f.SetValue(this, cs);
            }
        }
    }

    public DbTester()
    {
        // default fallback (kept as last-resort inline string)
        _connString = "Server=localhost,1433;Database=PortfolioDB;User Id=sa;Password=Raihan2107065.;TrustServerCertificate=True;";
    var cs = ConfigurationManager.ConnectionStrings["DefaultConnection"]?.ConnectionString;
        if (!string.IsNullOrEmpty(cs)) _connString = cs;
    }

    protected void btnCheckConnection_Click(object sender, EventArgs e)
    {
        try
        {
            using (var conn = new SqlConnection(_connString))
            {
                conn.Open();
                // Get server version and database
                string serverVersion = conn.ServerVersion;
                string database = conn.Database;
                lblStatus.Text = $"Connection OK. Server version: {serverVersion}; Database: {database}";
            }
        }
        catch (Exception ex)
        {
            lblStatus.Text = "Connection failed: " + ex.Message;
            // include inner exception details if present
            if (ex.InnerException != null) lblStatus.Text += " | " + ex.InnerException.Message;
        }
    }

    protected void btnCreateTable_Click(object sender, EventArgs e)
    {
        string sql = @"
IF NOT EXISTS (SELECT * FROM sys.objects WHERE object_id = OBJECT_ID(N'[dbo].[TestItems]') AND type in (N'U'))
BEGIN
    CREATE TABLE [dbo].[TestItems] (
        [Id] INT IDENTITY(1,1) PRIMARY KEY,
        [Name] NVARCHAR(100) NOT NULL,
        [CreatedAt] DATETIME DEFAULT(GETUTCDATE())
    );
END
";

        ExecuteNonQuery(sql, "Create table completed.");
    }

    protected void btnInsert_Click(object sender, EventArgs e)
    {
        string sql = "INSERT INTO dbo.TestItems (Name) VALUES (@name);";
        using (var conn = new SqlConnection(_connString))
        using (var cmd = new SqlCommand(sql, conn))
        {
            cmd.Parameters.AddWithValue("@name", "Test item " + DateTime.UtcNow.ToString("s"));
            try
            {
                conn.Open();
                int affected = cmd.ExecuteNonQuery();
                lblStatus.Text = $"Inserted {affected} row(s).";
            }
            catch (Exception ex)
            {
                lblStatus.Text = "Insert failed: " + ex.Message;
            }
        }
    }

    protected void btnQuery_Click(object sender, EventArgs e)
    {
        string sql = "SELECT Id, Name, CreatedAt FROM dbo.TestItems ORDER BY Id DESC;";
        using (var conn = new SqlConnection(_connString))
        using (var cmd = new SqlCommand(sql, conn))
        {
            try
            {
                conn.Open();
                using (var reader = cmd.ExecuteReader())
                {
                    System.Text.StringBuilder sb = new System.Text.StringBuilder();
                    sb.AppendLine("Id\tName\tCreatedAt");
                    while (reader.Read())
                    {
                        sb.AppendLine($"{reader.GetInt32(0)}\t{reader.GetString(1)}\t{reader.GetDateTime(2):u}");
                    }
                    litResults.Text = "<div class=\"results\">" + Server.HtmlEncode(sb.ToString()).Replace("\n", "<br />") + "</div>";
                    lblStatus.Text = "Query completed.";
                }
            }
            catch (Exception ex)
            {
                lblStatus.Text = "Query failed: " + ex.Message;
                litResults.Text = string.Empty;
            }
        }
    }

    protected void btnDelete_Click(object sender, EventArgs e)
    {
        string sql = "DELETE FROM dbo.TestItems;";
        ExecuteNonQuery(sql, "Delete completed (all rows removed).");
    }

    private void ExecuteNonQuery(string sql, string successMessage)
    {
        using (var conn = new SqlConnection(_connString))
        using (var cmd = new SqlCommand(sql, conn))
        {
            try
            {
                conn.Open();
                cmd.ExecuteNonQuery();
                lblStatus.Text = successMessage;
                litResults.Text = string.Empty;
            }
            catch (Exception ex)
            {
                lblStatus.Text = successMessage + " Failed: " + ex.Message;
            }
        }
    }
}

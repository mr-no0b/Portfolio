using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI;
public partial class Portfolio : System.Web.UI.Page
{
    private readonly string _connString;
    public Portfolio()
    {
        _connString = ConfigurationManager.ConnectionStrings["DefaultConnection"]?.ConnectionString
            ?? "Server=localhost,1433;Database=PortfolioDB;User Id=sa;Password=Raihan2107065.;";
    }
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadPortfolio();
        }
    }
    private void LoadPortfolio()
    {
        using (var conn = new SqlConnection(_connString))
        {
            conn.Open();
            // Hero
            using (var cmd = new SqlCommand("SELECT TOP(1) FullName, Title FROM dbo.Hero ORDER BY Id DESC", conn))
            using (var r = cmd.ExecuteReader())
            {
                if (r.Read())
                {
                    litHero.Text = Server.HtmlEncode(r.GetString(0));
                    litDescription.Text = Server.HtmlEncode(r.IsDBNull(1) ? string.Empty : r.GetString(1));
                }
            }
            // Education
            using (var cmd = new SqlCommand("SELECT Institution, Degree, Details, OrderIndex FROM dbo.Education ORDER BY OrderIndex", conn))
            using (var da = new SqlDataAdapter(cmd))
            {
                var dt = new DataTable();
                da.Fill(dt);
                repEducation.DataSource = dt;
                repEducation.DataBind();
            }
            // Experience
            using (var cmd = new SqlCommand("SELECT Organization, Role, Description, OrderIndex FROM dbo.Experience ORDER BY OrderIndex", conn))
            using (var da = new SqlDataAdapter(cmd))
            {
                var dt = new DataTable();
                da.Fill(dt);
                repExperience.DataSource = dt;
                repExperience.DataBind();
            }
            // Achievements
            using (var cmd = new SqlCommand("SELECT Title, Event, Team, Details, OrderIndex FROM dbo.Achievements ORDER BY OrderIndex", conn))
            using (var da = new SqlDataAdapter(cmd))
            {
                var dt = new DataTable();
                da.Fill(dt);
                repAchievements.DataSource = dt;
                repAchievements.DataBind();
            }
            // Contact
            using (var cmd = new SqlCommand("SELECT TOP(1) Email, Phone, LinkedIn, Other FROM dbo.Contact ORDER BY Id DESC", conn))
            using (var r = cmd.ExecuteReader())
            {
                if (r.Read())
                {
                    string contactHtml = "";
                    if (!r.IsDBNull(0)) contactHtml += "Email: " + Server.HtmlEncode(r.GetString(0)) + "<br/>";
                    if (!r.IsDBNull(1)) contactHtml += "Phone: " + Server.HtmlEncode(r.GetString(1)) + "<br/>";
                    if (!r.IsDBNull(2)) 
                    {
                        string linkedinUrl = Server.HtmlEncode(r.GetString(2));
                        contactHtml += "LinkedIn: <a href='" + linkedinUrl + "' target='_blank'>" + linkedinUrl + "</a><br/>";
                    }
                    if (!r.IsDBNull(3)) contactHtml += Server.HtmlEncode(r.GetString(3));
                    litContact.Text = contactHtml;
                }
            }
        }
    }
}
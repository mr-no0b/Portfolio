using System;

public partial class AdminLogin : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
    }

    protected void btnLogin_Click(object sender, EventArgs e)
    {
        string user = txtUser.Text?.Trim();
        string pass = txtPass.Text?.Trim();
        if (user == "admin" && pass == "admin")
        {
            Session["isAdmin"] = true;
            Response.Redirect("AdminPanel.aspx");
        }
        else
        {
            lblMessage.Text = "Invalid credentials.";
        }
    }
}

using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
public partial class AdminPanel : System.Web.UI.Page
{
    private readonly string _conn = ConfigurationManager.ConnectionStrings["DefaultConnection"]?.ConnectionString;
    
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["isAdmin"] == null || !(bool)Session["isAdmin"]) Response.Redirect("AdminLogin.aspx");
        
        // Maintain scroll position on postback
        Page.MaintainScrollPositionOnPostBack = true;
        
        if (!IsPostBack) LoadAll();
    }
    
    // Handle ModeChanging to avoid unhandled ModeChanging exceptions from FormView
    protected void fvHero_ModeChanging(object sender, System.Web.UI.WebControls.FormViewModeEventArgs e)
    {
        // Apply the requested mode then rebind so templates are available
        fvHero.ChangeMode(e.NewMode);
        LoadAll();
    }
    
    private void LoadAll()
    {
        // Hero
        using (var conn = new SqlConnection(_conn))
        using (var cmd = new SqlCommand("SELECT TOP(1) * FROM dbo.Hero ORDER BY Id DESC", conn))
        using (var da = new SqlDataAdapter(cmd))
        {
            var dt = new DataTable(); da.Fill(dt);
            fvHero.DataSource = dt; fvHero.DataBind();
        }
        
        // Education
        using (var conn = new SqlConnection(_conn))
        using (var cmd = new SqlCommand("SELECT Id, Institution, Degree, Details, OrderIndex FROM dbo.Education ORDER BY OrderIndex, Id", conn))
        using (var da = new SqlDataAdapter(cmd))
        {
            var dt = new DataTable(); da.Fill(dt);
            gvEducation.DataSource = dt; gvEducation.DataBind();
        }
        
        // Experience
        using (var conn = new SqlConnection(_conn))
        using (var cmd = new SqlCommand("SELECT Id, Organization, Role, Description, OrderIndex FROM dbo.Experience ORDER BY OrderIndex, Id", conn))
        using (var da = new SqlDataAdapter(cmd))
        {
            var dt = new DataTable(); da.Fill(dt);
            gvExperience.DataSource = dt; gvExperience.DataBind();
        }
        
        // Achievements
        using (var conn = new SqlConnection(_conn))
        using (var cmd = new SqlCommand("SELECT Id, Title, Event, Team, OrderIndex FROM dbo.Achievements ORDER BY OrderIndex, Id", conn))
        using (var da = new SqlDataAdapter(cmd))
        {
            var dt = new DataTable(); da.Fill(dt);
            gvAchievements.DataSource = dt; gvAchievements.DataBind();
        }
        
        // Contact
        using (var conn = new SqlConnection(_conn))
        using (var cmd = new SqlCommand("SELECT TOP(1) * FROM dbo.Contact ORDER BY Id DESC", conn))
        using (var da = new SqlDataAdapter(cmd))
        {
            var dt = new DataTable(); da.Fill(dt);
            if (dt.Rows.Count > 0)
            {
                var row = dt.Rows[0];
                lblEmail.Text = row["Email"] != DBNull.Value ? row["Email"].ToString() : "";
                lblPhone.Text = row["Phone"] != DBNull.Value ? row["Phone"].ToString() : "";
                lblLinkedIn.Text = row["LinkedIn"] != DBNull.Value ? row["LinkedIn"].ToString() : "";
                
                txtEmail.Text = row["Email"] != DBNull.Value ? row["Email"].ToString() : "";
                txtPhone.Text = row["Phone"] != DBNull.Value ? row["Phone"].ToString() : "";
                txtLinkedIn.Text = row["LinkedIn"] != DBNull.Value ? row["LinkedIn"].ToString() : "";
            }
        }
    }
    
    protected void btnLogout_Click(object sender, EventArgs e)
    {
        Session.Remove("isAdmin");
        Response.Redirect("AdminLogin.aspx");
    }
    
    // Hero formview
    protected void fvHero_ItemCommand(object sender, System.Web.UI.WebControls.FormViewCommandEventArgs e)
    {
        if (e.CommandName == "Edit")
        {
            // switch to edit mode and rebind so EditItemTemplate controls are created
            fvHero.ChangeMode(System.Web.UI.WebControls.FormViewMode.Edit);
            LoadAll();
            return;
        }
        if (e.CommandName == "Cancel")
        {
            fvHero.ChangeMode(System.Web.UI.WebControls.FormViewMode.ReadOnly);
            LoadAll();
            return;
        }
        if (e.CommandName == "Update" || e.CommandName == "DoUpdate")
        {
            var txtFull = fvHero.FindControl("txtFullName") as System.Web.UI.WebControls.TextBox;
            var txtTitle = fvHero.FindControl("txtTitle") as System.Web.UI.WebControls.TextBox;
            var full = txtFull != null ? txtFull.Text : string.Empty;
            var title = txtTitle != null ? txtTitle.Text : string.Empty;
            using (var conn = new SqlConnection(_conn))
            using (var cmd = new SqlCommand("IF EXISTS(SELECT 1 FROM dbo.Hero) UPDATE dbo.Hero SET FullName=@full,Title=@title ELSE INSERT dbo.Hero(FullName,Title) VALUES(@full,@title)", conn))
            {
                cmd.Parameters.AddWithValue("@full", full);
                cmd.Parameters.AddWithValue("@title", title);
                conn.Open(); cmd.ExecuteNonQuery();
            }
            fvHero.ChangeMode(System.Web.UI.WebControls.FormViewMode.ReadOnly);
            LoadAll();
        }
    }
    
    // Education CRUD
    protected void btnSaveEducation_Click(object sender, EventArgs e)
    {
        using (var conn = new SqlConnection(_conn))
        using (var cmd = new SqlCommand("INSERT INTO dbo.Education (Institution,Degree,Details,OrderIndex) VALUES(@i,@d,@dt,0)", conn))
        {
            cmd.Parameters.AddWithValue("@i", txtNewInstitution.Text);
            cmd.Parameters.AddWithValue("@d", txtNewDegree.Text);
            cmd.Parameters.AddWithValue("@dt", txtNewDetails.Text);
            conn.Open(); cmd.ExecuteNonQuery();
        }
        
        // Store scroll position with error handling
        try
        {
            string scrollPos = Request.Form["__SCROLLPOSITIONY"];
            if (!string.IsNullOrEmpty(scrollPos))
            {
                int scrollPosition = Convert.ToInt32(scrollPos);
                Session["ScrollPosition"] = scrollPosition;
            }
        }
        catch (Exception)
        {
            // If conversion fails, we'll just ignore it
        }
        
        // Use JavaScript to maintain scroll position
        ClientScript.RegisterStartupScript(this.GetType(), "CloseModal", "closeModal('educationModal');", true);
        
        LoadAll();
    }
    
    protected void gvEducation_RowEditing(object sender, System.Web.UI.WebControls.GridViewEditEventArgs e) { gvEducation.EditIndex = e.NewEditIndex; LoadAll(); }
    protected void gvEducation_RowCancelingEdit(object sender, System.Web.UI.WebControls.GridViewCancelEditEventArgs e) { gvEducation.EditIndex = -1; LoadAll(); }
    
    protected void gvEducation_RowUpdating(object sender, System.Web.UI.WebControls.GridViewUpdateEventArgs e)
    {
        int id = (int)gvEducation.DataKeys[e.RowIndex].Value;
        var row = gvEducation.Rows[e.RowIndex];
        string inst = ((System.Web.UI.WebControls.TextBox)row.Cells[1].Controls[0]).Text;
        string deg = ((System.Web.UI.WebControls.TextBox)row.Cells[2].Controls[0]).Text;
        string det = ((System.Web.UI.WebControls.TextBox)row.Cells[3].Controls[0]).Text;
        using (var conn = new SqlConnection(_conn))
        using (var cmd = new SqlCommand("UPDATE dbo.Education SET Institution=@i,Degree=@d,Details=@dt WHERE Id=@id", conn))
        {
            cmd.Parameters.AddWithValue("@i", inst);
            cmd.Parameters.AddWithValue("@d", deg);
            cmd.Parameters.AddWithValue("@dt", det);
            cmd.Parameters.AddWithValue("@id", id);
            conn.Open(); cmd.ExecuteNonQuery();
        }
        gvEducation.EditIndex = -1; LoadAll();
    }
    
    protected void gvEducation_RowDeleting(object sender, System.Web.UI.WebControls.GridViewDeleteEventArgs e)
    {
        int id = (int)gvEducation.DataKeys[e.RowIndex].Value;
        using (var conn = new SqlConnection(_conn))
        using (var cmd = new SqlCommand("DELETE FROM dbo.Education WHERE Id=@id", conn)) { cmd.Parameters.AddWithValue("@id", id); conn.Open(); cmd.ExecuteNonQuery(); }
        LoadAll();
    }
    
    // Experience CRUD
    protected void btnSaveExperience_Click(object sender, EventArgs e)
    {
        using (var conn = new SqlConnection(_conn))
        using (var cmd = new SqlCommand("INSERT INTO dbo.Experience (Organization,Role,Description,OrderIndex) VALUES(@o,@r,@d,0)", conn))
        {
            cmd.Parameters.AddWithValue("@o", txtNewOrg.Text);
            cmd.Parameters.AddWithValue("@r", txtNewRole.Text);
            cmd.Parameters.AddWithValue("@d", txtNewExpDesc.Text);
            conn.Open(); cmd.ExecuteNonQuery();
        }
        
        // Store scroll position with error handling
        try
        {
            string scrollPos = Request.Form["__SCROLLPOSITIONY"];
            if (!string.IsNullOrEmpty(scrollPos))
            {
                int scrollPosition = Convert.ToInt32(scrollPos);
                Session["ScrollPosition"] = scrollPosition;
            }
        }
        catch (Exception)
        {
            // If conversion fails, we'll just ignore it
        }
        
        // Use JavaScript to maintain scroll position
        ClientScript.RegisterStartupScript(this.GetType(), "CloseModal", "closeModal('experienceModal');", true);
        
        LoadAll();
    }
    
    protected void gvExperience_RowEditing(object sender, System.Web.UI.WebControls.GridViewEditEventArgs e) { gvExperience.EditIndex = e.NewEditIndex; LoadAll(); }
    protected void gvExperience_RowCancelingEdit(object sender, System.Web.UI.WebControls.GridViewCancelEditEventArgs e) { gvExperience.EditIndex = -1; LoadAll(); }
    
    protected void gvExperience_RowUpdating(object sender, System.Web.UI.WebControls.GridViewUpdateEventArgs e)
    {
        int id = (int)gvExperience.DataKeys[e.RowIndex].Value;
        var row = gvExperience.Rows[e.RowIndex];
        string org = ((System.Web.UI.WebControls.TextBox)row.Cells[1].Controls[0]).Text;
        string role = ((System.Web.UI.WebControls.TextBox)row.Cells[2].Controls[0]).Text;
        string desc = ((System.Web.UI.WebControls.TextBox)row.Cells[3].Controls[0]).Text;
        using (var conn = new SqlConnection(_conn))
        using (var cmd = new SqlCommand("UPDATE dbo.Experience SET Organization=@o,Role=@r,Description=@d WHERE Id=@id", conn))
        {
            cmd.Parameters.AddWithValue("@o", org);
            cmd.Parameters.AddWithValue("@r", role);
            cmd.Parameters.AddWithValue("@d", desc);
            cmd.Parameters.AddWithValue("@id", id);
            conn.Open(); cmd.ExecuteNonQuery();
        }
        gvExperience.EditIndex = -1; LoadAll();
    }
    
    protected void gvExperience_RowDeleting(object sender, System.Web.UI.WebControls.GridViewDeleteEventArgs e)
    {
        int id = (int)gvExperience.DataKeys[e.RowIndex].Value;
        using (var conn = new SqlConnection(_conn))
        using (var cmd = new SqlCommand("DELETE FROM dbo.Experience WHERE Id=@id", conn)) { cmd.Parameters.AddWithValue("@id", id); conn.Open(); cmd.ExecuteNonQuery(); }
        LoadAll();
    }
    
    // Achievements CRUD
    protected void btnSaveAchievement_Click(object sender, EventArgs e)
    {
        using (var conn = new SqlConnection(_conn))
        using (var cmd = new SqlCommand("INSERT INTO dbo.Achievements (Title,Event,Team,OrderIndex) VALUES(@t,@ev,@tm,0)", conn))
        {
            cmd.Parameters.AddWithValue("@t", txtNewAchTitle.Text);
            cmd.Parameters.AddWithValue("@ev", txtNewAchEvent.Text);
            cmd.Parameters.AddWithValue("@tm", txtNewAchTeam.Text);
            conn.Open(); cmd.ExecuteNonQuery();
        }
        
        // Store scroll position with error handling
        try
        {
            string scrollPos = Request.Form["__SCROLLPOSITIONY"];
            if (!string.IsNullOrEmpty(scrollPos))
            {
                int scrollPosition = Convert.ToInt32(scrollPos);
                Session["ScrollPosition"] = scrollPosition;
            }
        }
        catch (Exception)
        {
            // If conversion fails, we'll just ignore it
        }
        
        // Use JavaScript to maintain scroll position
        ClientScript.RegisterStartupScript(this.GetType(), "CloseModal", "closeModal('achievementModal');", true);
        
        LoadAll();
    }
    
    protected void gvAchievements_RowEditing(object sender, System.Web.UI.WebControls.GridViewEditEventArgs e) { gvAchievements.EditIndex = e.NewEditIndex; LoadAll(); }
    protected void gvAchievements_RowCancelingEdit(object sender, System.Web.UI.WebControls.GridViewCancelEditEventArgs e) { gvAchievements.EditIndex = -1; LoadAll(); }
    
    protected void gvAchievements_RowUpdating(object sender, System.Web.UI.WebControls.GridViewUpdateEventArgs e)
    {
        int id = (int)gvAchievements.DataKeys[e.RowIndex].Value;
        var row = gvAchievements.Rows[e.RowIndex];
        string title = ((System.Web.UI.WebControls.TextBox)row.Cells[1].Controls[0]).Text;
        string ev = ((System.Web.UI.WebControls.TextBox)row.Cells[2].Controls[0]).Text;
        string tm = ((System.Web.UI.WebControls.TextBox)row.Cells[3].Controls[0]).Text;
        using (var conn = new SqlConnection(_conn))
        using (var cmd = new SqlCommand("UPDATE dbo.Achievements SET Title=@t,Event=@ev,Team=@tm WHERE Id=@id", conn))
        {
            cmd.Parameters.AddWithValue("@t", title);
            cmd.Parameters.AddWithValue("@ev", ev);
            cmd.Parameters.AddWithValue("@tm", tm);
            cmd.Parameters.AddWithValue("@id", id);
            conn.Open(); cmd.ExecuteNonQuery();
        }
        gvAchievements.EditIndex = -1; LoadAll();
    }
    
    protected void gvAchievements_RowDeleting(object sender, System.Web.UI.WebControls.GridViewDeleteEventArgs e)
    {
        int id = (int)gvAchievements.DataKeys[e.RowIndex].Value;
        using (var conn = new SqlConnection(_conn))
        using (var cmd = new SqlCommand("DELETE FROM dbo.Achievements WHERE Id=@id", conn)) { cmd.Parameters.AddWithValue("@id", id); conn.Open(); cmd.ExecuteNonQuery(); }
        LoadAll();
    }
    
    // Contact field editing methods
    protected void lnkEditEmail_Click(object sender, EventArgs e)
    {
        // Show email textbox and hide label
        lblEmail.Style.Add("display", "none");
        txtEmail.Style.Add("display", "block");
        // Show save/cancel buttons
        btnSaveEmail.Style.Add("display", "inline-block");
        btnCancelEmail.Style.Add("display", "inline-block");
    }

    protected void btnSaveEmail_Click(object sender, EventArgs e)
    {
        string email = txtEmail.Text;
        using (var conn = new SqlConnection(_conn))
        using (var cmd = new SqlCommand("IF EXISTS(SELECT 1 FROM dbo.Contact) UPDATE dbo.Contact SET Email=@e ELSE INSERT dbo.Contact(Email) VALUES(@e)", conn))
        {
            cmd.Parameters.AddWithValue("@e", (object)email ?? DBNull.Value);
            conn.Open(); cmd.ExecuteNonQuery();
        }
        // Reset to view mode
        ResetContactField("Email");
        LoadAll();
    }

    protected void btnCancelEmail_Click(object sender, EventArgs e)
    {
        // Reset to view mode without saving
        ResetContactField("Email");
    }

    protected void lnkEditPhone_Click(object sender, EventArgs e)
    {
        // Show phone textbox and hide label
        lblPhone.Style.Add("display", "none");
        txtPhone.Style.Add("display", "block");
        // Show save/cancel buttons
        btnSavePhone.Style.Add("display", "inline-block");
        btnCancelPhone.Style.Add("display", "inline-block");
    }

    protected void btnSavePhone_Click(object sender, EventArgs e)
    {
        string phone = txtPhone.Text;
        using (var conn = new SqlConnection(_conn))
        using (var cmd = new SqlCommand("IF EXISTS(SELECT 1 FROM dbo.Contact) UPDATE dbo.Contact SET Phone=@p ELSE INSERT dbo.Contact(Phone) VALUES(@p)", conn))
        {
            cmd.Parameters.AddWithValue("@p", (object)phone ?? DBNull.Value);
            conn.Open(); cmd.ExecuteNonQuery();
        }
        // Reset to view mode
        ResetContactField("Phone");
        LoadAll();
    }

    protected void btnCancelPhone_Click(object sender, EventArgs e)
    {
        // Reset to view mode without saving
        ResetContactField("Phone");
    }

    protected void lnkEditLinkedIn_Click(object sender, EventArgs e)
    {
        // Show LinkedIn textbox and hide label
        lblLinkedIn.Style.Add("display", "none");
        txtLinkedIn.Style.Add("display", "block");
        // Show save/cancel buttons
        btnSaveLinkedIn.Style.Add("display", "inline-block");
        btnCancelLinkedIn.Style.Add("display", "inline-block");
    }

    protected void btnSaveLinkedIn_Click(object sender, EventArgs e)
    {
        string linkedin = txtLinkedIn.Text;
        using (var conn = new SqlConnection(_conn))
        using (var cmd = new SqlCommand("IF EXISTS(SELECT 1 FROM dbo.Contact) UPDATE dbo.Contact SET LinkedIn=@l ELSE INSERT dbo.Contact(LinkedIn) VALUES(@l)", conn))
        {
            cmd.Parameters.AddWithValue("@l", (object)linkedin ?? DBNull.Value);
            conn.Open(); cmd.ExecuteNonQuery();
        }
        // Reset to view mode
        ResetContactField("LinkedIn");
        LoadAll();
    }

    protected void btnCancelLinkedIn_Click(object sender, EventArgs e)
    {
        // Reset to view mode without saving
        ResetContactField("LinkedIn");
    }

    private void ResetContactField(string fieldName)
    {
        switch (fieldName)
        {
            case "Email":
                lblEmail.Style.Add("display", "block");
                txtEmail.Style.Add("display", "none");
                btnSaveEmail.Style.Add("display", "none");
                btnCancelEmail.Style.Add("display", "none");
                break;
            case "Phone":
                lblPhone.Style.Add("display", "block");
                txtPhone.Style.Add("display", "none");
                btnSavePhone.Style.Add("display", "none");
                btnCancelPhone.Style.Add("display", "none");
                break;
            case "LinkedIn":
                lblLinkedIn.Style.Add("display", "block");
                txtLinkedIn.Style.Add("display", "none");
                btnSaveLinkedIn.Style.Add("display", "none");
                btnCancelLinkedIn.Style.Add("display", "none");
                break;
        }
    }
}
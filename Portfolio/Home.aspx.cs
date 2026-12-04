using System;
using System.Collections.Generic;
using System.Configuration;
using System.Net;
using System.Net.Mail;
using System.Text;
using System.Text.RegularExpressions;
using System.Web;

namespace Portfolio
{
    public partial class Home : System.Web.UI.Page
    {
        // ====== EDIT THESE ======
        protected string DeveloperName { get { return HttpUtility.HtmlEncode("Your Name"); } }
        protected string Initials { get { return "YN"; } }
        protected int YearsOfExperience { get { return 2; } }
        // ========================

        public class Skill { public string Name { get; set; } public string Group { get; set; } public int Level { get; set; } }
        public class Project { public string Title { get; set; } public string Description { get; set; } public string Stack { get; set; } public string Url { get; set; } }
        public class Job { public string Role { get; set; } public string Company { get; set; } public string Period { get; set; } public string[] Points { get; set; } }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                rptSkills.DataSource = GetSkills();
                rptSkills.DataBind();

                rptProjects.DataSource = GetProjects();
                rptProjects.DataBind();

                rptExperience.DataSource = GetExperience();
                rptExperience.DataBind();
            }
        }

        private static List<Skill> GetSkills()
        {
            return new List<Skill>
            {
                new Skill { Name = "C# / .NET",              Group = "Backend",  Level = 90 },
                new Skill { Name = "ASP.NET Web Forms/MVC",  Group = "Backend",  Level = 88 },
                new Skill { Name = "Web API / REST",         Group = "Backend",  Level = 85 },
                new Skill { Name = "SQL Server / EF",        Group = "Database", Level = 82 },
                new Skill { Name = "JavaScript / jQuery",    Group = "Frontend", Level = 80 },
                new Skill { Name = "Angular / React",        Group = "Frontend", Level = 65 },
                new Skill { Name = "Git / Azure DevOps",     Group = "Tools",    Level = 75 }
            };
        }

        private static List<Project> GetProjects()
        {
            return new List<Project>
            {
                new Project {
                    Title = "Inventory Management System",
                    Description = "Role-based stock tracking with barcode scanning, low-stock alerts and Excel export.",
                    Stack = "ASP.NET MVC, SQL Server, Entity Framework",
                    Url = "https://github.com/your-username/inventory" },
                new Project {
                    Title = "Employee Self-Service Portal",
                    Description = "Leave, attendance and payslip portal with approval workflows and email notifications.",
                    Stack = "ASP.NET Web Forms, C#, ADO.NET",
                    Url = "https://github.com/your-username/hr-portal" },
                new Project {
                    Title = "Orders REST API",
                    Description = "JWT-secured Web API with pagination, validation, logging and Swagger docs.",
                    Stack = "ASP.NET Core, Web API, JWT, Swagger",
                    Url = "https://github.com/your-username/orders-api" }
            };
        }

        private static List<Job> GetExperience()
        {
            return new List<Job>
            {
                new Job {
                    Role = "Full Stack .NET Developer", Company = "Company Name", Period = "2023 - Present",
                    Points = new[] {
                        "Built and maintained ASP.NET and Web API modules used by 500+ users.",
                        "Cut report load time by 60% with indexed queries and stored procedures.",
                        "Worked with QA and product in agile sprints, shipping bi-weekly releases." } },
                new Job {
                    Role = "Junior .NET Developer", Company = "Previous Company", Period = "2022 - 2023",
                    Points = new[] {
                        "Developed CRUD screens, validations and reports in ASP.NET Web Forms.",
                        "Fixed production bugs and wrote unit tests for core business logic." } }
            };
        }

        // Helpers used from the .aspx (all output is HTML-encoded)
        protected string RenderTags(string stack)
        {
            var sb = new StringBuilder();
            if (!string.IsNullOrEmpty(stack))
            {
                foreach (var t in stack.Split(','))
                {
                    var trimmed = t.Trim();
                    if (trimmed.Length == 0) continue;
                    sb.Append("<li>").Append(HttpUtility.HtmlEncode(trimmed)).Append("</li>");
                }
            }
            return sb.ToString();
        }

        protected string RenderPoints(string[] points)
        {
            var sb = new StringBuilder();
            if (points != null)
            {
                foreach (var p in points)
                    sb.Append("<li>").Append(HttpUtility.HtmlEncode(p)).Append("</li>");
            }
            return sb.ToString();
        }

        // Contact form
        protected void btnSend_Click(object sender, EventArgs e)
        {
            string name = txtName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string message = txtMessage.Text.Trim();

            if (name.Length == 0 || message.Length == 0 ||
                !Regex.IsMatch(email, @"^[^@\s]+@[^@\s]+\.[^@\s]+$"))
            {
                ShowStatus("Please enter your name, a valid email and a message.", false);
                return;
            }

            try
            {
                var s = ConfigurationManager.AppSettings;
                using (var mail = new MailMessage())
                using (var smtp = new SmtpClient(s["SmtpHost"], int.Parse(s["SmtpPort"])))
                {
                    mail.From = new MailAddress(s["SmtpUser"], "Portfolio Contact");
                    mail.To.Add(s["ContactTo"]);
                    mail.ReplyToList.Add(new MailAddress(email, name));
                    mail.Subject = "Portfolio message from " + name;
                    mail.Body = string.Format("Name: {0}\nEmail: {1}\n\n{2}", name, email, message);

                    smtp.EnableSsl = true;
                    smtp.Credentials = new NetworkCredential(s["SmtpUser"], s["SmtpPassword"]);
                    smtp.Send(mail);
                }

                txtName.Text = txtEmail.Text = txtMessage.Text = string.Empty;
                ShowStatus("Thanks! Your message is on its way.", true);
            }
            catch (Exception)
            {
                // Log the exception here (NLog, Serilog, Elmah...)
                ShowStatus("Couldn't send your message. Please email me directly.", false);
            }
        }

        private void ShowStatus(string text, bool ok)
        {
            lblStatus.Text = text;
            lblStatus.CssClass = ok ? "status ok" : "status err";
        }
    }
}
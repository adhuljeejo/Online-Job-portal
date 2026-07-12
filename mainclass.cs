using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

using System.Linq;
using System.Web;

namespace job
{
    public class MainClass : connectionclass
    {
        public void insertjobpost(string title, string description,string company, string location, string qualification, string jobtype,string cid, string salary, string experience, string postedate, string deadline)
        {
            SqlCommand cmd = new SqlCommand("insert into  jobpost(title,description,company,location,qualification,jobtype,cid,salary,experience,postedate,deadline,status) values(@title,@description,@company,@location,@qualification,@jobtype,@cid,@salary,@experience,@postedate,@deadline,1)", sqlcon);
            cmd.Parameters.AddWithValue("@title", title);
            cmd.Parameters.AddWithValue("@description", description);
            cmd.Parameters.AddWithValue("@company", company);
            cmd.Parameters.AddWithValue("@location", location);
            cmd.Parameters.AddWithValue("@qualification", qualification);
            cmd.Parameters.AddWithValue("@jobtype", jobtype);
            cmd.Parameters.AddWithValue("@cid", cid);
            cmd.Parameters.AddWithValue("@salary", salary);
            cmd.Parameters.AddWithValue("@experience", experience);
            cmd.Parameters.AddWithValue("@postedate", postedate);
            cmd.Parameters.AddWithValue("@deadline", deadline);
            cmd.ExecuteNonQuery();
        }
        public void updatejobpost(string title, string description,string company, string location, string qualification, string jobtype,string cid ,string salary, string experience, string postedate, string deadline, string id)
        {
            SqlCommand cmd = new SqlCommand("update jobpost set title=@title,description=@description,company=@company,location=@location,qualification=@qualification,jobtype=@jobtype,cid=@cid,salary=@salary,experience=@experience,postedate=@postedate,deadline=@deadline,status=1 where jobid=@id", sqlcon);
            cmd.Parameters.AddWithValue("@title", title);
            cmd.Parameters.AddWithValue("@description", description);
            cmd.Parameters.AddWithValue("@company", company);
            cmd.Parameters.AddWithValue("@location", location);
            cmd.Parameters.AddWithValue("@qualification", qualification);
            cmd.Parameters.AddWithValue("@jobtype", jobtype);
            cmd.Parameters.AddWithValue("@cid", cid);
            cmd.Parameters.AddWithValue("@salary", salary);
            cmd.Parameters.AddWithValue("@experience", experience);
            cmd.Parameters.AddWithValue("@postedate", postedate);
            cmd.Parameters.AddWithValue("@deadline", deadline);
            cmd.Parameters.AddWithValue("@id", id);
            cmd.ExecuteNonQuery();
        }
        public void deletejobpost1(string id)
        {
            SqlCommand cmd = new SqlCommand("delete from jobpost where jobid=@id", sqlcon);
            cmd.Parameters.AddWithValue("@id", id);
            cmd.ExecuteNonQuery();
        }

        internal DataTable jobpost1()
        {
            DataTable po = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from jobpost", sqlcon);
            adpt.Fill(po);
            return po;
        }
        internal DataTable viewapplyitem(string cid)
        {
            DataTable js = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from jobpost where cid=@cid and status =1", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@cid", cid);
            adpt.Fill(js);
            return js;
        }

        internal DataTable getdetails(string id)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from jobpost where jobid=@id", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@id", id);
            adpt.Fill(dt);
            return dt;
        }
        public void insertpost(string jobname)
        {

            SqlCommand cmd = new SqlCommand("insert into post(jobname)  values(@jobname)");
            cmd.Parameters.AddWithValue("@jobname", jobname);
            cmd.ExecuteNonQuery();


        }

        public void insertcompany(string name, byte[] cimage, string location,string email)
        {
            SqlCommand cmd = new SqlCommand("insert into company2(name,cimage,location,email,status) values (@name,@cimage,@location,@email,1)", sqlcon);
            cmd.Parameters.AddWithValue("@name", name);
            cmd.Parameters.AddWithValue("@cimage", cimage);
            cmd.Parameters.AddWithValue("@location", location);
            cmd.Parameters.AddWithValue("@email",email);
            cmd.ExecuteNonQuery();
        }
        public void updatecompany(string name, byte[] cimage, string location, string email, string id)
        {


            SqlCommand cmd = new SqlCommand("update company2 set name=@name,cimage=@cimage,location=@location,email=@email,status=1 where userid=@id", sqlcon);
            cmd.Parameters.AddWithValue("@name", name);
            cmd.Parameters.AddWithValue("@cimage", cimage);
            cmd.Parameters.AddWithValue("@location", location);
            cmd.Parameters.AddWithValue("@email", email);
            cmd.Parameters.AddWithValue("@id", id);
            cmd.ExecuteNonQuery();
        }
        public void deletecompany(string id)
        {
            SqlCommand cmd = new SqlCommand("delete from company2  where companyid=@id", sqlcon);
            cmd.Parameters.AddWithValue("@id", id);
            cmd.ExecuteNonQuery();
        }
        internal DataTable company()
        {
            DataTable co = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from company2", sqlcon);
            adpt.Fill(co);
            return co;
        }
        internal DataTable getcompanydetails(string id)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from company2 where companyid=@id", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@id", id);
            adpt.Fill(dt);
            return dt;
        }
        internal DataTable jobseeker()
        {
            DataTable co = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from company2", sqlcon);
            adpt.Fill(co);
            return co;
        }

        public void insertjobseeker(string fullname, string email, string usertype, byte[] imgbyte)
        {
            SqlCommand cmd = new SqlCommand("insert into jobseeker(fullname,email,usertype,imgbyte,status) values (@fullname,@email,@usertype,@imgbyte,1)", sqlcon);
            cmd.Parameters.AddWithValue("@fullname", fullname);
            cmd.Parameters.AddWithValue("@email", email);
            cmd.Parameters.AddWithValue("@usertype", usertype);
            cmd.Parameters.AddWithValue("@imgbyte", imgbyte);

            cmd.ExecuteNonQuery();

        }
      
        public void updatejobseeker(string fullname, string email, string usertype, byte[] imgbyte,string id)
        {
            
                
                SqlCommand cmd = new SqlCommand("update jobseeker set fullname=@fullname,email=@email,usertype=@usertype,imgbyte=@imgbyte,status=1 where userid=@id",sqlcon);
                cmd.Parameters.AddWithValue("@fullname", fullname);
                cmd.Parameters.AddWithValue("@email", email);
                cmd.Parameters.AddWithValue("@usertype", usertype);
                cmd.Parameters.AddWithValue("@imgbyte", imgbyte);
            cmd.Parameters.AddWithValue("@id", id);
            cmd.ExecuteNonQuery();
            
        }
        public void updatejobseeker1(string fullname, string email, string usertype,  string id)
        {

            SqlCommand cmd = new SqlCommand("update jobseeker set fullname=@fullname,email=@email,usertype=@usertype,status=1 where userid=@id", sqlcon);
            cmd.Parameters.AddWithValue("@fullname", fullname);
            cmd.Parameters.AddWithValue("@email", email);
            cmd.Parameters.AddWithValue("@usertype", usertype);
            cmd.Parameters.AddWithValue("@id",id);
            cmd.ExecuteNonQuery();

        }
        public void deletejobseeker(string id)
        {
            SqlCommand cmd = new SqlCommand("delete from jobseeker  where userid=@id", sqlcon);
            cmd.Parameters.AddWithValue("@id", id);
            cmd.ExecuteNonQuery();
        }
        internal DataTable employee()
        {
            DataTable js = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from jobseeker", sqlcon);
            adpt.Fill(js);
            return js;
        }
      


        internal DataTable getemployeedetails(string id)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from jobseeker where userid=@id", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@id", id);
            adpt.Fill(dt);
            return dt;
        }
        public void insertcategory(string cname, string description, byte[] imgbyte)
        {
            SqlCommand cmd = new SqlCommand("insert into category(cname,description,imgbyte,status) values (@cname,@description,@imgbyte,1)", sqlcon);
            cmd.Parameters.AddWithValue("@cname", cname);
            cmd.Parameters.AddWithValue("@description", description);
            cmd.Parameters.AddWithValue("@imgbyte", imgbyte);
            cmd.ExecuteNonQuery();
        }
        public void updatecategory(string cname, string description, byte[] imgbyte, string id)
        {


            SqlCommand cmd = new SqlCommand("update category set cname=@cname,description=@description,imgbyte=@imgbyte,status=1 where cid=@id", sqlcon);
            cmd.Parameters.AddWithValue("@cname",cname);
            cmd.Parameters.AddWithValue("@description", description);
            cmd.Parameters.AddWithValue("@imgbyte", imgbyte);
            cmd.Parameters.AddWithValue("@id", id);
            cmd.ExecuteNonQuery();

        }
        public void deletecategory(string id)
        {
            SqlCommand cmd = new SqlCommand("delete from category  where  cid=@id", sqlcon);
            cmd.Parameters.AddWithValue("@id", id);
            cmd.ExecuteNonQuery();
        }
        internal DataTable category()
        {
            DataTable js = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from category", sqlcon);
            adpt.Fill(js);
            return js;
        }
        internal DataTable viewcatitem()
        {
            DataTable js = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from category where status = 1", sqlcon);
            adpt.Fill(js);
            return js;
        }

        internal DataTable getcategory(string id)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from category where cid=@id", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@id", id);
            adpt.Fill(dt);
            return dt;
        }

      
        internal DataTable getrid(string username)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from register2 where username=@username", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@username", username);
            adpt.Fill(dt);
            return dt;
        }
        internal DataTable getcid(string cname)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select * from category where cname=@cname", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@cname", cname);
            adpt.Fill(dt);
            return dt;
        }
        internal DataTable getjobid(string title,string company)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("SELECT jobid, title, company FROM jobpost WHERE title = @title AND company = @company", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@title", title);
            adpt.SelectCommand.Parameters.AddWithValue("@company", company);
            adpt.Fill(dt);
            return dt;
        }
        internal DataTable getdatabydate(string cdate)
        {
            string id = HttpContext.Current.Session["username"]?.ToString();
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("select ap.apid,b.upload,b.price,b.quantity,c.cname,s.size from booking b join category c on b.category=c.catid join size s on b.size=s.sid where b.cdate=@cdate and b.userid=@id", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@cdate", cdate);
            adpt.SelectCommand.Parameters.AddWithValue("@id", id);
            adpt.Fill(dt);
            return dt;
        }
        public bool CheckEmailExists(string email)
        {
            bool exists = false;
            string query = "SELECT COUNT(*) FROM register2 WHERE email = @email";

            SqlCommand cmd = new SqlCommand(query, sqlcon);
            cmd.Parameters.AddWithValue("@email", email);

            int count = Convert.ToInt32(cmd.ExecuteScalar());

            if (count > 0)
                exists = true;

            return exists;
        }
        public bool CheckEmailPhone(string phone)
        {
            bool exists = false;
            string query = "SELECT COUNT(*) FROM register2 WHERE phone = @phone";

            SqlCommand cmd = new SqlCommand(query, sqlcon);
            cmd.Parameters.AddWithValue("@phone",phone);
            int count = Convert.ToInt32(cmd.ExecuteScalar());

            if (count > 0)
                exists = true;

            return exists;
        }
        public bool CheckEmailUsername(string username)
        {
            bool exists = false;
            string query = "SELECT COUNT(*) FROM register2 WHERE username = @username";

            SqlCommand cmd = new SqlCommand(query, sqlcon);
            cmd.Parameters.AddWithValue("@username", username);

            int count = Convert.ToInt32(cmd.ExecuteScalar());

            if (count > 0)
                exists = true;

            return exists;
        }
        public void insertregister(string username, string password,string email,string phone)
        {
            SqlCommand cmd = new SqlCommand("insert into register2(username,password,email,phone,status) values (@username,@password,@email,@phone,1)", sqlcon);
            cmd.Parameters.AddWithValue("@username",username);
            cmd.Parameters.AddWithValue("@password",password);
            cmd.Parameters.AddWithValue("@email", email);
            cmd.Parameters.AddWithValue("@phone", phone);
            cmd.ExecuteNonQuery();

        }
        public int getuser(string name, string pass)
        {
            SqlCommand cmd = new SqlCommand("select username from register2 where username=@id and password=@pass", sqlcon);

            cmd.Parameters.AddWithValue("@id", name);
            cmd.Parameters.AddWithValue("@pass", pass);
            SqlDataReader dr = cmd.ExecuteReader();
            if (dr.Read())
            {
                if (dr["username"] != DBNull.Value)
                {

                    return 1;
                }



            }
            dr.Close(); return 0;


        }
        public int getuserad(string name, string pass)
        {
            SqlCommand cmd = new SqlCommand("select username from register where username=@id and password=@pass", sqlcon);

            cmd.Parameters.AddWithValue("@id", name);
            cmd.Parameters.AddWithValue("@pass", pass);
            SqlDataReader dt = cmd.ExecuteReader();
            if (dt.Read())
            {
                if (dt["username"] != DBNull.Value)
                {

                    return 1;
                }



            }
            dt.Close(); return 0;


        }
        public DataTable GetUserByusername(string username)
        {
            DataTable dt = new DataTable();
            SqlDataAdapter adpt = new SqlDataAdapter("SELECT * FROM register2 WHERE username = @username AND status = 1", sqlcon);
            adpt.SelectCommand.Parameters.AddWithValue("@username", username);
            adpt.Fill(dt);
            return dt;
        }
        public bool updateprofile(string username, string email, string phone)
        {
            string query = "UPDATE register2 SET email=@email, phone=@phone WHERE username=@username";

            try
            {
                if (sqlcon.State == ConnectionState.Closed)
                    sqlcon.Open();

                using (SqlCommand cmd = new SqlCommand(query, sqlcon))
                {
                    cmd.Parameters.AddWithValue("@username", username);
                    cmd.Parameters.AddWithValue("@email", email);
                    cmd.Parameters.AddWithValue("@phone", phone);

                    int rowsAffected = cmd.ExecuteNonQuery();
                    return rowsAffected > 0;
                }
            }
            catch
            {
                return false;
            }
            finally
            {
                if (sqlcon.State == ConnectionState.Open)
                    sqlcon.Close();
            }
        }

        public bool EmailExists(string email)
        {
            string query = "SELECT COUNT(*) FROM register2 WHERE email= @email AND status = 1";

            {
                using (SqlCommand cmd = new SqlCommand(query, sqlcon))
                {
                    cmd.Parameters.AddWithValue("@email", email);
                    int count = (int)cmd.ExecuteScalar();
                    return count > 0;
                }
            }
        }
        public void UpdatePassword(string email, string newPassword)
        {
            string query = "UPDATE register2 SET password = @newPassword WHERE email = @Email AND status = 1";
            {

                using (SqlCommand cmd = new SqlCommand(query, sqlcon))
                {
                    cmd.Parameters.AddWithValue("@newPassword", newPassword);
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.ExecuteNonQuery();

                }
            }
        }
        internal DataTable LoadJobDetails(string jobid)
        {
            DataTable dt = new DataTable();

            string query = @"
        SELECT 
            a.applieddate, 
            j.title, 
            j.company, 
            j.location, 
            j.qualification, 
            j.experience, 
            j.description, 
            r.rid,
            r.username
        FROM jobpost j
         JOIN applieddetails a ON j.jobid = a.jobid
        JOIN register  r ON a.rid = r.rid
        WHERE j.jobid = @jobid";

            string connStr = ConfigurationManager.ConnectionStrings["imca22ConnectionString"].ConnectionString;

            using (SqlConnection sqlcon = new SqlConnection(connStr))
            using (SqlCommand cmd = new SqlCommand(query, sqlcon))
            {
                cmd.Parameters.Add("@jobid", SqlDbType.VarChar).Value = jobid;

                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    da.Fill(dt);
                }
            }

            return dt;
        }
        public bool InsertAppliedJob(int rid, int jobid, string status)
        {
            string cs = ConfigurationManager.ConnectionStrings["imca22ConnectionString"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(cs))
            {
                string checkQuery = "SELECT COUNT(*) FROM applieddetails WHERE rid = @rid AND jobid = @jobid";
                string insertQuery = @"INSERT INTO applieddetails (rid, jobid, applieddate, status) 
                               VALUES (@rid, @jobid, GETDATE(), @status)";

                using (SqlCommand checkCmd = new SqlCommand(checkQuery, conn))
                {
                    checkCmd.Parameters.AddWithValue("@rid", rid);
                    checkCmd.Parameters.AddWithValue("@jobid", jobid);

                    conn.Open();
                    int count = (int)checkCmd.ExecuteScalar();

                    // If record already exists, don't insert again
                  

                    using (SqlCommand insertCmd = new SqlCommand(insertQuery, conn))
                    {
                        insertCmd.Parameters.AddWithValue("@rid", rid);
                        insertCmd.Parameters.AddWithValue("@jobid", jobid);
                        insertCmd.Parameters.AddWithValue("@status", status);

                        int result = insertCmd.ExecuteNonQuery();
                        return result > 0;
                    }
                }
            }
        }
        
        public void InsertFeedback(string rating, string feedback, string email)
        {
            SqlCommand cmd = new SqlCommand("INSERT INTO feedback (rating, feedback, email, status) VALUES (@rating, @feedback, @email, 1)", sqlcon);
            cmd.Parameters.AddWithValue("@rating", rating);
            cmd.Parameters.AddWithValue("@feedback", feedback);
            cmd.Parameters.AddWithValue("@email", email);
            cmd.ExecuteNonQuery();
        }

        internal DataTable GetDataByCategoryAdmin(string category)
        {
            DataTable dt = new DataTable();

            string query = @"SELECT a.apid, a.fullname, a.email, a.phone, a.gender, a.address,
                            j.jobid, j.title, j.company, j.location,
                            c.cname AS Category, a.resume, a.applieddate
                     FROM application1 a
                     JOIN jobpost j ON a.jobid = j.jobid
                     JOIN category c ON a.cid = c.cid
                     WHERE c.cname = @category
                     ORDER BY a.applieddate DESC";

            using (SqlDataAdapter adpt = new SqlDataAdapter(query, sqlcon))
            {
                adpt.SelectCommand.Parameters.AddWithValue("@category", category);
                adpt.Fill(dt);
            }

            return dt;
        }




    }




}

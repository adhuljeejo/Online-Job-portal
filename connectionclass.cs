using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace job
{
    public class connectionclass
    {
        public SqlConnection sqlcon = new SqlConnection();

        public connectionclass()
        {
            sqlcon = new SqlConnection(ConfigurationManager.AppSettings["con1"].ToString());
            sqlcon.Open();
        }


    }
}

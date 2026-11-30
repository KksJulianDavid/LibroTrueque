using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace LibroTrueque.Datos
{
    /// <summary>
    /// Clase sencilla para conectarse a SQL Server usando ADO.NET y consultas con parámetros.
    /// </summary>
    public static class ConexionBD
    {
        private static readonly string Cadena =
            ConfigurationManager.ConnectionStrings["LibroTruequeDB"].ConnectionString;

        /// <summary>
        /// Crea y devuelve una nueva conexión SQL Server.
        /// </summary>
        public static SqlConnection ObtenerConexion()
        {
            return new SqlConnection(Cadena);
        }

        /// <summary>
        /// Ejecuta un SELECT con parámetros y devuelve los resultados en un DataTable.
        /// </summary>
        public static DataTable EjecutarConsulta(string sql, params SqlParameter[] parametros)
        {
            DataTable tabla = new DataTable();
            using (SqlConnection conn = ObtenerConexion())
            using (SqlCommand cmd = new SqlCommand(sql, conn))
            {
                if (parametros != null && parametros.Length > 0)
                {
                    cmd.Parameters.AddRange(parametros);
                }

                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    da.Fill(tabla);
                }
            }
            return tabla;
        }

        /// <summary>
        /// Ejecuta un INSERT, UPDATE o DELETE con parámetros y devuelve las filas afectadas.
        /// </summary>
        public static int EjecutarComando(string sql, params SqlParameter[] parametros)
        {
            using (SqlConnection conn = ObtenerConexion())
            using (SqlCommand cmd = new SqlCommand(sql, conn))
            {
                if (parametros != null && parametros.Length > 0)
                {
                    cmd.Parameters.AddRange(parametros);
                }

                conn.Open();
                return cmd.ExecuteNonQuery();
            }
        }

        /// <summary>
        /// Ejecuta una consulta con parámetros y devuelve un único valor (por ejemplo COUNT o SCOPE_IDENTITY).
        /// </summary>
        public static object EjecutarEscalar(string sql, params SqlParameter[] parametros)
        {
            using (SqlConnection conn = ObtenerConexion())
            using (SqlCommand cmd = new SqlCommand(sql, conn))
            {
                if (parametros != null && parametros.Length > 0)
                {
                    cmd.Parameters.AddRange(parametros);
                }

                conn.Open();
                return cmd.ExecuteScalar();
            }
        }
    }
}

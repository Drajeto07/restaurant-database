using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;

namespace WindowsFormsApp4
{
    public partial class Form1 : Form
    {
        public Form1()
        {
            InitializeComponent();
        }

        private void label1_Click(object sender, EventArgs e)
        {
            Form2 customersForm = new Form2(); // Form2 е формата за клиенти
            customersForm.Show();
        }

        private void label2_Click(object sender, EventArgs e)
        {
            Form3 productsForm = new Form3(); // Form3 е формата за продукти
            productsForm.Show();
        }

        private void label3_Click(object sender, EventArgs e)
        {
            Form4 categoriesForm = new Form4();
            categoriesForm.Show();
        }

        private void label4_Click(object sender, EventArgs e)
        {
            Form5 ordersForm = new Form5(); // Form4 е формата за поръчки
            ordersForm.Show();
        }

        private void label5_Click(object sender, EventArgs e)
        {
            Form6 reportsForm = new Form6(); // Form5 е формата за отчети
            reportsForm.Show();
        }
    }
}

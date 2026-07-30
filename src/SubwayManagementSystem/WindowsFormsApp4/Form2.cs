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
    public partial class Form2 : Form
    {
        public Form2()
        {
            InitializeComponent();
        }

        private void customersBindingNavigatorSaveItem_Click(object sender, EventArgs e)
        {
            this.Validate();
            this.customersBindingSource.EndEdit();
            this.tableAdapterManager.UpdateAll(this.shopDBDataSet);

        }

        private void Form2_Load(object sender, EventArgs e)
        {
            // TODO: This line of code loads data into the 'shopDBDataSet.Customers' table. You can move, or remove it, as needed.
            this.customersTableAdapter.Fill(this.shopDBDataSet.Customers);

        }

        private void button1_Click(object sender, EventArgs e)
        {
            // Вземаме текста от двете полета
            string ime = textBox1.Text.Trim(); 
            string familia = textBox2.Text.Trim(); 

            string filter = string.Format("FirstName LIKE '{0}*' AND LastName LIKE '{1}*'", ime, familia);

            this.customersBindingSource.Filter = filter;
        }

        private void button2_Click(object sender, EventArgs e)
        {
            textBox1.Text = ""; 
            textBox2.Text = ""; 

            this.customersBindingSource.RemoveFilter();
        }
    }
}

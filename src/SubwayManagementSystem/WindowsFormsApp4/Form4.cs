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
    public partial class Form4 : Form
    {
        public Form4()
        {
            InitializeComponent();
        }

        private void categoriesBindingNavigatorSaveItem_Click(object sender, EventArgs e)
        {
            this.Validate();
            this.categoriesBindingSource.EndEdit();
            this.tableAdapterManager.UpdateAll(this.shopDBDataSet);

        }

        private void Form4_Load(object sender, EventArgs e)
        {
            // TODO: This line of code loads data into the 'shopDBDataSet.Categories' table. You can move, or remove it, as needed.
            this.categoriesTableAdapter.Fill(this.shopDBDataSet.Categories);

        }

        private void button1_Click(object sender, EventArgs e)
        {
            string imeKategoria = textBox1.Text.Trim();

            string filter = string.Format("CategoryName LIKE '{0}*'", imeKategoria);

            this.categoriesBindingSource.Filter = filter;
        }

        private void button2_Click(object sender, EventArgs e)
        {
            textBox1.Text = ""; 

            this.categoriesBindingSource.RemoveFilter();

            textBox1.Focus();
        }
    }
}

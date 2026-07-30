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
    public partial class Form3 : Form
    {
        public Form3()
        {
            InitializeComponent();
        }

        private void productsBindingNavigatorSaveItem_Click(object sender, EventArgs e)
        {
            this.Validate();
            this.productsBindingSource.EndEdit();
            this.tableAdapterManager.UpdateAll(this.shopDBDataSet);

        }

        private void Form3_Load(object sender, EventArgs e)
        {
            // TODO: This line of code loads data into the 'shopDBDataSet.Products' table. You can move, or remove it, as needed.
            this.productsTableAdapter.Fill(this.shopDBDataSet.Products);

        }

        private void button1_Click(object sender, EventArgs e)
        {
            string imeProdukt = textBox1.Text.Trim(); 


            string filter = string.Format("ProductName LIKE '{0}*'", imeProdukt);

            this.productsBindingSource.Filter = filter;
        }

        private void button2_Click(object sender, EventArgs e)
        {
            textBox1.Text = ""; 

            this.productsBindingSource.RemoveFilter();
        }
    }
}

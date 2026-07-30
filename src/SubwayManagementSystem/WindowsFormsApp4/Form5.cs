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
    public partial class Form5 : Form
    {
        public Form5()
        {
            InitializeComponent();
        }

        private void ordersBindingNavigatorSaveItem_Click(object sender, EventArgs e)
        {
            this.Validate();
            this.ordersBindingSource.EndEdit();
            this.tableAdapterManager.UpdateAll(this.shopDBDataSet);

        }

        private void Form5_Load(object sender, EventArgs e)
        {
            // TODO: This line of code loads data into the 'shopDBDataSet.Orders' table. You can move, or remove it, as needed.
            this.ordersTableAdapter.Fill(this.shopDBDataSet.Orders);

        }

        private void button1_Click(object sender, EventArgs e)
        {
            string customerId = textBox1.Text.Trim(); 

            if (!string.IsNullOrEmpty(customerId))
            {
                string filter = string.Format("CustomerId = {0}", customerId);

                this.ordersBindingSource.Filter = filter;
            }
            else
            {
                this.ordersBindingSource.RemoveFilter();
            }
        }

        private void button2_Click(object sender, EventArgs e)
        {
            textBox1.Text = ""; 

            this.ordersBindingSource.RemoveFilter();

            textBox1.Focus();
        }
    }
}

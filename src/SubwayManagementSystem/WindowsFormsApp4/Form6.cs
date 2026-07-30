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
    public partial class Form6 : Form
    {
        public Form6()
        {
            InitializeComponent();
        }

        private void orderDetailsBindingNavigatorSaveItem_Click(object sender, EventArgs e)
        {
            this.Validate();
            this.orderDetailsBindingSource.EndEdit();
            this.tableAdapterManager.UpdateAll(this.shopDBDataSet);

        }

        private void Form6_Load(object sender, EventArgs e)
        {
            // TODO: This line of code loads data into the 'shopDBDataSet.OrderDetails' table. You can move, or remove it, as needed.
            this.orderDetailsTableAdapter.Fill(this.shopDBDataSet.OrderDetails);
            CalculateTotal();

        }

        private void button1_Click(object sender, EventArgs e)
        {
            string orderId = textBox1.Text.Trim(); 

            if (!string.IsNullOrEmpty(orderId))
            {
                this.orderDetailsBindingSource.Filter = "OrderId = " + orderId;
            }
            else
            {
                this.orderDetailsBindingSource.RemoveFilter();
            }
            CalculateTotal();
        }

        private void button2_Click(object sender, EventArgs e)
        {
            textBox1.Text = ""; 

            this.orderDetailsBindingSource.RemoveFilter();

            CalculateTotal();

            textBox1.Focus();
        }
        private void CalculateTotal()
        {
            decimal total = 0;

            foreach (DataGridViewRow row in orderDetailsDataGridView.Rows)
            {
                // ВАЖНО: Тук сложи имената, които видя в (Name) в стъпка 1
                // Пример: ако името е dataGridViewTextBoxColumn4, пишем го тук
                if (!row.IsNewRow && row.Cells["dataGridViewTextBoxColumn4"].Value != null
                                  && row.Cells["dataGridViewTextBoxColumn5"].Value != null)
                {
                    try
                    {
                        decimal qty = Convert.ToDecimal(row.Cells["dataGridViewTextBoxColumn4"].Value);
                        decimal price = Convert.ToDecimal(row.Cells["dataGridViewTextBoxColumn5"].Value);
                        total += (qty * price);
                    }
                    catch { /* Пропускаме грешни данни */ }
                }
            }

            lblTotalSum.Text = string.Format("Общо за поръчката: {0:F2} лв.", total);
        }

    }
}

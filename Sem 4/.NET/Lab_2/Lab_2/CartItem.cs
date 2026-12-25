using System;
using System.Collections.Generic;
using System.Text;

namespace Lab_2
{
    internal class CartItem
    {
        public int id;
        public string ItemName;
        public double price;
        public int quantity;

        public double GetAmount()
        {
            return price * quantity;
        }

        public void displayCartItemDetails()
        {
            Console.WriteLine(id + "\t" + ItemName + "\t" + price + "\t" + quantity + "\t" + GetAmount());
        }

    }
}

namespace Lab_2
{
    internal class Program
    {
        static List<CartItem> cart = new List<CartItem>();
        static void Main(string[] args)
        {
            //Faculty faculty = new Faculty();
            //faculty.GetFacultyDetails();
            //faculty.DisplayFacultyDetails();

            //Employee[] employees = new Employee[5];

            //    for(int i = 0; i < employees.Length; i++)
            //    {
            //        employees[i] = new Employee();
            //        employees[i].GetEmployeeDetails();
            //    }

            //    for(int i = 0; i < employees.Length; i++)
            //    {
            //        employees[i].DisplayEmployeeDetails();
            //    }

            //Car car = new Car("Toyota Camry", 2022, "Gasoline", "203 hp");
            //car.DisplayCarDetails();

            while (true)
            {
                Console.WriteLine("\n===== SHOPPING CART SYSTEM =====");
                Console.WriteLine("1. Add Item");
                Console.WriteLine("2. Remove Item");
                Console.WriteLine("3. View Cart");
                Console.WriteLine("4. Calculate Total");
                Console.WriteLine("5. Exit");

                Console.Write("Enter your choice: ");
                int choice = Convert.ToInt32(Console.ReadLine());

                switch (choice)
                {
                    case 1:
                        AddItem();
                        break;
                    case 2:
                        RemoveItem();
                        break;
                    case 3:
                        ViewCart();
                        break;
                    case 4:
                        CalculateTotal();
                        break;
                    case 5:
                        Console.WriteLine("Exiting the program...");
                        return;
                    default:
                        Console.WriteLine("Invalid choice. Please try again.");
                        break;
                }


            }

            }

            static void AddItem()
        {
            CartItem item = new CartItem();
            Console.Write("Enter Item ID: ");

            item.id = Convert.ToInt32(Console.ReadLine());
            Console.Write("Enter Item Name: ");
            item.ItemName = Console.ReadLine();

            Console.Write("Enter Item Price: ");
            item.price = Convert.ToDouble(Console.ReadLine());

            Console.Write("Enter Item Quantity: ");
            item.quantity = Convert.ToInt32(Console.ReadLine());

            cart.Add(item);
            Console.WriteLine("Item added to the cart successfully.");


        }
        static void RemoveItem()
        {
            Console.Write("Enter Item ID to remove: ");
            int id = Convert.ToInt32(Console.ReadLine());

            CartItem item = cart.Find(x => x.id == id);

            if (item != null)
            {
                cart.Remove(item);
                Console.WriteLine("Item removed successfully!");
            }
            else
            {
                Console.WriteLine("Item not found in cart.");
            }
        }

        static void ViewCart()
        {
            if (cart.Count == 0)
            {
                Console.WriteLine("Cart is empty.");
                return;
            }

            Console.WriteLine("\n========== SHOPPING CART ==========");
            Console.WriteLine("ID\tName\tPrice\tQty\tAmount");
            Console.WriteLine("-----------------------------------");

            foreach (CartItem item in cart)
            {
                item.displayCartItemDetails();
            }
        }

        static void CalculateTotal()
        {
            if (cart.Count == 0)
            {
                Console.WriteLine("Cart is empty.");
                return;
            }

            double total = 0;

            foreach (CartItem item in cart)
            {
                total += item.GetAmount();
            }

            double discount = 0;

            if (total >= 5000)
            {
                discount = total * 0.10;
            }

            double finalAmount = total - discount;

            Console.WriteLine("\n BILL:");
            Console.WriteLine("Total Amount : " + total);
            Console.WriteLine("Discount     : " + discount);
            Console.WriteLine("Final Amount : " + finalAmount);
        }
    }
}

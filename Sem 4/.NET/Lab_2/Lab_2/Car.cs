using System;
using System.Collections.Generic;
using System.Text;

namespace Lab_2
{
    internal class Car
    {
        string model;
        int year;
        string fuelType;
        string horsePower;

       public Car(string model, int year, string fuelType, string horsePower)
        {
            this.model = model;
            this.year = year;
            this.fuelType = fuelType;
            this.horsePower = horsePower;
        }

        public void DisplayCarDetails()
        {
            Console.WriteLine("Car Model: " + model);
            Console.WriteLine("Car Year: " + year);
            Console.WriteLine("Car Fuel Type: " + fuelType);
            Console.WriteLine("Car Horse Power: " + horsePower);
        }
    }
}

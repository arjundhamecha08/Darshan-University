using System;
using System.Collections.Generic;
using System.Text;

namespace Lab_2
{
    internal class Employee
    {
        int Emp_id;
        string Name;
        string Department;
        string Designation;
        double Salary;

        public void GetEmployeeDetails()
        {
            Console.WriteLine("Enter Employee ID: ");
            Emp_id = Convert.ToInt32(Console.ReadLine());
            Console.WriteLine("Enter Employee Name: ");
            Name = Console.ReadLine();
            Console.WriteLine("Enter Employee Department: ");
            Department = Console.ReadLine();
            Console.WriteLine("Enter Employee Designation: ");
            Designation = Console.ReadLine();
            Console.WriteLine("Enter Employee Salary: ");
            Salary = Convert.ToDouble(Console.ReadLine());
        }

        public void DisplayEmployeeDetails()
        {
            Console.WriteLine("Employee ID: " + Emp_id);
            Console.WriteLine("Employee Name: " + Name);
            Console.WriteLine("Employee Department: " + Department);
            Console.WriteLine("Employee Designation: " + Designation);
            Console.WriteLine("Employee Salary: " + Salary);
        }
    }
}

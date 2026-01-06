query 51523003 "Student Balance"
{
    Caption = 'Student Balance';
    QueryType = Normal;
    
    elements
    {
        dataitem(Detailed_Cust__Ledg__Entry; "Detailed Cust. Ledg. Entry")
        {
            column(Customer_No; "Customer No.")
            {
            }
            column(Amount; Amount)
            {
                Method=Sum;
               // MethodType=Total;
            }
            column(Debit_Amount__LCY; "Debit Amount (LCY)")
            {
                Method=Sum;
            }
            column(Credit_Amount__LCY; "Credit Amount (LCY)")
            {
                Method=Sum;
            }
            column(Entry_Type; "Entry Type")
            {
            }
            column(Debit_Amount; "Debit Amount")
            {
                Method=Sum;
            }
            column(Credit_Amount;"Credit Amount")
            {
                Method=Sum;
            }
        }
    }
    
    trigger OnBeforeOpen()
    begin
    
    end;
}

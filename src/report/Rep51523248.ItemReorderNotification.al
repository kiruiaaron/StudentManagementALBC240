
report 51523248 "Item Re-order Notification"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Item Re-order Notification.rdlc';

    dataset
    {
        dataitem(Item;Item)
        {
            column(ItemNo;Item."No.")
            {
            }
            column(ItemDescription;Item.Description)
            {
            }
            column(ItemInventory;Item.Inventory)
            {
            }
            column(ReorderPoint;Item."Reorder Point")
            {
            }
            column(MaxInventory;Item."Maximum Inventory")
            {
            }
            column(ReorderQuantity;Item."Reorder Quantity")
            {
            }
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }
}


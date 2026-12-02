#Create list of Products
products=["hammer","scizzor","wrench","screwdriver","pliers","nuts"]
print(products)

# Create tuple of Sample_products by adding product name, price and category
sample_product=("hammer",1800,"tools")

# Display list using Index Number
print(products[1])
print(products[-1])

 # Add in the list of Products by append method
products.append("drill")
products.append("saw")
print(products)

# conert tuple to list
print(type(sample_product))
sample_product=list(sample_product)
print(type(sample_product))


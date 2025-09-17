# Create sample clients for testing
clients_data = [
  {
    name: "John Doe",
    email: "john.doe@example.com",
    phone: "+1-555-0101",
    address: "123 Main St, New York, NY 10001"
  },
  {
    name: "Jane Smith",
    email: "jane.smith@gmail.com",
    phone: "+1-555-0102",
    address: "456 Oak Ave, Los Angeles, CA 90210"
  },
  {
    name: "Bob Johnson",
    email: "bob.johnson@company.com",
    phone: "+1-555-0103",
    address: "789 Pine Rd, Chicago, IL 60601"
  },
  {
    name: "Alice Brown",
    email: "alice.brown@gmail.com",
    phone: "+1-555-0104",
    address: "321 Elm St, Houston, TX 77001"
  },
  {
    name: "Charlie Wilson",
    email: "charlie.wilson@example.com",
    phone: "+1-555-0105",
    address: "654 Maple Dr, Phoenix, AZ 85001"
  }
]

clients_data.each do |client_attrs|
  Client.find_or_create_by(email: client_attrs[:email]) do |client|
    client.assign_attributes(client_attrs)
  end
end

puts "Created #{Client.count} clients"
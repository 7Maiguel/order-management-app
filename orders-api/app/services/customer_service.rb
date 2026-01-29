class CustomerService
  def initialize(customer_id)
    @api_client = Faraday
    @customer_id = customer_id
  end

  def fetch_customer_details
    response = @api_client.get("http://localhost:3001/customers/#{@customer_id}")

    if response.success?
      JSON.parse(response.body)
    else
      raise "Error fetching customer: HTTP #{response.status} - #{response.body}"
    end
    
  rescue Faraday::Error => e
    Rails.logger.error("Error fetching customers: #{e.message}")
    raise e
  end
end
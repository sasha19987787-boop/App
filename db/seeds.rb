100.times do
  brand = Brand.create!(
    name: Faker::Company.unique.name,
    owner: Faker::Name.name
  )
end

brand_ids = Brand.ids
350.times do
    product = Product.create!(
      name: Faker::Commerce.unique.product_name,
      brand_id: brand_ids.sample
    )
  end

ActiveAdmin.register Product do
  permit_params :name, :description, :price, :stock, :image, category_ids: []

  form do |f|
    f.inputs do
      f.input :name
      f.input :description
      f.input :price
      f.input :stock
      f.input :image, as: :file
      f.input :categories, as: :check_boxes
    end
    f.actions
  end
end
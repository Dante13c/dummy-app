class ProductsController < ApplicationController

  # Set action value default for select controller action 
  before_action :set_product, only: %i[ show edit update destroy ]
  allow_unauthenticated_access only: %i[ index show] # allow unathenticated access to select controller action

  # returns all items from database with GET REQUEST
  def index
    @products = Product.all
  end

  # Returns a single item from database with matching :id
  def show
  end

  # fetches a New instance for entry with GET REQUEST
  def new
    @product = Product.new
  end

  # Returns new entry request for item with POST REQUEST
  def create
    @product = Product.new(product_params)
    if @product.save
      redirect_to @product
    else
      render :new, status: :unprocessable_entity
    end
  end

  # Returns a single SELECT with :id for with @edit action for update
  def edit
  end

  # Returns a database update with PATCH
  def update
    if @product.update(product_params)
      redirect_to @product
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # Returns a request to remove entry from database with DELETE
  def destroy
    @product.destroy
    redirect_to products_path
  end

  # Sets special token for all item fields which is expected !strict
  private
    def set_product
      @product = Product.find(params[:id])
    end
    
    def product_params
      params.expect(product: [ :name, :description, :featured_image ])
    end
end

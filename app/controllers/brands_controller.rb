class BrandsController < ApplicationController
  before_action :set_brand, only: %i[ show edit update destroy ]


def index
  @pagy, @brands = pagy(Brand.all.order(created_at: :desc), items: 30)

  respond_to do |format|
    format.html
    format.turbo_stream
  end
end

  # GET /brands/1
  def show; end

  # GET /brands/new
  def new
    @brand = Brand.new
  end

  # GET /brands/1/edit
  def edit
  end

  # POST /brands
  def create
    @brand = Brand.new(brand_params)

    if @brand.save
      redirect_to @brand, notice: "Brand was successfully created."
    else
      render :new, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /brands/1
  def update
    if @brand.update(brand_params)
      redirect_to @brand, notice: "Brand was successfully updated.", status: :see_other
    else
      render :edit, status: :unprocessable_entity
    end
  end

  # DELETE /brands/1
  def destroy
    @brand.destroy!
    redirect_to brands_path, notice: "Brand was successfully destroyed."
  end

  private

    def set_brand
      @brand = Brand.find(params[:id])
    end


    def brand_params
      params.require(:brand).permit(:name, :owner)
    end
end

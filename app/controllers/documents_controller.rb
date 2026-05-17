class DocumentsController < ApplicationController
  before_action :set_document, only: %i[show destroy]

  def index
    @documents = Document.order(created_at: :desc)
  end

  def show
  end

  def new
    @document = Document.new
  end

  def create
    @document = Document.new(document_params)

    if @document.save
      redirect_to root_path, notice: "Document uploaded successfully."
    else
      render :new, status: :unprocessable_entity
    end
  end

  def destroy
    @document.destroy
    redirect_to root_path, notice: "Document deleted successfully."
  end

  private

  def set_document
    @document = Document.find(params[:id])
  end

  def document_params
    params.require(:document).permit(
      :title,
      :description,
      :file
    )
  end
end
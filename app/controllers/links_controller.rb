class LinksController < ApplicationController

  def new
    @link = Link.new
  end

  def create
    @link = Link.new(link_params)
    if @link.save
      flash[:shortened_url] = @link.short_url  
      flash[:original_url] = @link.original_url
      redirect_to root_path  
    else
      @shortened_url = nil  
      puts "Erro ao salvar o link"
      render :new, status: :unprocessable_entity 
    end
  end



  private

  def link_params
    params.require(:link).permit(:original_url)
  end
end

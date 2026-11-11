class ListingsController < ApplicationController
  def create
    the_listing = Listing.new
    the_listing.title = params.fetch("title_param")
    the_listing.body = params.fetch("body_param")
    the_listing.expires_on = params.fetch("expires_on_param")
    the_listing.board_id = params.fetch("board_id_param")

    if the_listing.valid?
      the_listing.save
      redirect_to("/boards/#{the_listing.board_id}", { :notice => "Listing created successfully." })
    else
      redirect_to("/boards/#{the_listing.board_id}", { :alert => the_listing.errors.full_messages.to_sentence })
    end
  end
end

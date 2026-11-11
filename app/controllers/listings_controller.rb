class ListingsController < ApplicationController
  def create
    the_listing = Listing.new
    the_listing.title = params.fetch("title_param")
    the_listing.body = params.fetch("body_param")
    the_listing.expires_on = params.fetch("expires_on_param")
    the_listing.board_id = params.fetch("board_id_param")
    thelisting.user_id = current_user.id

    if the_listing.valid?
      the_listing.save
      redirect_to("/boards/#{the_listing.board_id}", { :notice => "Listing created successfully." })
    else
      redirect_to("/boards/#{the_listing.board_id}", { :alert => the_listing.errors.full_messages.to_sentence })
    end
  end

  def destroy
    the_id = params.fetch("path_id")

    matching_listings = Listing.where({ :id => the_id })

    the_listing = matching_listings.at(0)

    if current_user == the_listing.owner || current_user == the_listing.board.owner
      the_listing.destroy

      redirect_to("/boards/#{the_listing.board_id}", { :notice => "Listing deleted successfully." })
    else
      redirect_to("/boards/#{the_listing.board_id}", { :alert => "You can only delete your own listings, or listings on your own boards." })
    end
  end
end

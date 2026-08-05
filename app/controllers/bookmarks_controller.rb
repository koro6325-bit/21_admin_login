  class BookmarksController < ApplicationController	

  def create			
    board = Board.find(params[:board_id])			
    current_user.bookmark(board)			
    redirect_to boards_path, success: t('.success')			
  end			
			
  def destroy			
    bookmark = current_user.bookmarks.find(params[:id])			
    board = bookmark.board
  current_user.unbookmark(board)			
    redirect_to boards_path, success: t('.success'), status: :see_other			
  end			
end			

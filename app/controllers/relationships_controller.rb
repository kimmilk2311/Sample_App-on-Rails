class RelationshipsController < ApplicationController
  before_action :authenticate_user!

  def create
    @user = User.find(relationship_params[:followed_id])
    current_user.follow!(@user)
    respond_to do |format|
      format.html { redirect_to @user }
      format.turbo_stream
    end
  end

  def destroy
    relationship = current_user.relationships.find(params[:id])
    @user = relationship.followed
    relationship.destroy
    respond_to do |format|
      format.html { redirect_to @user }
      format.turbo_stream
    end
  end

  private

  def relationship_params
    params.require(:relationship).permit(:followed_id)
  end
end

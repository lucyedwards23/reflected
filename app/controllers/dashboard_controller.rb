class DashboardController < ApplicationController
  before_action :authenticate_user!
  def show
  @my_entry_records = current_user.entry_records.order(created_at: :desc)
  end
end

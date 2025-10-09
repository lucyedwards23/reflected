class EntryRecordsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_entry_record, only: [:edit, :update, :destroy]

  def new
    @entry_record = EntryRecord.new
  end

  def create
    # Correctly build the entry record associated with the logged-in user
    @entry_record = current_user.entry_records.build(entry_record_params)

    if @entry_record.save
      # Redirect to the dashboard for a consistent user experience
      redirect_to dashboard_path, notice: "Entry was successfully created."
    else
      # If validations fail, re-render the 'new' form with error messages
      render :new, status: :unprocessable_entity
    end
  end

  def edit
    # This action is intentionally left blank because the before_action already found the record
  end

  def update
    if @entry_record.update(entry_record_params)
      redirect_to dashboard_path, notice: "Your entry was successfully updated."
    else
      render :edit, status: :unprocessable_entity
    end
  end

  def destroy
    @entry_record.destroy
    redirect_to dashboard_path, notice: "Your entry was successfully deleted."
  end


  private #----------------------------------------------------

  # This finds the correct entry record, but only from the current user's collection.
  # This is a key security feature.
  def set_entry_record
    @entry_record = current_user.entry_records.find(params[:id])
  end

  # This permits all the necessary form fields.
  def entry_record_params
    params.require(:entry_record).permit(
      :intervention_helped,
      :intervention_not_helped,
      :is_public,
      :access_need_id,
      :iep_goal_id, # This was missing
      :education_level_id
    )
  end
end
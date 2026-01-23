class NotesController < ApplicationController
	before_action :set_note, only: [:show, :update, :destroy]

	def index
		@notes = Note.recent

		@notes = @notes.search(params[:q]) if params[:q].present?

		render json: @notes
	end

	def show
		render json: @note
	end

	def create
		@note = Note.new(note_params)

		if @note.save
			render json: @note, status: :created
		else
			render json: { errors: @note.errors.full_messages }, status: :unprocessable_entity
		end
	end

	def update
		if @note.update(note_params)
			render json: @note
		else
			render json: { errors: @note.errors.full_messages }, status: :unprocessable_entity
		end
	end

	def destroy
		@note = Note.find(params[:id])
		head :no_content
	end

	private

	def set_note  # Added: missing set_note method
    	@note = Note.find(params[:id])
  	rescue ActiveRecord::RecordNotFound
    	render json: { error: "Note not found" }, status: :not_found
  	end

	def note_params
		params.require(:note).permit(:title, :content)
	end
end

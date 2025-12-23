module Api
  module V1
    class SchoolsController < ApplicationController
      def index
        @schools = School.all
        render json: @schools.as_json(include: { courses: { include: :batches } })
      end

      def show
        @school = School.find(params[:id])
        render json: @school.as_json(
          include: {
            courses: {
              include: { batches: { include: :enrollments } }
            }
          }
        )
      end
    end
  end
end
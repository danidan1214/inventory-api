module Pagination
  extend ActiveSupport::Concern

  private

  def paginate(collection)
    collection.page(params[:page]).per(per_page)
  end

  def per_page
    [[params.fetch(:per_page, 25).to_i, 100].min, 1].max
  end
end

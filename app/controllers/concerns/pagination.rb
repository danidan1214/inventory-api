module Pagination
  extend ActiveSupport::Concern

  DEFAULT_PER_PAGE = 25
  MAX_PER_PAGE = 100

  private

  def paginate(collection)
    page = [params[:page].to_i, 1].max
    collection.page(page).per(per_page)
  end

  def per_page
    requested = params.fetch(:per_page, DEFAULT_PER_PAGE).to_i
    requested.clamp(1, MAX_PER_PAGE)
  end

  def pagination_meta(collection)
    {
      current_page: collection.current_page,
      total_pages: collection.total_pages,
      total_count: collection.total_count
    }
  end
end

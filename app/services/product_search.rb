class ProductSearch
  def initialize(scope:, params:)
    @scope = scope
    @params = params
  end

  def call
    relation = @scope
    relation = relation.search(@params[:q]) if @params[:q].present?
    relation = relation.by_category(@params[:category_id]) if @params[:category_id].present?
    relation = relation.low_stock if @params[:low_stock] == "true"
    relation.order(:name)
  end

  def self.suggestions(term, limit: 10)
    Product.search(term).limit(limit).pluck(:sku, :name).map { |sku, name| { sku: sku, name: name } }
  end
end

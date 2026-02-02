class ReportsController < ApplicationController
  def kalvettu
    # 🔁 Safe sorting
    sort_column = %w[amount created_at name].include?(params[:sort]) ? params[:sort] : "amount"
    sort_order  = params[:direction] == "asc" ? "asc" : "desc"

    # 📊 Main query (IMPORTANT FIX HERE)
    @funds = FundCollection
               .where("amount >= ?", 5000)
               .select("DISTINCT fund_collections.*")
               .order("#{sort_column} #{sort_order}, id ASC") # ✅ KEY FIX
               .page(params[:page])
               .per(20)

    # 💰 Total amount (no pagination)
    @total_amount = FundCollection
                      .where("amount >= ?", 5000)
                      .sum(:amount)
  end
end


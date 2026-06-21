# Odunc kayitlarinin listelenmesi, olusturulmasi, iade edilmesi ve silinmesini yonetir
class LoansController < ApplicationController
  before_action :set_loan, only: %i[ show edit update destroy return_book ]

  # GET /loans or /loans.json
  def index
    @loans = Loan.all
  end

  # GET /loans/1 or /loans/1.json
  def show
  end

  # GET /loans/new
  def new
    @loan = Loan.new
  end

  # GET /loans/1/edit
  def edit
  end

  # POST /loans or /loans.json
  # not: kitap zaten aktif odunctaysa Loan modelindeki validasyon burada devreye girer
  def create
    @loan = Loan.new(loan_params)

    respond_to do |format|
      if @loan.save
        format.html { redirect_to @loan, notice: "Loan was successfully created." }
        format.json { render :show, status: :created, location: @loan }
      else
        format.html { render :new, status: :unprocessable_content }
        format.json { render json: @loan.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH/PUT /loans/1 or /loans/1.json
  def update
    respond_to do |format|
      if @loan.update(loan_params)
        format.html { redirect_to @loan, notice: "Loan was successfully updated.", status: :see_other }
        format.json { render :show, status: :ok, location: @loan }
      else
        format.html { render :edit, status: :unprocessable_content }
        format.json { render json: @loan.errors, status: :unprocessable_content }
      end
    end
  end

  # PATCH /loans/1/return_book
  # iade islemini ayri bir endpoint olarak tanimladik, cunku bu bir update degil,
  # anlamli bir durum gecisi (aktif -> iade edildi)
  def return_book
    @loan.return!
    redirect_to loans_path, notice: "Kitap iade edildi olarak işaretlendi."
  end

  # DELETE /loans/1 or /loans/1.json
  def destroy
    @loan.destroy!

    respond_to do |format|
      format.html { redirect_to loans_path, notice: "Loan was successfully destroyed.", status: :see_other }
      format.json { head :no_content }
    end
  end

  private
    # Use callbacks to share common setup or constraints between actions.
    def set_loan
      @loan = Loan.find(params.expect(:id))
    end

    # sadece bu alanlarin disaridan gelmesine izin veriyoruz (mass assignment korumasi)
    def loan_params
      params.expect(loan: [ :book_id, :member_id, :loan_date, :due_date, :returned_at ])
    end
end

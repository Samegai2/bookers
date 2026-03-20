class BooksController < ApplicationController
  def new
    @book = Book.new 
  end

  def index
    @book = Book.new 
    @books = Book.all 
  end

  def create
    @book = Book.new(book_params)
    if @book.save
      flash[:notice] = "Book was successfully created."
      redirect_to book_path(@book.id)
    else
      flash.now[:alert] = "Book not successfully created." 
      @books = Book.all 
      render :index, status: :unprocessable_entity
    end
  end

  def show
    @book = Book.find(params[:id]) 
  end

  def edit
    @book = Book.find(params[:id])
  end

  def update
    @book = Book.find(params[:id])
    if @book.update(book_params)
      flash[:notice] = "Book was successfully updated."
      redirect_to book_path(@book.id)
    else
      flash.now[:alert] = "Book not successfully updated." 
      @books = Book.all 
      render :edit, status: :unprocessable_entity
    end  
  end

  def destroy
    @book = Book.find(params[:id])  # データ（レコード）を1件取得
    if @book.destroy # データ（レコード）を削除
      flash[:notice] = "Book was successfully destroyed."
      redirect_to book_path(@book.id)  # 投稿一覧画面へリダイレクト
    else
      flash.now[:alert] = "Book not successfully destroyed." 
      @books = Book.all 
      render :edit, status: :unprocessable_entity
    end  
  end

  private
  # ストロングパラメータ
  def book_params
    params.require(:book).permit(:title, :body)
  end
  
end

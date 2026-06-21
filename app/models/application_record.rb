# tum modellerin (Book, Member, Loan) kalitim aldigi soyut temel sinif
class ApplicationRecord < ActiveRecord::Base
  primary_abstract_class
end

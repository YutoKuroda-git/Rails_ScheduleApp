class Schedule < ApplicationRecord
  validates :title, presence: true, length: { maximum: 20 }
  validates :start_date, presence: true
  validates :end_date, presence: true
  validates :memo, length: { maximum: 500 }

  validate :end_date_cannot_be_before_start_date

  def end_date_cannot_be_before_start_date
    return if start_date.blank? || end_date.blank?

    if end_date < start_date
    errors.add(:end_date, "開始日以降の日付を選択してください")
    end
  end
end

class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  
  # Associations
  
  has_many :posts, dependent: :destroy
  has_many :likes, dependent: :destroy
  has_many :comments, dependent: :destroy

  has_many :sent_follows, class_name: "Follow", foreign_key: "follower_id", dependent: :destroy
  has_many :received_follows, class_name: "Follow", foreign_key: "followed_id", dependent: :destroy

  has_many :following, through: :sent_follows, source: :followed
  has_many :followers, through: :received_follows, source: :follower

  has_one_attached :avatar

  
  # Validations
  
  validates :first_name, :last_name, :date_of_birth, :gender, presence: true
  validates :username, presence: true, uniqueness: true

  
  # Callbacks
  
  before_validation :generate_username, on: :create
  after_create :send_welcome_email

 
  # Private Methods
  
  private

  def generate_username
    return if username.present?

    base = first_name.to_s.downcase.strip

    loop do
      self.username = "#{base}_#{rand(1000..9999)}"
      break unless User.exists?(username: username)
    end
  end

  def send_welcome_email
    UserMailer.welcome_email(self).deliver_now
  end
end
class SignupController < ApplicationController
  before_action :load_signup
  before_action :require_step1_complete, only: %i[step2 create_step2 step3 create_step3]
  before_action :require_step2_complete, only: %i[step3 create_step3]

  def step1
    store_cta_variant_from_params
  end

  def create_step1
    @signup.assign_attributes(step1_params)

    if @signup.valid?(:step1)
      save_signup_to_session
      redirect_to signup_step2_path
    else
      render :step1, status: :unprocessable_entity
    end
  end

  def step2
  end

  def create_step2
    @signup.assign_attributes(step2_params)

    if @signup.valid?(:step2)
      save_signup_to_session
      redirect_to signup_step3_path
    else
      render :step2, status: :unprocessable_entity
    end
  end

  def step3
  end

  def create_step3
    unless @signup.complete?
      redirect_to signup_step1_path, alert: "Please complete all signup steps."
      return
    end

    signup_record = Signup.new(
      email: @signup.email,
      name: @signup.name,
      interest: @signup.interest,
      cta_variant: session[:cta_variant].presence || "control"
    )

    if signup_record.save
      session.delete(:signup)
      session.delete(:cta_variant)
      redirect_to signup_complete_path, notice: "Welcome! Your signup is complete."
    else
      flash.now[:alert] = "We could not save your signup. Please try again."
      render :step3, status: :unprocessable_entity
    end
  end

  def complete
  end

  private

  def load_signup
    @signup = SignupData.from_session(session[:signup])
  end

  def save_signup_to_session
    session[:signup] = @signup.to_session
  end

  def require_step1_complete
    return if @signup.step1_complete?

    redirect_to signup_step1_path, alert: "Please enter your email to continue."
  end

  def require_step2_complete
    return if @signup.step2_complete?

    redirect_to signup_step2_path, alert: "Please complete your profile before reviewing."
  end

  def step1_params
    params.require(:signup).permit(:email)
  end

  def step2_params
    params.require(:signup).permit(:name, :interest)
  end

  def store_cta_variant_from_params
    return if params[:variant].blank?

    session[:cta_variant] = params[:variant] if Signup::CTA_VARIANTS.include?(params[:variant])
  end
end

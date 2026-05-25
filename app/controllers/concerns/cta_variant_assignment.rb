module CtaVariantAssignment
  extend ActiveSupport::Concern

  CTA_LABELS = {
    "control" => "Start Learning Free",
    "variant_a" => "Get Started Now",
    "variant_b" => "Try 7 Days Free"
  }.freeze

  included do
    before_action :assign_cta_variant
  end

  private

  def assign_cta_variant
    variant = if override_variant?
      params[:variant]
    elsif valid_cta_cookie?
      cookies[:cta_variant]
    else
      Signup::CTA_VARIANTS.sample
    end

    set_cta_variant_cookie(variant) if cookies[:cta_variant] != variant

    @cta_variant = variant
    @cta_label = CTA_LABELS.fetch(variant)
  end

  def override_variant?
    params[:variant].present? && Signup::CTA_VARIANTS.include?(params[:variant])
  end

  def valid_cta_cookie?
    cookies[:cta_variant].present? &&
      Signup::CTA_VARIANTS.include?(cookies[:cta_variant])
  end

  def set_cta_variant_cookie(variant)
    cookies[:cta_variant] = {
      value: variant,
      expires: 30.days.from_now,
      httponly: true,
      same_site: :lax
    }
  end

  def current_cta_variant
    cookies[:cta_variant]
  end
end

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
    assign_visitor_token
    track_unique_visitor!(variant)

    @cta_variant = variant
    @cta_label = CTA_LABELS.fetch(variant)
  end

  def override_variant?
    params[:variant].present? && Signup::CTA_VARIANTS.include?(params[:variant])
  end

  def valid_cta_cookie?
    cookies[:cta_variant].present? && Signup::CTA_VARIANTS.include?(cookies[:cta_variant])
  end

  def set_cta_variant_cookie(variant)
    cookies[:cta_variant] = {
      value: variant,
      expires: 30.days.from_now,
      httponly: true,
      same_site: :lax
    }
  end

  def assign_visitor_token
    return if cookies[:visitor_token].present?

    cookies[:visitor_token] = {
      value: SecureRandom.hex(16),
      expires: 1.year.from_now,
      httponly: true,
      same_site: :lax
    }
  end

  def track_unique_visitor!(variant)
    Visitor.find_or_create_by!(visitor_token: cookies[:visitor_token]) do |visitor|
      visitor.cta_variant = variant
    end
  end

  def current_cta_variant
    cookies[:cta_variant] || "control"
  end
end

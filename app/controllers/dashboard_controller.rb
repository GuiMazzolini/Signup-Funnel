class DashboardController < ApplicationController
  http_basic_authenticate_with(
    name: ENV.fetch("ADMIN_DASHBOARD_USERNAME", "admin"),
    password: ENV.fetch("ADMIN_DASHBOARD_PASSWORD", "password")
  )

  def index
    @total_visitors = Visitor.count
    @total_signups = Signup.count
    @overall_conversion_rate = conversion_rate(@total_signups, @total_visitors)

    @variant_rows = Signup::CTA_VARIANTS.map do |variant|
      visitors = Visitor.where(cta_variant: variant).count
      signups = Signup.where(cta_variant: variant).count

      {
        key: variant,
        label: CtaVariantAssignment::CTA_LABELS.fetch(variant),
        visitors: visitors,
        signups: signups,
        conversion_rate: conversion_rate(signups, visitors)
      }
    end
  end

  private

  def conversion_rate(signups, visitors)
    return 0.0 if visitors.zero?

    ((signups.to_f / visitors) * 100).round(2)
  end
end

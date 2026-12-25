module "website" {
  source              = "github.com/araltiparmak/terraform-modules//static-site?ref=v1.1.0"
  domain_name         = local.bucket
  with_cloudfront     = true
  cloudfront_aliases  = ["ui.araltiparmak.com", "promptsmith.araltiparmak.com"]
  acm_certificate_arn = data.aws_acm_certificate.site.arn
}

data "aws_acm_certificate" "site" {
  provider = aws.us_east_1
  domain   = "*.araltiparmak.com"
}

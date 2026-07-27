resource "aws_sns_topic" "pages" {
  name = "${var.name}-pages"
  tags = var.tags
}

resource "aws_synthetics_canary" "endpoint_probe" {
  for_each = var.probe_targets

  name                 = substr("cx-${each.key}", 0, 21) # canary names max 21 chars
  artifact_s3_location = "s3://${var.artifact_bucket}/canary/${each.key}"
  execution_role_arn   = var.canary_role_arn
  runtime_version      = "syn-nodejs-puppeteer-9.1"
  handler              = "index.handler"

  zip_file = var.canary_zip_path

  schedule {
    expression = "rate(1 minute)"
  }

  tags = var.tags
}

resource "aws_cloudwatch_metric_alarm" "endpoint_down" {
  for_each = var.probe_targets

  alarm_name          = "${var.name}-${each.key}-endpoint-down"
  namespace           = "CloudWatchSynthetics"
  metric_name         = "SuccessPercent"
  dimensions          = { CanaryName = aws_synthetics_canary.endpoint_probe[each.key].name }
  statistic           = "Average"
  period              = 60
  evaluation_periods  = 2
  threshold           = 90
  comparison_operator = "LessThanThreshold"
  treat_missing_data  = "breaching" # no data from a probe is itself bad

  alarm_actions = [aws_sns_topic.pages.arn]
  ok_actions    = [aws_sns_topic.pages.arn]
  tags          = var.tags
}

data "aws_iam_policy_document" "glue_assume_role" {
  statement {
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["glue.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "glue_crawler" {
  count = var.create_glue_crawler_role ? 1 : 0

  name               = "${var.project_name}-glue-crawler-role"
  assume_role_policy = data.aws_iam_policy_document.glue_assume_role.json
}

resource "aws_iam_role_policy_attachment" "glue_service" {
  count = var.create_glue_crawler_role ? 1 : 0

  role       = aws_iam_role.glue_crawler[0].name
  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSGlueServiceRole"
}

data "aws_iam_policy_document" "glue_s3_access" {
  statement {
    actions = [
      "s3:GetBucketLocation",
      "s3:ListBucket"
    ]
    resources = [var.data_lake_bucket_arn]
  }

  statement {
    actions = [
      "s3:GetObject",
      "s3:PutObject"
    ]
    resources = ["${var.data_lake_bucket_arn}/*"]
  }
}

resource "aws_iam_role_policy" "glue_s3_access" {
  count = var.create_glue_crawler_role ? 1 : 0

  name   = "${var.project_name}-glue-s3-access"
  role   = aws_iam_role.glue_crawler[0].id
  policy = data.aws_iam_policy_document.glue_s3_access.json
}

data "aws_iam_policy_document" "datasync_assume_role" {
  statement {
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = ["datasync.amazonaws.com"]
    }
  }
}

resource "aws_iam_role" "datasync_s3" {
  count = var.create_datasync_role ? 1 : 0

  name               = "${var.project_name}-datasync-s3-role"
  assume_role_policy = data.aws_iam_policy_document.datasync_assume_role.json
}

data "aws_iam_policy_document" "datasync_s3_access" {
  statement {
    actions = [
      "s3:GetBucketLocation",
      "s3:ListBucket",
      "s3:ListBucketMultipartUploads"
    ]
    resources = [var.data_lake_bucket_arn]
  }

  statement {
    actions = [
      "s3:AbortMultipartUpload",
      "s3:DeleteObject",
      "s3:GetObject",
      "s3:GetObjectTagging",
      "s3:GetObjectVersion",
      "s3:GetObjectVersionTagging",
      "s3:ListMultipartUploadParts",
      "s3:PutObject",
      "s3:PutObjectTagging"
    ]
    resources = [
      "${var.data_lake_bucket_arn}/raw/*",
      "${var.data_lake_bucket_arn}/processed/*"
    ]
  }
}

resource "aws_iam_role_policy" "datasync_s3_access" {
  count = var.create_datasync_role ? 1 : 0

  name   = "${var.project_name}-datasync-s3-access"
  role   = aws_iam_role.datasync_s3[0].id
  policy = data.aws_iam_policy_document.datasync_s3_access.json
}

## The following naming rules apply for general purpose buckets.

1. Bucket names must be between 3 (min) and 63 (max) characters long.
2. Bucket names can consist only of lowercase letters, numbers, periods (.), and hyphens (-).
3. Bucket names must begin and end with a letter or number.
4. Bucket names must not contain two adjacent periods.
5. Bucket names must not be formatted as an IP address (for example, 192.168.5.4).
6. Bucket names must not start with the prefix xn--.
7. Bucket names must not start with the prefix sthree-.
8. Bucket names must not start with the prefix amzn-s3-demo-.
9. Bucket names must not end with the suffix -s3alias. This suffix is reserved for access point alias names. For more information, see Access point aliases.
10. Bucket names must not end with the suffix --ol-s3. This suffix is reserved for Object Lambda Access Point alias names. For more information, see How to use a bucket-style alias for your S3 bucket Object Lambda Access Point.
11. Bucket names must not end with the suffix .mrap. This suffix is reserved for Multi-Region Access Point names. For more information, see Rules for naming Amazon S3 Multi-Region Access Points.
12. Bucket names must not end with the suffix --x-s3. This suffix is reserved for directory buckets. For more information, see Directory bucket naming rules.
13. Bucket names must not end with the suffix --table-s3. This suffix is reserved for S3 Tables buckets. For more information, see Amazon S3 table bucket, table, and namespace naming rules.
14. Buckets used with Amazon S3 Transfer Acceleration can't have periods (.) in their names. For more information about Transfer Acceleration, see Configuring fast, secure file transfers using Amazon S3 Transfer Acceleration.

**Important**

1. Bucket names must be unique across all AWS accounts in all of the AWS Regions within a partition. A partition is a grouping of Regions. AWS currently has three partitions: aws (commercial Regions), aws-cn (China Regions), and aws-us-gov (AWS GovCloud (US) Regions).

2. A bucket name can't be used by another AWS account in the same partition until the bucket is deleted. After you delete a bucket, be aware that another AWS account in the same partition can use the same bucket name for a new bucket and can therefore potentially receive requests intended for the deleted bucket. If you want to prevent this, or if you want to continue to use the same bucket name, don't delete the bucket. We recommend that you empty the bucket and keep it, and instead, block any bucket requests as needed. For buckets no longer in active use, we recommend emptying the bucket of all objects to minimize costs while retaining the bucket itself.

3. When you create a general purpose bucket, you choose its name and the AWS Region to create it in. After you create a general purpose bucket, you can't change its name or Region.

4. Don't include sensitive information in the bucket name. The bucket name is visible in the URLs that point to the objects in the bucket.

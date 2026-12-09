variable "alb_listener_lookup" {
  description = <<EOT
Map of alb_listener_lookup, attributes below
Optional:
    - arn
    - load_balancer_arn
    - port
    - region
    - tags
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    arn               = optional(string)
    load_balancer_arn = optional(string)
    port              = optional(number)
    region            = optional(string)
    tags              = optional(map(string))
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
}


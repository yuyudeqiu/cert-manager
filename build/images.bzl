# Copyright 2020 The cert-manager Authors.
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#     http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

load("@io_bazel_rules_docker//container:container.bzl", "container_pull")

def define_base_images():
    # Use TencentOS minimal image as base image for all builds
    container_pull(
        name = "static_base",
        registry = "docker-bkrepo.cwoa.net",
        repository = "h536b8/canway_d/tencentos/tencentos4-minimal",
        tag = "4.4-v20250922",
    )
    # Use TencentOS minimal image for modified cert-manager deployments that
    # are dynamically linked. (This is not the default and you probably don't
    # need this.)
    container_pull(
        name = "dynamic_base",
        registry = "docker-bkrepo.cwoa.net",
        repository = "h536b8/canway_d/tencentos/tencentos4-minimal",
        tag = "4.4-v20250922",
    )

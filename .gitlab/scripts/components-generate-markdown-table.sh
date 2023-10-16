#!/bin/bash

packages=$(echo "$CI_SDK_BUILD_PACKAGES prplmesh" | sort)

printf "| Package | Version | Doxygen | Datamodel |\\n"
printf "|:-------:|:-------:|:-------:|:---------:|\\n"

for pkg in $packages; do
	dir=$(find -L package/feeds/ci -type d -name "$pkg" | tail -1)
	version=$(make -s TOPDIR="$(pwd)" -C "$(pwd)/$dir" -f "$(pwd)/$dir/Makefile" val.PKG_VERSION 2> /dev/null)
	url=$(make -s TOPDIR="$(pwd)" -C "$(pwd)/$dir" -f "$(pwd)/$dir/Makefile" val.PKG_SOURCE_URL 2> /dev/null)

	# shellcheck disable=SC2001
	path=$(echo "$url" | sed 's;https://gitlab.com/prpl-foundation/\(.*\)/-/archive/.*;\1;')

	if [ -n "$version" ] && (echo "$url" | grep -q "https://gitlab.com/prpl-foundation/"); then
		if [ -n "$path" ]; then
			printf "|[%s](%s)|%s|" "$pkg" "https://gitlab.com/prpl-foundation/$path" "$version"

			dx_url=$(printf "https://prpl-foundation.gitlab.io/%s/doxygen/index.html" "$path")
			dm_url=$(printf "https://prpl-foundation.gitlab.io/%s/datamodel/index.html" "$path")

			if [ "$pkg" = "prplmesh" ]; then
				dm_url="https://prpl-foundation.gitlab.io/prplmesh/prplMesh/index.html"
				printf ":grey_question:|[:white_check_mark:](%s) (needs auth)|\\n" "$dm_url"
			else
				if curl --silent --head --location --fail --max-time 2 "$dx_url" > /dev/null; then
					printf "[:white_check_mark:](%s)|" "$dx_url"
				else
					printf ":grey_question:|"
				fi

				if curl --silent --head --location --fail --max-time 2 "$dm_url" > /dev/null; then
					printf "[:white_check_mark:](%s)|\\n" "$dm_url"
				else
					printf ":grey_question:|\\n"
				fi
			fi
		fi
	fi
done

#!/usr/bin/env bash

set -euo pipefail

GH_REPO="https://github.com/pirafrank/poof"
TOOL_NAME="poof"
TOOL_TEST="poof --version"

fail() {
	echo -e "asdf-$TOOL_NAME: $*"
	exit 1
}

get_platform_target() {
	local os arch
	os="$(uname -s | tr '[:upper:]' '[:lower:]')"
	arch="$(uname -m)"

	case "$os" in
	linux)
		case "$arch" in
		x86_64) echo "x86_64-unknown-linux-gnu" ;;
		aarch64 | arm64) echo "aarch64-unknown-linux-gnu" ;;
		i686) echo "i686-unknown-linux-gnu" ;;
		*) fail "Unsupported architecture: $arch" ;;
		esac
		;;
	darwin)
		case "$arch" in
		x86_64) echo "x86_64-apple-darwin" ;;
		arm64 | aarch64) echo "aarch64-apple-darwin" ;;
		*) fail "Unsupported macOS architecture: $arch" ;;
		esac
		;;
	*)
		fail "Unsupported operating system: $os"
		;;
	esac
}

curl_opts=(-fsSL)

# NOTE: You might want to remove this if poof is not hosted on GitHub releases.
if [ -n "${GITHUB_API_TOKEN:-}" ]; then
	curl_opts=("${curl_opts[@]}" -H "Authorization: token $GITHUB_API_TOKEN")
fi

sort_versions() {
	sed 'h; s/[+-]/./g; s/.p\([[:digit:]]\)/.z\1/; s/$/.z/; G; s/\n/ /' |
		LC_ALL=C sort -t. -k 1,1 -k 2,2n -k 3,3n -k 4,4n -k 5,5n | awk '{print $2}'
}

list_github_tags() {
	git ls-remote --tags --refs "$GH_REPO" |
		grep -o 'refs/tags/.*' | cut -d/ -f3- |
		sed 's/^v//' # NOTE: You might want to adapt this sed to remove non-version strings from tags
}

list_all_versions() {
	list_github_tags
}

download_release() {
	local version filename url platform_target asset_name
	version="$1"
	filename="$2"

	if [[ "$version" == "latest" ]]; then
		version="$(list_github_tags | sort_versions | tail -n 1)"
	fi

	platform_target="$(get_platform_target)"
	asset_name="$TOOL_NAME-${version}-${platform_target}.tar.gz"
	url="$GH_REPO/releases/download/v${version}/${asset_name}"

	echo "* Downloading $TOOL_NAME release $version for $platform_target..."
	curl "${curl_opts[@]}" -o "$filename" -C - "$url" || fail "Could not download $url"
}

install_version() {
	local install_type="$1"
	local version="$2"
	local install_path="${3%/bin}/bin"

	if [ "$install_type" != "version" ]; then
		fail "asdf-$TOOL_NAME supports release installs only"
	fi

	(
		mkdir -p "$install_path"
		cp -r "$ASDF_DOWNLOAD_PATH"/* "$install_path"

		local tool_cmd
		tool_cmd="$(echo "$TOOL_TEST" | cut -d' ' -f1)"
		test -x "$install_path/$tool_cmd" || fail "Expected $install_path/$tool_cmd to be executable."

		echo "$TOOL_NAME $version installation was successful!"
	) || (
		rm -rf "$install_path"
		fail "An error occurred while installing $TOOL_NAME $version."
	)
}

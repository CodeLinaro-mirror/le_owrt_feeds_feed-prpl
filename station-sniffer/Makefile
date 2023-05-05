#
# Copyright (C) 2022, 2023 Tucker Polomik (tpolomik@cablelabs.com tuckerpo@buffalo.edu)
#

include $(TOPDIR)/rules.mk

PKG_NAME:=station-sniffer
PKG_VERSION:=2023-05-05
PKG_RELEASE:=1

PKG_SOURCE_PROTO:=git
PKG_SOURCE_URL:=https://gitlab.com/prpl-foundation/prplmesh/stationsniffer.git
PKG_SOURCE_VERSION:=7a57e5e19fd32ef2b61b3df20b85ec1c25c09aaf
PKG_MIRROR_HASH:=25b40ec10071c0c86b9ca6b3615c74423f2e8b37f0740f30e72c9883c931d91a

PKG_MAINTAINER:=Tucker Polomik <t.polomik@cablelabs.com tuckerpo@buffalo.edu>
PKG_LICENSE:=BSD-2-Clause
PKG_LICENSE_FILES:=LICENSE

include $(INCLUDE_DIR)/package.mk

define Package/station-sniffer
	SECTION:=net
	CATEGORY:=mesh
	TITLE:=station-sniffer
	DEPENDS:= \
		+libpcap \
		+libradiotap \
		+libstdcpp \
		+libpthread \
		+libnl
endef

define Package/station-sniffer/description
	A userspace application to capture and parse radiotap headers using libpcap for packet capture and libradiotap for radiotap parsing.
	Serves parsed radiotap data over Unix sockets.
endef

define Package/station-sniffer/install
	$(INSTALL_DIR) $(1)/etc/init.d
	$(INSTALL_DIR) $(1)/usr/bin
	$(INSTALL_BIN) $(PKG_BUILD_DIR)/$(PKG_NAME) $(1)/usr/bin
	$(INSTALL_BIN) ./files/etc/init.d/* $(1)/etc/init.d/
	$(INSTALL_BIN) ./files/usr/bin/* $(1)/usr/bin/
endef

$(eval $(call BuildPackage,$(PKG_NAME)))

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798036507;
	b=HK5Xt4MtbCUsraNvafYMYQUCS9po24o331jku6V74iKGPinhJATOHnGvSrwSsfLNE+aI
	 U/VinU04Qvk2DFtxOox2Rd2j3X7igLr+SxHBoUydLNw/18bzdXQAeTx6zzhUJ40WMy0zC
	 TAyg4cen1JmvaXm7fIv939gE3Ulh68gBETfn9rHbewXbAeEyQDVJRDUbv5a/xe/zPO5i3
	 eBDHmJyjCF8Y1eYkVfWrluIedqDaIpnJs+o8yQQdaAPGpYU6ap/n3YRJPtltzcta7tG+x
	 EmjCYqc3ZquCeGYCo6cE8wGY3Bp45q+gHglHV8zWrfvIyCq6W0QR+mB12aKDSyg8/LA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798036507;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jHeW3bN+BSib3GriW/J21ntOG6oMy3L9gWE0/PI5gSc=;
	b=yLy7md0ddz7sYGj1jY6xjUsdDT2BdnJzlGwZhOQ0fC95o1HmEZmR5w+FKjvc/HJD2koy
	 DVqrm/3R0+UoH+/7d4zv5xqXA3EUzuvyY+cGdmDDDd/8GqL8oAJUPo++wOrlz2FykwtbS
	 iwbnB+oKroAXcC+7RjF6L/4nRCAH2/4FUCjvcJsL/SsvQN5EXajGh6RITwMNsbVGGHeN1
	 sTn6oIr6fimZ+QeKv8X1d08G00HNpD7iszEmZM73HZfAFaF8twGWmywNAgyIspKAqa/6d
	 pU9smtmzvD+e+hP7+X4KwW9bGWLVmYLzHzk7WsfuuVrgxKwQ5QiUbz9tRx/FT11PI7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="iZyZfBX/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D655D606A31A;
	Wed, 23 Dec 2026 14:35:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iZyZfBX/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72C981F000D9;
	Wed, 23 Dec 2026 14:35:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798036507;
	bh=jHeW3bN+BSib3GriW/J21ntOG6oMy3L9gWE0/PI5gSc=;
	h=From:To:Cc:Subject:Date;
	b=iZyZfBX/+JoYlBAZb/dF/Eel9w++LZwrcqOu7/XwaOuSu2DG09N/bItoKAx7N6YsH
	 Hesqmnm7UeC7zZdNB9BR4QH5Oh1XzyqMwbyrwGRvBdbcWG8hQGUz1wt7eGm5YzqTre
	 M2u3UDh+x3HOZcHzXSatRFiAxATlCl56CZV9HNrriK+E/hZmEjWfUDWRu+YNHRwY0Z
	 fSAdzt3zuzs6ZjvkXqjfjk8XWVRMTMg37Jf7/leojFlQJ5LWYCe8V8zUQIOgFsAKku
	 CNEr/JZHAhCCpaDtbZvLyzYxU6BtIkQGaMETJVhuCDUc14B3J4Rb2CDS9T73IB6mkc
	 UgsV2sZGBX42A==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Cc: linux-kernel@vger.kernel.org,
	"David S. Miller" <davem@davemloft.net>,
	"Ji-Ze Hong (Peter Hong)" <peter_hong@fintek.com.tw>,
	"N. van Kempen" <waltje@uwalt.nl.mugnet.org>,
	Akshay Bhat <akshay.bhat@timesys.com>,
	Casey Fitzpatrick <casey.fitzpatrick@timesys.com>,
	Christer Beskow <chbe@kvaser.com>,
	Cunhao Lu <1579567540@qq.com>,
	Henning Colliander <henning.colliander@evidente.se>,
	Jakob Unterwurzacher <jakob.unterwurzacher@theobroma-systems.com>,
	Jimmy Assarsson <extja@kvaser.com>,
	kernel@pengutronix.de,
	Kvaser AB <support@kvaser.com>,
	Laurence Culhane <loz@holmes.demon.co.uk>,
	linux-can@vger.kernel.org,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Martin Elshuber <martin.elshuber@theobroma-systems.com>,
	Max Staudt <max@enpas.org>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Pavel Skripkin <paskripkin@gmail.com>,
	Philipp Tomsich <philipp.tomsich@theobroma-systems.com>,
	Sebastian Haas <haas@ems-wuensche.com>,
	Vincent Mailhol <mailhol@kernel.org>,
	Wolfgang Grandegger <wg@grandegger.com>
Subject: [PATCH v4 00/10] can: Fix locking, lifetime, DMA bounds, and URB teardown bugs
Date: Wed, 23 Dec 2026 14:33:45 +0000
Message-ID: <20261223143500.2034586-1-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These issues were reported by Sashiko.

This series fixes ten bugs across CAN drivers covering delayed-work
re-initialisation, DLC/frame-length validation, locking around mode
changes, USB URB anchoring and teardown ordering, DMA buffer bounds
checks, and RX DMA buffer double-free prevention.

v3 => v4:
 - Rebase onto latest linux-next
 - rockchip_canfd (patch 1): move rkcanfd_timestamp_stop_sync() to the
   start of rkcanfd_chip_start() before rkcanfd_chip_set_reset_mode() so
   any re-armed timestamp work is drained before asserting reset
 - can327 (patch 2): clarify the non-RTR line-length check wording in the
   commit message (no code change)
 - f81604 (patch 5): clear priv->clear_flags after cancelling
   clear_reg_work on the f81604_set_normal_mode() error path
 - f81604 (patch 6): remove the redundant initial f81604_set_reset_mode()
   call in f81604_close(), clear priv->clear_flags after cancelling
   clear_reg_work, and serialise f81604_set_mode() against open/close
   with a state_lock mutex and closing flag (initialised to true in
   probe and held across f81604_start() in f81604_open(), returning
   -ENETDOWN when closing or !netif_running()) so a racing bus-off
   restart worker cannot interleave open or leave carrier up during close
 - kvaser_pciefd (patch 7): advance pos by the validated nr_words
   matching the Classical/FD payload bounds check and document the
   can_cc_dlc2len() Classical CAN clamp in the commit message
 - ems_usb (patch 9): clarify the commit message to cover both
   disconnect-after-close and partial-restart double-free paths (no code
   change)

v2 => v3:
 - Rebase onto latest linux-next
 - can327 (patch 2): note -ENODATA error return accurately in the commit
   message (no code change)
 - f81604 (patch 6): align commit message with the teardown sequence and
   still enter reset mode in f81604_close() unless the device was
   disconnected (-ENODEV)
 - kvaser_pciefd (patch 7): bound DMA reads using the Classical/FD frame
   length while preserving the existing can_fd_dlc2len() word stride
 - ucan (patch 8): replace non-existent netdev_warn_ratelimited() with
   if (net_ratelimit()) netdev_warn()

v1 => v2:
 - Rebase onto latest linux-next
 - can327 (patch 2): fold Reviewed-by from Max Staudt
 - hi311x (patch 3): expand commit message to document both
   close_candev() reorderings in hi3110_open() and hi3110_stop()
 - f81604 (patches 5-6): pass a register_urbs flag to f81604_start() so
   URBs are registered only on open (not bus-off recovery) after
   controller reset, guard f81604_start_xmit() and f81604_set_mode()
   with netif_running(), and order f81604_close() as netif_tx_disable()
   -> f81604_unregister_urbs() -> close_candev() -> cancel_work_sync()
   -> netif_tx_disable() -> f81604_set_reset_mode()
 - kvaser_pciefd (patch 7): use can_cc_dlc2len() for Classical CAN
   frames (when KVASER_PCIEFD_RPACKET_FDF is clear)

Cc: "David S. Miller" <davem@davemloft.net>
Cc: "Ji-Ze Hong (Peter Hong)" <peter_hong@fintek.com.tw>
Cc: "N. van Kempen" <waltje@uwalt.nl.mugnet.org>
Cc: Akshay Bhat <akshay.bhat@timesys.com>
Cc: Casey Fitzpatrick <casey.fitzpatrick@timesys.com>
Cc: Christer Beskow <chbe@kvaser.com>
Cc: Cunhao Lu <1579567540@qq.com>
Cc: Heiko Stuebner <heiko@sntech.de>
Cc: Henning Colliander <henning.colliander@evidente.se>
Cc: Jakob Unterwurzacher <jakob.unterwurzacher@theobroma-systems.com>
Cc: Jimmy Assarsson <extja@kvaser.com>
Cc: kernel@pengutronix.de
Cc: Kvaser AB <support@kvaser.com>
Cc: Laurence Culhane <loz@holmes.demon.co.uk>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-can@vger.kernel.org
Cc: linux-rockchip@lists.infradead.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: Martin Elshuber <martin.elshuber@theobroma-systems.com>
Cc: Max Staudt <max@enpas.org>
Cc: Oliver Hartkopp <socketcan@hartkopp.net>
Cc: Pavel Skripkin <paskripkin@gmail.com>
Cc: Philipp Tomsich <philipp.tomsich@theobroma-systems.com>
Cc: Sebastian Haas <haas@ems-wuensche.com>
Cc: Vincent Mailhol <mailhol@kernel.org>
Cc: Wolfgang Grandegger <wg@grandegger.com>

Lee Jones (10):
  can: rockchip_canfd: Initialise timestamp delayed work once in probe
  can: can327: Validate DLC and skip payload copy on RTR frames
  can: hi311x: Hold hi3110_lock across CAN_MODE_START in
    hi3110_do_set_mode()
  can: f81604: Anchor TX URBs to urbs_anchor
  can: f81604: Register URBs only on open and cancel work on start error
  can: f81604: Unregister URBs before close_candev() and cancelling work
  can: kvaser_pciefd: Bound DMA word index against DMA buffer size
  can: ucan: Validate error and RTR frame lengths in ucan_rx_can_msg()
  can: ems_usb: Prevent double-free of RX DMA buffers in
    unlink_all_urbs()
  can: ems_usb: Call close_candev() before ems_usb_write_mode() on close

 drivers/net/can/can327.c                      | 17 +++--
 .../can/kvaser_pciefd/kvaser_pciefd_core.c    | 25 +++++--
 .../net/can/rockchip/rockchip_canfd-core.c    |  3 +
 .../can/rockchip/rockchip_canfd-timestamp.c   |  6 +-
 drivers/net/can/rockchip/rockchip_canfd.h     |  1 +
 drivers/net/can/spi/hi311x.c                  |  7 +-
 drivers/net/can/usb/ems_usb.c                 | 14 ++--
 drivers/net/can/usb/f81604.c                  | 70 +++++++++++++++----
 drivers/net/can/usb/ucan.c                    | 38 +++++++---
 9 files changed, 137 insertions(+), 44 deletions(-)

-- 
2.98.0.rc2.307.g244b56dba8-goog


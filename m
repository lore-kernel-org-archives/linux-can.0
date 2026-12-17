Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516288;
	b=G7bu3Vt1WdWmMYKSIvdGwT5eAH5DlosxH5eT4j1IA7x+JWsqGBy8rqBxbLCPagQej+wX
	 6VmMFwXEqa8P91Fwrk97p6mz5xVuctoj7SLmQ29fz/bdoMJ2tu4YluJpYs9ng9u+BDfoL
	 M2Lk2ML7ri989W+GTzlkl2QzJO4uK6JeBm4O5lCPKGnvRIGajRNQQNIMp7R1x56Kkf7gb
	 nXbSXKNbj8J68M5AydZwtrBLtQoNpLt3cCTJt9xNZlJnhlxmVNfhcD4/5RiJltHck15Bg
	 jjLU9LnrCeArDbybuLihMZpspaHtfNfs9ie5iZq8gj/vIrxI7M9I/fCE3/sbd1pvZfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516288;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=fWnsZymX+qR4NnuZdaGfGGHefumMCspf6AyRJ6iBRo8=;
	b=qA7HKs6h8ad2WxP5/e99VxUMK5rS+bJjC97TRyrpfrcYXw/Lnj60arO7NXDo8WdygOjt
	 KaPhfApnMynLUxnTJQMrUCm4S+IZW6OP2EZtFXiXdVje0n+O7UZ9f3tvuVsjIW9PMRtjX
	 mEcfmMSpakWUXY5E5mxJDQEMI+E2wYLYwKcRNiJ4NwooXg2uREsRQW1cUITmMNivq/Aj2
	 BqfCPdJK1ANDuc/6XE6YS7XMCFwwzksOkJZAR3Y9UhX5V7EBBmyilRounS9la/z3BQy4I
	 ddjz0qNJw2CtOSEDQU75K96ft8jwo2QERGEToEgWYH4jLIzfgZ3vRin1aL25iwDWmng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QsvvxtCW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC316606A323;
	Thu, 17 Dec 2026 14:04:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QsvvxtCW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 360771F00936;
	Thu, 17 Dec 2026 14:04:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797516287;
	bh=fWnsZymX+qR4NnuZdaGfGGHefumMCspf6AyRJ6iBRo8=;
	h=From:To:Cc:Subject:Date;
	b=QsvvxtCW2qLDgcILub5Vdhe5BVE9cwj2yuKI5OG5VGm6LKptWPg0Wqm443KegiwMz
	 Lm/eNTa53fjAOBJzzOzyrLdgyQDPeGkbJBjA5K9oiFbQdg+MtXUFHAqhS0qKKkUYFV
	 AczqSMl29+V/tDILESkDCVFvzRr4q1J0uSnt71rnaHT4eKfjxeD8flpQSmfZCSrSq3
	 bSr/yLHt3PS5DkOfTj7TeETxhOlS927XY7Z+UMvZgoqQ8KgiyNzqFr7hslA2lvnr0E
	 kDwXbdDE7DTjj8eLLrclj6sYXCW8PBLR9PgiaxJjl1XYl4bKvtpnHPIJXbwVRtjFfE
	 E8qe07VZn7Geg==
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
Subject: [PATCH v3 00/10] can: Fix locking, lifetime, DMA bounds, and URB teardown bugs
Date: Thu, 17 Dec 2026 14:03:24 +0000
Message-ID: <20261217140440.2825660-1-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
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

This v3 series incorporates the latest review feedback across can327,
f81604, kvaser_pciefd, and ucan, rebased onto latest linux-next.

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

 drivers/net/can/can327.c                      | 17 ++++---
 .../can/kvaser_pciefd/kvaser_pciefd_core.c    | 25 ++++++++---
 .../net/can/rockchip/rockchip_canfd-core.c    |  2 +
 .../can/rockchip/rockchip_canfd-timestamp.c   |  8 +++-
 drivers/net/can/rockchip/rockchip_canfd.h     |  1 +
 drivers/net/can/spi/hi311x.c                  |  7 +--
 drivers/net/can/usb/ems_usb.c                 | 14 +++---
 drivers/net/can/usb/f81604.c                  | 45 +++++++++++++------
 drivers/net/can/usb/ucan.c                    | 38 +++++++++++-----
 9 files changed, 113 insertions(+), 44 deletions(-)

-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


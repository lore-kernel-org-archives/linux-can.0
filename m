Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797182559;
	b=TqJUayM/Hrico+bIPsTio0kxArWdxl8qE877osV4wS6/AY67U/1kXEUvH3ntOjL1r1Gi
	 5VZ3mC1e50oDtRhYlBLWZEYqwSnTpN9mhjHcqiB9H8DYk6CnpIjEoj7Zep74BiHWZ3PeB
	 HMux5CKLPDhBdZq9bI6axhBpKMgOP1uVg/WAa6fNmbomR87lIHnlk1tf0BEoen1SUnnBT
	 dlLGXyiL8/H8LR7j6B9NWKW+U0NXigD4Ntco/BcfDYhOjQ30ZRarTL+Wau5T5DBoVB9Ni
	 iqoUfPmbMqPNufX7LBmHVptQluTkbjSMwc3zPQY7lHXpnifIB5JMNdccop6Qa4oxJ0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797182559;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ViGp4iDR8o6M/heMi+CuonUqT/TWueiemSoXW4h1Z9U=;
	b=Z5DRfviWg3BhQC/C8ok6hbHhiaTWvZT8F2aTyvDDiWzoylossVNJBXUv61S4rVcvL3U2
	 5p2bmARhMnOwDGWMZ2jc3SunX5zT5Sq2aS0ved9e6d79C5Qklm4awaFw5bYD4LYv+VkoA
	 oIUScWgDwnc7k1QbKtTJs8LmAZqADGS1bocQLXHxHA38dtdnFcBM2W+M0eLPqaWHsn4DC
	 S/rQeUTJtusjvmoJwB+nLbHVTW+jishF1Nc1iG+OKAeAxkpZHZ1dHBmi0QgIATNanVxEW
	 LerLa+nHw+knPIKLbdoDl1+619fvCPQJ9KG22+tssmAGQb+zssiMDyGhe3+Xae0Xwrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KI8JzCZ7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FF19606A33F;
	Sun, 13 Dec 2026 17:22:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KI8JzCZ7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E6A2C1F00936;
	Sun, 13 Dec 2026 17:22:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797182558;
	bh=ViGp4iDR8o6M/heMi+CuonUqT/TWueiemSoXW4h1Z9U=;
	h=From:To:Cc:Subject:Date;
	b=KI8JzCZ7lY98OU7e9QDAMi9G95VxdM8qUVwT0SM8YWE1sRyZw0Ak08o0X1HHzbkV+
	 iKgqmm1za0HmLaelLmnRYhdvbewd0NJae4BfiarhT7GPdL8vncj70syX/GSyEPQ7s4
	 IezVZslJwOS878rF7wMl4XT4I0jGD2EyMpSYBbDw53yAK08k2vtBjvaStezpxSjsqR
	 C6RGcKIMz7KBqvZDWvrFJXdJYTgr1K5Rz+slL/A4KFl0qGPKsfIh35xJhOJx4iFovG
	 zJfLAYIc7EzTs+v+k6Be2dxgd2tzcpDwyzvFq7P3Rgn987MD8M+rWjVdfcfd6XpY/8
	 3TJW+kTOiRlVQ==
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
	Andrew Morton <akpm@linux-foundation.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Casey Fitzpatrick <casey.fitzpatrick@timesys.com>,
	Christer Beskow <chbe@kvaser.com>,
	Cunhao Lu <1579567540@qq.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Henning Colliander <henning.colliander@evidente.se>,
	Jakob Unterwurzacher <jakob.unterwurzacher@theobroma-systems.com>,
	Jimmy Assarsson <extja@kvaser.com>,
	Johan Hovold <johan@kernel.org>,
	kernel@pengutronix.de,
	Kvaser AB <support@kvaser.com>,
	linux-can@vger.kernel.org,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Martin Elshuber <martin.elshuber@theobroma-systems.com>,
	Max Staudt <max@enpas.org>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Pavel Skripkin <paskripkin@gmail.com>,
	Pengpeng Hou <pengpeng@iscas.ac.cn>,
	Philipp Tomsich <philipp.tomsich@theobroma-systems.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Sebastian Haas <haas@ems-wuensche.com>,
	Vincent Mailhol <mailhol@kernel.org>,
	Wolfgang Grandegger <wg@grandegger.com>
Subject: [PATCH v2 00/10] can: Fix locking, lifetime, DMA bounds, and URB teardown bugs
Date: Sun, 13 Dec 2026 17:21:17 +0000
Message-ID: <20261213172231.3533738-1-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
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

This series addresses ten Critical and High severity reports across CAN
drivers, rebased onto linux-next.  The fixes cover timestamp work
initialisation in rockchip_canfd, DLC/RTR validation in can327,
CAN_MODE_START locking and close_candev() ordering in hi311x, TX URB
anchoring and open/close URB and work teardown in f81604, DMA word
bounds in kvaser_pciefd, error/RTR frame validation in ucan, and RX DMA
buffer cleanup and close ordering in ems_usb.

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
Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: Andy Shevchenko <andriy.shevchenko@intel.com>
Cc: Casey Fitzpatrick <casey.fitzpatrick@timesys.com>
Cc: Christer Beskow <chbe@kvaser.com>
Cc: Cunhao Lu <1579567540@qq.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Heiko Stuebner <heiko@sntech.de>
Cc: Henning Colliander <henning.colliander@evidente.se>
Cc: Jakob Unterwurzacher <jakob.unterwurzacher@theobroma-systems.com>
Cc: Jimmy Assarsson <extja@kvaser.com>
Cc: Johan Hovold <johan@kernel.org>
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
Cc: Pengpeng Hou <pengpeng@iscas.ac.cn>
Cc: Philipp Tomsich <philipp.tomsich@theobroma-systems.com>
Cc: Randy Dunlap <rdunlap@infradead.org>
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

 drivers/net/can/can327.c                      | 17 +++++---
 .../can/kvaser_pciefd/kvaser_pciefd_core.c    | 25 ++++++++---
 .../net/can/rockchip/rockchip_canfd-core.c    |  2 +
 .../can/rockchip/rockchip_canfd-timestamp.c   |  8 +++-
 drivers/net/can/rockchip/rockchip_canfd.h     |  1 +
 drivers/net/can/spi/hi311x.c                  |  7 ++--
 drivers/net/can/usb/ems_usb.c                 | 14 ++++---
 drivers/net/can/usb/f81604.c                  | 42 ++++++++++++-------
 drivers/net/can/usb/ucan.c                    | 24 ++++++++++-
 9 files changed, 105 insertions(+), 35 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog


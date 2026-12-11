Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796996945;
	b=ZBH3dlEyGv6wtk0387nrh2cd8RuzuCb0sIJZcI/79B4kLb120CN7ctvA8MkZ5fmcoKzv
	 9WlzT+MSGPv6qk9ULSD8MdFQ4JkjZN5I2ZFnVuViD+GYo1tWlW7E+qTBivFb9uIg1bN3e
	 16cPO+HS8ipiuwRqIJjZhef+m+7hNrtYigqQ1l1XLu6Bv1hEpo1+4cQKNVQpPfHnuyY4u
	 PWzy0dcJcA4o0D9eatzLRb0gqzMzjg4pQTtrs50s6a0lhYKxw2IR1/zhhqFh7p/4PcdOL
	 t1wu+SqjSDCH01lfOnuQW4o9HuhOY7M993daWm2Jc4a+mZdFo4qbyGpubWl2UIMxj/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796996945;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=j2Hrg0HAUa659awyY26bVWkYsL8rIvgWfwFzH7gQwT8=;
	b=CUToA+YdEY10C+S/YgO5mLXdeZXewGMClyURADAeF9IBV4PprDMjZa+LPZEMY3TgAmO/
	 y9JoLkt9Ddr97LnSUZdexdSwpPGrfKj5odz6xJP+CAuOeJVStKHiui1mudLy1dyuslIDB
	 p5nqdC3TGe+R/Aed3J8jGVtQkC5DvUryAGTVlqeGqVNaMgLRCz28BOkspWFO1QMRDNUwx
	 HC6ojKdkUJX3VqUvLVLshbrOiQadFGpGBgcVPKTURDykselOi2+zwys0L8sxwCUjFQ1Gr
	 qMCPO5aRlBYrZyfmL2TJUgdD1rvyZhbKP2gvbF19/upMmMAmPNpwDlmMyFNRgLfpZmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFrE9IeM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB85606A31A;
	Fri, 11 Dec 2026 13:49:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFrE9IeM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DEE211F0092B;
	Fri, 11 Dec 2026 13:48:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796996945;
	bh=j2Hrg0HAUa659awyY26bVWkYsL8rIvgWfwFzH7gQwT8=;
	h=From:To:Cc:Subject:Date;
	b=OFrE9IeMNf3atfhvQqWCR8TvNZOdk6fkttUK/z+i4ivuwGHcJxKBWkwVimxIH7H3H
	 Xjsu0GwESQCOo8VDDOcJDUdxtKQifzZ9XZhJb6uahSISi7jm2d1oD5LEOx6pmtZNZ5
	 yUN2SfsaJEH/xiQ+G3rkTmiRTa8VX0ZCPXOpulYuTwkLdzfCWjZk03SNRanVyJ7kTg
	 SpT1DAFZuqLJHwtEvdb6NrDCh+MsNRGTcX8vjM9tz8Jxm+lhJW96VB+aR/Bzh0wnxU
	 BGHKe8Odqpk6HlcOVXHfhunt6PiyUS77Z8X0EH3QtYBM/zgm1wmrp90zPDtNObveRy
	 KG9I7qCBIuLXQ==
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
	Laurence Culhane <loz@holmes.demon.co.uk>,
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
Subject: [PATCH 00/10] can: Fix lifecycle, bounds, and locking issues
Date: Fri, 11 Dec 2026 13:47:43 +0000
Message-ID: <20261211134857.3855305-1-lee@kernel.org>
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

This series fixes ten lifecycle, bounds-checking, error-unwind, and
locking bugs across the CAN core and drivers.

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
Cc: Laurence Culhane <loz@holmes.demon.co.uk>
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
  can: f81604: Cancel clear_reg_work on f81604_start() failure
  can: f81604: Cancel clear_reg_work after unregistering URBs on close
  can: kvaser_pciefd: Bound DMA word index against DMA buffer size
  can: ucan: Validate error and RTR frame lengths in ucan_rx_can_msg()
  can: ems_usb: Prevent double-free of RX DMA buffers in
    unlink_all_urbs()
  can: ems_usb: Call close_candev() before ems_usb_write_mode() on close

 drivers/net/can/can327.c                      | 17 +++++++++----
 .../can/kvaser_pciefd/kvaser_pciefd_core.c    | 17 ++++++++++---
 .../net/can/rockchip/rockchip_canfd-core.c    |  2 ++
 .../can/rockchip/rockchip_canfd-timestamp.c   |  8 ++++++-
 drivers/net/can/rockchip/rockchip_canfd.h     |  1 +
 drivers/net/can/spi/hi311x.c                  |  7 +++---
 drivers/net/can/usb/ems_usb.c                 | 14 +++++++----
 drivers/net/can/usb/f81604.c                  |  5 +++-
 drivers/net/can/usb/ucan.c                    | 24 +++++++++++++++++--
 9 files changed, 75 insertions(+), 20 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog


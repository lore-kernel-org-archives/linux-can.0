Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797589243;
	b=0aIPgRb2fu5B6/FuUcz15lxOBJUqzzssw3RC/YhUAkgusRbzc5XF1geeKgEEGpJ0Xooh
	 dzL65L0qW/DwCqqNmHPpTjawwBUjJBuy0m3cQ3P3ys9WXanU0CFe8nlqvW4Wy0ZnBmZx6
	 39JYGTvGGOZXkRHXrk2ULmg6exa50ZnP9cvfMFXlCBH1uLdlTdvYDFInMh54sSMwXoDm1
	 L0Nw1Eyf/hsvafl2aEBPbQ7lh1S7yvNrzZszlVC1DzUZjFPuCkRUN1V48roa4eH6medjJ
	 Y91D6xiezQRMfmnYi1LOiwwQar/9HXAIlVWUNJxn1IQAj2jCXRbW6RypapTTxE0zi3w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589243;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=7CkVYDmLUzO2xWSJ3jIXD+t/+4vEcyDT2tFOSBJoxA8=;
	b=TJ+mUj1VB48HGxmQVN4Mo9vQasLVbq3VI3NcV1hoLKkxj3OGAwQmx6kjjCcF3bXxYmCo
	 7cH8TdMPgn8Uhvekwz/rnW0Y6YZi3xOzEQYJVSBkc168bRe+khcZMtFoIuzn9gCKYoErh
	 CO4gZ/qimoY0CA+0j3oXQ0mnC+g6NeZ65pUA0/yrD/Cjp950DGKtsXu1ep0wTYZdwOPqL
	 +DLQlxDbOPC+PguPt6x1Ty/RvP9v3G8JUQXmmfg+v3AxN2qEGWV8Lb5xrFLeTtO1ERz1K
	 thgdFN0oVH6hDg4GIgB96A0neELfLPolGSZdrrly/bJybd4e9TPa9W69VBIgFQjvA4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="av8vu6/X";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1EF1606A32E;
	Fri, 18 Dec 2026 10:20:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1EF1606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=av8vu6/X
Received: from pengutronix.de (p20030102af17cb00ce3a85e7338f6e9b.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:ce3a:85e7:338f:6e9b])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 4B1A4201223;
	Fri, 18 Dec 2026 11:20:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797589238;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=7CkVYDmLUzO2xWSJ3jIXD+t/+4vEcyDT2tFOSBJoxA8=;
	b=av8vu6/XA1hG7Z1uHBMHra+GAr1vTb60ntdLvdlgVUdwsZfKICXFJOM7SeejltBRo77AD9
	85NgWRfeV2cGhhY7PPilNoev/6CkdSGuYsOtpXkEiqJl+eB6F6iP5K5UgC8VmY8PY9cxaG
	DTuYDcrpNAzpG+mBaxsEOlIAIqB2o9drkQiyjAAZRjJph5uRsmVRzZwasT4jqavnYlmWJO
	OARu9jXPEf+5gee0ChNwg1qFiVKI7EpHLU5wWotgfPFMZ3hH4JmjimZUSy/TuTpHpY8lA2
	PXhvBbxqak1c6LOV29GObL3gjENu5es2gw0TQ9rKqydateEKYFiM/4o0fzsN7g==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797589238; a=rsa-sha256;
	cv=none;
	b=buG2pWSm5tnnaa9SKb8B9KLV0GrAN50Kpgq5/Mt0vQVqY3sFxeMMMh27k6g0NOaIKP/yBn
	rWdpHOaR0xbCq2379N5loRgnTyY/UujYp1c97Jdt+C0bai1Nagqb3qwlsg2pQ4DREsh1cn
	KyV1JULxGV/D0ApfqYmfMEawgPx4fDgvOPsfdrDDeSMdl1p5Lq8XlTmJQkV3zl3yAhavgL
	RJxRZbGV0z8W8g8vGITABRZuvk/pO/NI+skwH/iVqtGt0FDEMEuRp566+pEqTdOYPawKuK
	VgWSY1h/mQ2S6EeE+YkBeiLglPMR7UHX7aTE2P+vFzl6J+SLvH25v/Yh7ul7bA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797589238;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=7CkVYDmLUzO2xWSJ3jIXD+t/+4vEcyDT2tFOSBJoxA8=;
	b=B4cA/wWb5oBfRlGr/Kl7+Tlq3KKqnGzQejuUSXyOqAnTgbtfWB7Zc8SI6Aan6nyEX3gKE4
	l2FSVzDpqsPft5tE0W2oPNcoi9mOfTr3lCIBf0IzXJjqcQ0OnUTmwEHNy4vunhonCqrLRX
	0WSpUx7XVeqwe2S5R0LFO+eH+vyywzyv0ioiYIt+ms1NXNnqK3g/R11HfWkf6bWIKZD5i5
	CQXYxrKf/EDClYB7pCXA2koidfHZHKvS+YRyXoeMCxT7V2HptW1vCstMgi8M8dqsUf6ZiC
	i2DkN2u+FB5vERDpgCXI/I9kLia2lqtGmZlP28gLofaFXQaEyO2LdqxCDubDBg==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de
Subject: [PATCH net-next 0/16] pull-request: can-drivers-next 2026-12-18
Date: Fri, 18 Dec 2026 11:02:12 +0100
Message-ID: <20261218102036.781628-1-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hello netdev-team,

to keep the PR sort-ish, I've split up the CAN patches for net-next
into 2 pull requests:
- linux-can-next-for-7.5-20261218 touching "net/can"
- linux-can-drivers-next-for-7.5-20261218 touching "driver/can/"

This is the pull request for "drivers/can" of 16 patches for
net-next/main.

The first patch is by Ethan Nelson-Moore and replaces GPLv2 license
headers with SPDX-License-Identifier.

Gerhard Uttenthaler's patch removes the driver for the obsolete EMS
CPC-CARD PCMCIA hardware.

Patrick Zhang contributes 2 patches that fox the order in the ndo_open
callback of the xilinx_can and ctucanfd driver, by enabling NAPI
before starting the controller.

Wentao Liang's patch for the flexcan driver fixes a OF node reference
leak.

The next 4 patches are by Liu Changjie and add support for the
SpacemiT K1 CAN controller to the flexcan driver.

Quchaosheng's patch for the cc770 driver fixes a clock divider check
in the probe callstack.

The next 2 patches are by Fan Wu and fix a potential use-after-free in
the kvaser_pciefd driver and a potential use-after-free in the ems_usb
driver.

A patch by me fixes a potential use-after-free in the esd driver's
xmit callback.

Anton Olsson's patch for the kvaser_usb driver refactors the USB
endpoint lookup.

The patch by Cen Zhang also target the kvaser_usb driver and validates
the data received via USB before parsing it.

And the last patch is also by Anton Olsson, fixing a potential crash
in kvaser_usb's probe function.

regards,
Marc

The following changes since commit d3b2e59b37b1d0ac7523f8af27388cd013f86b6a:

  tools: ynl-gen: avoid shadow local variable declarations (2026-12-17 17:59:34 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/mkl/linux-can-next.git tags/linux-can-drivers-next-for-7.5-20261218

for you to fetch changes up to b77369a2e0e46a9bbc173df72274e6647cdcf0de:

  can: kvaser_usb: fix potential crash in probe (2026-12-18 10:44:21 +0100)

----------------------------------------------------------------
linux-can-drivers-next-for-7.5-20261218

----------------------------------------------------------------
Anton Olsson (2):
      can: kvaser_usb: refactor endpoint lookup
      can: kvaser_usb: fix potential crash in probe

Cen Zhang (Microsoft Security FORGE Labs) (1):
      can: kvaser_usb: validate command format before parsing in hydra receive path

Ethan Nelson-Moore (1):
      can: replace GPLv2 license headers with SPDX-License-Identifier

Fan Wu (2):
      can: kvaser_pciefd: fix use-after-free in bec poll timer
      can: ems_usb: use usb_kill_urb() to stop the intr URB

Gerhard Uttenthaler (1):
      can: sja1000: remove the EMS CPC-CARD PCMCIA driver

Liu Changjie (4):
      dt-bindings: can: flexcan: document the SpacemiT K1 controller
      can: flexcan: use 32-bit writes to initialize ECC RAM
      can: flexcan: add support for SpacemiT K1 CAN0
      can: flexcan: document SpacemiT K1 hardware features

Marc Kleine-Budde (3):
      Merge patch series "can: enable NAPI before starting the controller in two drivers"
      Merge patch series "Add support for the SpacemiT K1 CAN0 controller"
      can: esd: acc_start_xmit(): avoid use-after-free of skb after can_put_echo_skb()

Patrick Zhang (2):
      can: ctucanfd: enable NAPI before starting the controller
      can: xilinx_can: enable NAPI before starting the controller

Quchaosheng (1):
      can: cc770: fix the clock divider check on the platform bus

Wentao Liang (1):
      can: flexcan: flexcan_setup_stop_mode_gpr: fix OF node reference leak

 .../devicetree/bindings/net/can/fsl,flexcan.yaml   |  21 +-
 drivers/net/can/c_can/c_can.h                      |   5 +-
 drivers/net/can/c_can/c_can_main.c                 |   5 +-
 drivers/net/can/c_can/c_can_pci.c                  |   5 +-
 drivers/net/can/c_can/c_can_platform.c             |   5 +-
 drivers/net/can/cc770/cc770_platform.c             |   2 +-
 drivers/net/can/ctucanfd/ctucanfd_base.c           |   6 +-
 drivers/net/can/esd/esdacc.c                       |  12 +-
 drivers/net/can/flexcan/flexcan-core.c             |  29 +-
 drivers/net/can/flexcan/flexcan.h                  |   1 +
 drivers/net/can/ifi_canfd/ifi_canfd.c              |   5 +-
 drivers/net/can/kvaser_pciefd/kvaser_pciefd_core.c |   3 +-
 drivers/net/can/sja1000/Kconfig                    |   7 -
 drivers/net/can/sja1000/Makefile                   |   1 -
 drivers/net/can/sja1000/ems_pcmcia.c               | 316 ---------------------
 drivers/net/can/usb/ems_usb.c                      |   2 +-
 drivers/net/can/usb/kvaser_usb/kvaser_usb.h        |   2 -
 drivers/net/can/usb/kvaser_usb/kvaser_usb_core.c   |  19 +-
 drivers/net/can/usb/kvaser_usb/kvaser_usb_hydra.c  | 166 ++++++++---
 drivers/net/can/usb/kvaser_usb/kvaser_usb_leaf.c   |  30 +-
 drivers/net/can/xilinx_can.c                       |   6 +-
 21 files changed, 232 insertions(+), 416 deletions(-)
 delete mode 100644 drivers/net/can/sja1000/ems_pcmcia.c

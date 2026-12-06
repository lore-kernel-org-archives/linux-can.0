Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796578777;
	b=XYmfPfoztIKHMp+ojG7REa4u+w+vQ0GTXAc3VCzTu2jb+zpnBqsp0Ue2U4diP5BTzPnb
	 XwFEt3xLliUqFEypJFlZR6R5EKUIFblOpj06VZ/2BQXviWH/92iuqYiulh189+DY81jzu
	 bAp3lO8y7B/pynZSs9pkxqXg/nhAr8lsXZR84qis+A+NOXyXoYXhcBrShee4Y0Ytr1Nz4
	 moTNWX0Uc1gikYN5Vzgy8FWI0m+OsvggsxSbdyegvXbP9hvb5Wngby037eYlh2MhlW9qm
	 To/u19nLzIDWedC+Oa0JEE7CFtKjrBSk+IPU1rTeJYick2R/rcijgyOGS6O3nR6gQIw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578777;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RwK9UFEPsIxbbQN1dGKVPiY84HMw46oNosveeaTtUcc=;
	b=E3JjyyYCMLS2G7yN0p29vAQgfbV5d1fvYzejOSZ99UZBsxqWywv4OADtrkeC6yw/TDRM
	 XUS7pgz57PjFD6EeZjME6vkPgnPQ2gTvo4hnUJB5eSV6q1kdVA7x61IUUkMzZX5YQe6iH
	 o75uFkxhkPeJORenVvOnS1AHlcVat9wUEBI97sNaOrU+q7MCIB6NxPPrUKHJzEKdOhEi/
	 EpPcU7RuZZZLgwI+2TMlE16ZvWDo6jA0SXmVs6clq6KHB0SzJSvhTf/wWpbXlZmoe+tNK
	 hr/kPnL9nlR6DMJ/qHVp/lcr52XzHYJO873ujrU2CGm238uu+8E6xJ3+AIlcomCzoXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="N/FSpH+0";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99680606A31F;
	Sun,  6 Dec 2026 17:39:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99680606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=N/FSpH+0
Received: from pengutronix.de (p20030102af17cb00de37061c349f40a6.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:de37:61c:349f:40a6])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id D67522008E8;
	Sun, 06 Dec 2026 18:39:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796578773;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=RwK9UFEPsIxbbQN1dGKVPiY84HMw46oNosveeaTtUcc=;
	b=N/FSpH+0PoPirPVdX5QocLa4gMedIMBlHcb7NhSkBv8R8d8hG/JCDs6axN8DmEqsiPQTAj
	3W396gH33659jCKHbq8Qn2etRy+JFJ2Rx1NrIkwg+p8XXq/WaQGxWnDc0+v0Jm9vzhowUk
	/0EYC6GXbM1EPbROmy9CPktFgiJCo9Z/1/QQ/Aen1/6dF8f5to+vjSs8l3/u37sytBywP7
	dh3HNTXN+BoXXc1Cnbd/ZY0aWzlSXJxOvI1tkZv8E8HL+3aLGTvTg4f/2aC47zrvuWhYqI
	RckAtjjkZ/LphEf/QUxq2jRXnf3kD2IBD88R9BFIZWb+KxmcOxp7XmT3lYrdlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796578773;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=RwK9UFEPsIxbbQN1dGKVPiY84HMw46oNosveeaTtUcc=;
	b=PArFujvtHy1oyIxeSnF8GXIAaVZpP6P6m1Bh5YoLoX0GOXzpoWfwBznZ6wKoVzMCFBoq5h
	Snj9TW9XzCnGUG5mg3IxZ9cLosTNYCr3E6o8lH+heyPl00Tg44ZhJBdrHTffxOHhhYJl0/
	Oq3QWb6CSPvU+5quRUemVYKFgCAUjq5hk/UJzJLET/ktacfcpQX1Jrvvqt66RT76fIS5xo
	V64AzNiRFO7QZKPejriL6yh8Xu2Kmd9rR/jjzQ/Am9RaCmQMOfPoJSz5umS2lEkljkwa9I
	agoKMvpfU/Ah851451Bs3nTYEcF+dhHFroo5Pt0sAdtQM/cRL5SyTN1wKqgcUg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796578773; a=rsa-sha256;
	cv=none;
	b=Ow8pF3k33gaqpTk9IIaMXT32JmYUlZfB2ypZUab9V69dEc9y/fNN7Bw/BqzwGqJGc2OQzj
	43JStrBCA+5tw54knCePVwxlIleQXM45vG1g5JTKwRTjrhTkA1I9bi83FThRzcSZ3wr63w
	3AhOUC3DXSI+oOhuzVja0zUvFg7MvicOZ0Lg4/GHScdKjRcvJWnJgkLYkBJX3fsbCtOliB
	8hx7AkVKq07JG91EPPr4PEtCBCPeZ5qSp3Szn1jE2mqGFJVIR17oMXpcm1nVFl7bC0Citn
	dflCnJzEYkIhYx71Fy97m5s2KzvPD1ZyXvbAqtkaydSDOL4nt993EutyAqkyBg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	kernel@pengutronix.de
Subject: [PATCH net-next 0/24] pull-request: can-next 2026-12-06
Date: Sun,  6 Dec 2026 18:37:05 +0100
Message-ID: <20261206173931.2992820-1-mkl@pengutronix.de>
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
Content-Type: text/plain; charset=utf8
Content-Transfer-Encoding: 8bit

Hello netdev-team,

this is a pull request of 24 patches for net-next/main.

The first 9 patches are by Oleksij Rempel and add self tests for the
CAN J1939 protocol.

The remaining patches target the peak_usb driver and fix various
problems mainly found by LLM review. The first is by Tristan Madani,
next by Stefan Günther, the remaining ones by Stéphane Grosjean.

regards,
Marc

The following changes since commit 76c4fde2458287eb92924f35fe7888e5fc427ed5:

  selftests: net: nl_genl_mcast: unload drop_monitor if already loaded (2026-12-05 23:56:15 -0500)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/mkl/linux-can-next.git tags/linux-can-next-for-7.5-20261206

for you to fetch changes up to b5c4c80905a134969ed0170dd6365704ea7bb9b2:

  Merge patch series "can: peak_usb: fixes and input validation hardening" (2026-12-06 18:31:18 +0100)

----------------------------------------------------------------
linux-can-next-for-7.5-20261206

----------------------------------------------------------------
Marc Kleine-Budde (2):
      Merge patch series "selftests: can: add J1939 socket and transport tests"
      Merge patch series "can: peak_usb: fixes and input validation hardening"

Oleksij Rempel (9):
      selftests: can: install net/lib.sh with the CAN tests
      selftests: can: add J1939 test helper header and library
      selftests: can: add J1939 base functional tests
      selftests: can: add J1939 socket option and metadata tests
      selftests: can: add J1939 addressing and concurrency tests
      selftests: can: add J1939 wire-format tests against CAN_RAW
      selftests: can: add J1939 TP/ETP multi-frame tests against CAN_RAW
      selftests: can: cover J1939 transport abort and timeout paths
      selftests: can: check SO_J1939_PROMISC receive effect

Stefan Günther (1):
      can: peak_usb: fix missing CAN_ERR_FLAG when reporting error counters

Stéphane Grosjean (13):
      can: peak_usb: harden PCAN-USB message validation
      can: peak_usb: replace open-coded bitmask operations with bitops
      can: peak_usb: harden channel handling in PCAN-USB FD
      can: peak_usb: fix RX cursor desync for self-received RTR frames with SRR
      can: peak_usb: reject records for unset channels in PCAN-USB Pro
      can: peak_usb: register the netdevs only once all channels are set up
      can: peak_usb: validate the data length of PCAN-USB Pro CAN records
      can: peak_usb: don't read past the message in PCAN-USB Pro decoders
      can: peak_usb: dump undecodable URBs once and rate limit decode errors
      can: peak_usb: don't return an uninitialized PCAN-USB CAN channel ID
      can: peak_usb: pass the dev_num argument of PCAN-USB Pro GETDEVID
      can: peak_usb: don't send uninitialized stack bytes to PCAN-USB devices
      can: peak_usb: don't send uninitialized heap bytes in restart commands

Tristan Madani (1):
      can: peak_usb: fix use-after-free on PCAN-USB disconnect

 MAINTAINERS                                        |   1 +
 drivers/net/can/usb/peak_usb/pcan_usb.c            |  77 +-
 drivers/net/can/usb/peak_usb/pcan_usb_core.c       | 111 ++-
 drivers/net/can/usb/peak_usb/pcan_usb_core.h       |  10 +-
 drivers/net/can/usb/peak_usb/pcan_usb_fd.c         |  91 +-
 drivers/net/can/usb/peak_usb/pcan_usb_pro.c        |  85 +-
 tools/testing/selftests/net/can/.gitignore         |   6 +
 tools/testing/selftests/net/can/Makefile           |  26 +-
 tools/testing/selftests/net/can/config             |   3 +
 tools/testing/selftests/net/can/j1939_gw.c         | 130 +++
 tools/testing/selftests/net/can/j1939_helpers.c    | 593 +++++++++++++
 tools/testing/selftests/net/can/j1939_helpers.h    | 328 +++++++
 tools/testing/selftests/net/can/j1939_lib.sh       | 171 ++++
 tools/testing/selftests/net/can/j1939_tests.h      |  99 +++
 tools/testing/selftests/net/can/test_j1939_addr.c  | 233 +++++
 tools/testing/selftests/net/can/test_j1939_addr.sh |   4 +
 tools/testing/selftests/net/can/test_j1939_base.c  | 241 ++++++
 tools/testing/selftests/net/can/test_j1939_base.sh |   7 +
 tools/testing/selftests/net/can/test_j1939_multi.c | 964 +++++++++++++++++++++
 .../testing/selftests/net/can/test_j1939_multi.sh  |   4 +
 tools/testing/selftests/net/can/test_j1939_opts.c  | 442 ++++++++++
 tools/testing/selftests/net/can/test_j1939_opts.sh |   4 +
 tools/testing/selftests/net/can/test_j1939_wire.c  | 202 +++++
 tools/testing/selftests/net/can/test_j1939_wire.sh |   4 +
 24 files changed, 3718 insertions(+), 118 deletions(-)
 create mode 100644 tools/testing/selftests/net/can/j1939_gw.c
 create mode 100644 tools/testing/selftests/net/can/j1939_helpers.c
 create mode 100644 tools/testing/selftests/net/can/j1939_helpers.h
 create mode 100644 tools/testing/selftests/net/can/j1939_lib.sh
 create mode 100644 tools/testing/selftests/net/can/j1939_tests.h
 create mode 100644 tools/testing/selftests/net/can/test_j1939_addr.c
 create mode 100755 tools/testing/selftests/net/can/test_j1939_addr.sh
 create mode 100644 tools/testing/selftests/net/can/test_j1939_base.c
 create mode 100755 tools/testing/selftests/net/can/test_j1939_base.sh
 create mode 100644 tools/testing/selftests/net/can/test_j1939_multi.c
 create mode 100755 tools/testing/selftests/net/can/test_j1939_multi.sh
 create mode 100644 tools/testing/selftests/net/can/test_j1939_opts.c
 create mode 100755 tools/testing/selftests/net/can/test_j1939_opts.sh
 create mode 100644 tools/testing/selftests/net/can/test_j1939_wire.c
 create mode 100755 tools/testing/selftests/net/can/test_j1939_wire.sh

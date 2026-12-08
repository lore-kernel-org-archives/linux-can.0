Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796761997;
	b=48X+56g9rsLEDLkr7EvEhedEzbiAMO3qMYGDCHYtf5b+6NLlaZTS8YK2cFcR83pkpKyw
	 vEdq5F4vIGQYEuK4xbPMB/vLNwYJZFSpBv7JzF/OahCQ3r3SF2E5DdTKNxoQy7batyjl/
	 V56VEW8/Wi+AWAWU1UQQIDoMxD8HpjPTGsrsMInjNbMebMJC+2zMClNpCMydS95/IxVM3
	 28TAcHPruUOdbbOfqx74uJtxexnz7r5XW4fiXi/SFnxXoTI2gd5z/GChsIWVekOg9TCOR
	 tg2baEN8dS1a9FkZXBH57i3Ly2k7EQqPGc2OBmtVk6dLGoT1rOHnv6N7bwE1Hw5u79w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761997;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=PCLKP4grthulBu6kcsh2ms5Dy/Ck1+59e7eNSoAuikE=;
	b=Ed/ZFlTsgSoDftgTHVimPUHqDVX+mQWrfyvDztPsY6FjtB8atwCD0hdG/2HJcAS7x4Di
	 7/r0Mb7Q14Ie4SoFBQ+h+Qupf8LBDyFBl9a58m7wvCypCl3N0b5QP38Yqym02+r334Bp2
	 4Qu5OtQulLzEc+ukoxELFUXW0zfxnqFe7OvW0mY+TDFsJoZaRouqZOVLm+iWffWlVqeVP
	 RoZXBmGQXfTL59qEYHNHZ07c3cX7h8Brpa1DvQXABB9TmJtiOE7vNqGLNQViuEcGmrfad
	 bQwlNEm+CGiSyPj2EK5StOwWr60liza4a8DGfMHn660qC7N/5k9bvczQbGysSobpypg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Eld3vCGm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DF2E606A31D;
	Tue,  8 Dec 2026 20:33:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DF2E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Eld3vCGm
Received: from pengutronix.de (p20030102af17cb00a0c5f6d9cd7f933d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:a0c5:f6d9:cd7f:933d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 13914200207;
	Tue, 08 Dec 2026 21:33:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796761993;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=PCLKP4grthulBu6kcsh2ms5Dy/Ck1+59e7eNSoAuikE=;
	b=Eld3vCGm5CcW67XuD/CzP0GPxdRB679bW5oSWRRLnqPxDhSEJtVEG3tC5SzHop+cl0nfY5
	m7PLYdBflsxQky3xU54hFYcQZKJPgsMZpO/hWdkEbwXgW1UuL6ZjWx4rVKIjA3L6pI75Rr
	eUH5iCO39pdjz3J0D2UsfFpegmHeiB35szARRloTg9gC/71lh6k1rOr0pdika+4ctyTvvX
	LHeKLbjTFaSP/RfMtMArNeZSssKtHOk4lE8XPwNnxD/L6M50NFpzqbGHRIRmLmQZeSJzoL
	kL90mH4s29QC9Zb4XwiaUDefAdow7BguFJ/JrBgi5kO3Wt5bmtf/NTb8E1TyUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796761993;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=PCLKP4grthulBu6kcsh2ms5Dy/Ck1+59e7eNSoAuikE=;
	b=IfLjbIycCuqw4551UeYeyFaR8Vujd1Y8H+3WbH3YmayDI/n59wqd4Hey5G4DFnHNqwLhCE
	vLw3YEn0k7UxpYFxcQ061FkW+TzO6bb4ZF1QwDkWUuHhXpztgvIuYFMwet16ZQ3y0FeLoP
	wf4bPS9X7ZS7530xF8rczsmmj5WZlx76onlmMFgin64FQJv1IrgTZmGb4FPrHu7aB9Vs/s
	CpLFnuikZ8R/99jZzkv+fZT2ppF9pCQcGV3KD6ia0wW+5gTL1Z4nmcZW6qvwak6DG0cCl4
	W4itOaIwULYvHo5NmbANb/RRoWP+NXgpeIV9iUa5JNwI9tmE7yH/YIZp4sboiw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796761993; a=rsa-sha256;
	cv=none;
	b=ZORUFZ+aJv4yP3ezcBDQfylWrryvskHwDtL5qTREWQKzwGPVGoLozCS+ggc/B0rNGEgYJZ
	g8VzfmWzMjrHuY9NB+ti/NpwEYehZ6Q6JZ47iGCDlBQ6CPiyV6FYdtuPp0GzX225Bw1Zk+
	3xEwFJbvPjc7HX+F40YbB2C1a7HTdeZkHO5PGmgYGDhRqwszGA4wlE2ZSgdnV3fhrLg29S
	QGkjST/yUFrpdNdpkRrROsgkCrvN0unowrtgN1SU614puYg/8hmVYIOZqCeP1EI1xBlm4g
	bgfkoEL9VHwqe30V3q5E5DvobjWnNe8ZTAO+1vCPsV9y8mQKKwNIubwuQYdRTg==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de
Subject: [PATCH net-next 0/33] pull-request: can-next 2026-12-08
Date: Tue,  8 Dec 2026 21:30:07 +0100
Message-ID: <20261208203310.3507667-1-mkl@pengutronix.de>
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

this is a pull request of 33 patches for net-next/main.

The first 9 patches are by Oleksij Rempel and add self tests for the
CAN J1939 protocol.

The remaining 24 patches are by Oliver Hartkopp, target the CAN ISO_TP
protocol, and bring memcg accounting, fixes and cleanups.

regards,
Marc

The following changes since commit 32f501970f1d0449b2f30e037de77afc8adc0689:

  Merge branch 'net-ethernet-ti-am65-cpts-add-ptp_sys_offset_precise-support' (2026-12-08 15:18:11 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/mkl/linux-can-next.git tags/linux-can-next-for-7.5-20261208

for you to fetch changes up to e5d157c90c0cf35c4414c4bfb689a28e6a4e2926:

  Merge patch series "can: memcg accounting, CAN_ISOTP fixes and cleanups" (2026-12-08 21:28:34 +0100)

----------------------------------------------------------------
linux-can-next-for-7.5-20261208

----------------------------------------------------------------
Marc Kleine-Budde (2):
      Merge patch series "selftests: can: add J1939 socket and transport tests"
      Merge patch series "can: memcg accounting, CAN_ISOTP fixes and cleanups"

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

Oliver Hartkopp (24):
      can: raw: read socket options under conf_lock in raw_getsockopt()
      can: isotp: read socket options under conf_lock in isotp_getsockopt()
      can: enable memcg accounting for user triggered allocations
      can: isotp: do not send FC.OVFLW in listen mode
      can: isotp: check the CAN_ISOTP_OPTS values before applying them
      can: isotp: add the frame transmission time to the CF broadcast gap
      can: isotp: limit the frame transmission time to the N_As/N_Ar timeout
      can: isotp: add N_As timeout monitoring for SF/FF/CF
      can: isotp: add N_Ar timeout monitoring for FC
      can: isotp: check the CAN FD tx_flags in CAN_ISOTP_LL_OPTS
      can: isotp: reject reserved STmin values in CAN_ISOTP_RECV_FC
      can: isotp: ignore CAN_ISOTP_CHK_PAD_DATA without CAN_ISOTP_RX_PADDING
      can: isotp: drop frames without N_PCI
      can: isotp: drop FF frames with invalid length extension
      can: isotp: check the minimum FF_DL
      can: isotp: check the data length of the last CF
      can: isotp: drop inline keyword, let the compiler decide
      can: isotp: rename rx_lock as it has become state machine lock
      can: isotp: introduce isotp_invalid_canid() to verify proper CAN-IDs
      can: isotp: rename variable for the required content length
      can: isotp: rename checkpad functions returning bool values
      can: isotp: change return type of functions to void
      can: isotp: rename pointer in isotp_rcv() prototype
      can: isotp: introduce CAN_ISOTP_MIN_TX_DL

 Documentation/networking/iso15765-2.rst            |  37 +-
 MAINTAINERS                                        |   1 +
 include/uapi/linux/can/isotp.h                     |  23 +-
 net/can/af_can.c                                   |  12 +-
 net/can/bcm.c                                      |  10 +-
 net/can/isotp.c                                    | 486 ++++++-----
 net/can/j1939/main.c                               |   2 +-
 net/can/j1939/socket.c                             |  12 +-
 net/can/raw.c                                      |  78 +-
 tools/testing/selftests/net/can/.gitignore         |   6 +
 tools/testing/selftests/net/can/Makefile           |  26 +-
 tools/testing/selftests/net/can/config             |   3 +
 tools/testing/selftests/net/can/j1939_gw.c         | 130 +++
 tools/testing/selftests/net/can/j1939_helpers.c    | 583 +++++++++++++
 tools/testing/selftests/net/can/j1939_helpers.h    | 327 +++++++
 tools/testing/selftests/net/can/j1939_lib.sh       | 171 ++++
 tools/testing/selftests/net/can/j1939_tests.h      |  99 +++
 tools/testing/selftests/net/can/test_j1939_addr.c  | 233 +++++
 tools/testing/selftests/net/can/test_j1939_addr.sh |   4 +
 tools/testing/selftests/net/can/test_j1939_base.c  | 241 ++++++
 tools/testing/selftests/net/can/test_j1939_base.sh |   7 +
 tools/testing/selftests/net/can/test_j1939_multi.c | 964 +++++++++++++++++++++
 .../testing/selftests/net/can/test_j1939_multi.sh  |   4 +
 tools/testing/selftests/net/can/test_j1939_opts.c  | 437 ++++++++++
 tools/testing/selftests/net/can/test_j1939_opts.sh |   4 +
 tools/testing/selftests/net/can/test_j1939_wire.c  | 202 +++++
 tools/testing/selftests/net/can/test_j1939_wire.sh |   4 +
 27 files changed, 3832 insertions(+), 274 deletions(-)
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

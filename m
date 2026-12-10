Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796895137;
	b=4/4Zxkz/3HiTHhHGY90hXVlfJ0uWgfr5ClUAoKuCa9kYapDex54kXJmmWneORgx5J8qC
	 GuTJHfBl9XAMAP4Fe9lWPrqv3SWPERUK5sTaMdX96wYWouU8GUjymi3Cwx8r5xN24r24y
	 4Ai0BuWpXeFWhLzwbN/KhUbMzptttjAHv2OU2CQ5P87lWcsKo7VckTQ8DklLXURAoL+eQ
	 PPrsfL7jfL8T2bHJIgJ6lPRg6tpY27eJsSgBKm7We+K1yEXYj0QZT5//Umdw/BkZ+ndWc
	 jTJAdaT5wCmtt9icDSlDHy7wDdgqzFtOywTOcwvFWU2pdus/q8hvkzA3uXeBSKSnzaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895137;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=z5VvXRqvhqyPuADsqzaq3EujBTTzH7VXul5+3tzSa60=;
	b=qweIMvIsNs59h+NusGVihEAkIlfbVOrtHz/3Eg4e8/Ti6b7PoMq/C6iN5CfTBKrU/LiB
	 /orjLKw7Z73wWTTgtefG5grgG06JUY5ZOw6Q0TXTmqOQmcr2uaCPcyrOD7z7gdpIVLct8
	 XbRO5aexKJmd3atdbsjjxmMhRrmxdrSfU2rHDB0AaRx2clu4V+ezqrdjebWgoPALln4NS
	 3+7gPbH89opyQWINut0+M7E1uQWBbMVrAHd/+j5BTNUKFnwtnZl1rY5wU/3me7jMV6hSl
	 7RUdQncDUfrfEdoHbu3dF1WM+Zd4i42JeT8mK2Qntr4K9P/CVZHu9qVrhO186dw6F7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="UJi/uJIT";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1407606A31A;
	Thu, 10 Dec 2026 09:32:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1407606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=UJi/uJIT
Received: from pengutronix.de (p20030102af17cb009256b99205af552d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9256:b992:5af:552d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 43974200207;
	Thu, 10 Dec 2026 10:32:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895133;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=z5VvXRqvhqyPuADsqzaq3EujBTTzH7VXul5+3tzSa60=;
	b=UJi/uJITwzmM+C0DeB5ifRH1HnA2lOeaQJUQyobZOXrJt7W+Y669cjV8rPdscqRPSNcbuv
	175aFGxq81aieERD3c6SApvewptlni0AewdTGq4L34TV7pLD64fNE87im0ZOaejk5IFfED
	Cp9HB9LrDodwhHXrg2nI84B9E0xl1dheXgPu19suamhO0MU5Qw/nlNrzKvVRZkVmVBe5G+
	NLk3RRD2hSMgqu5gXMHszz4+g9w9A5EMOrETlUSNwXMqJBxwX/CQc8gybX7k/mr1OnKOg0
	jdmcevBcV66/bMzdSKtZAB3rQ+hwTle9IRqmcPpNmFD53bqct55vlFh6Ul94Dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895133;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=z5VvXRqvhqyPuADsqzaq3EujBTTzH7VXul5+3tzSa60=;
	b=VFsZS7mERftPjqScnGwKKSKKdAIMrnGuIVdcapl9BirxPX+Ht2w48lPFU2WLMkDCDbM9C4
	nzfkIa4StC8W31yZPQK/WSIk4ijN/akdBXt5WIJRXAZdbxUf8TyW+9sciKh6yf8l6/lRit
	xS77GCKnEx4qsgSBFv/+0thbC0wOTcf9/qPTa+Ju1AetjqBBi6FMrL39DrmjpDZv7ZUSuA
	IqbMyhDcpZkPzTiUzJTUu2KkLgVNrpvRlDk4Yaw3L1c7vFfl7f78JkCCUxd4nTWbxWYoeT
	vTKUa1gshegUmQEN3EZxteikaQXPpAXA9wolLp/6qqkkHbNVi5muJZsVXBAwsA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796895133; a=rsa-sha256;
	cv=none;
	b=OfPD9Lyn5rYWNxmbo8W7ZhpN/kA0b4SLUUW7WHFQDD+TeeQzKZfuUgpnfwCndgp13jc+uC
	UEm9t3uK1kpgmUTRyxyMM08nDTXpbsZKqYk84wknb7WBLTOWl+uiz/w+5xUrXLufsC+Vbd
	uQHVkuISw2VX9LVDsjtQ9BYzogA6mobBi3BTBRDlOK5OW63zEQAmdWIQ4aknhMI4p/mBcL
	yWkyiyZGPRPmnxw1yEf/i7TOlgFY2r6VepNJIF8+4mKLHeX59/i2lDcme3Fmt342QL+Dug
	GnIQz6NF8cOKpIOQdaQZeRhk2NIf9nH7b00UBMjZ2FDZjKaZhAMRMubiPuSUxg==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de
Subject: [PATCH net-next 0/33] pull-request: can-next 2026-12-10
Date: Thu, 10 Dec 2026 10:27:32 +0100
Message-ID: <20261210093211.3771009-1-mkl@pengutronix.de>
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

  git://git.kernel.org/pub/scm/linux/kernel/git/mkl/linux-can-next.git tags/linux-can-next-for-7.5-20261210

for you to fetch changes up to 06462e38bdea32192e8d1404421b5db1e62ef07a:

  Merge patch series "can: memcg accounting, CAN_ISOTP fixes and cleanups" (2026-12-10 08:35:11 +0100)

----------------------------------------------------------------
linux-can-next-for-7.5-20261210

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

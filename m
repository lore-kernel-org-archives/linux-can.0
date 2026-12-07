Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796670257;
	b=wrtYGqbeDNp6dPnHyWvryE9YcDrRRk6ls/3PBpnCcR2FgGQFO9l/oX6ecvfusi5gdVZt
	 /bthTAoBV3nWYB2NC86ZlfHJrZAJJkmgn11YgteR1ZlRtWJKLhhgsNKyCNul+wYF3f6rf
	 nE/04NiEQweSLG86M/hIPj21+8t2otn7YqSfu2rBEOD8SfZKEQPbesqY4xs8Bc0LMHBSN
	 v4XpiHS3eqI1Ru2x2aXE/jVb+Lu411IhdZcR8qqg2w9vg9acPjQsvNGZIBn6VTVRi45dQ
	 auZA+llkyn19bNWHL/D357KN8HWBhchC4VaYKQwCgQVqP6ukNT+9CRJJSr6brqY29pQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670257;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vR6LfZqA67Vl/UKhwRi9uDp5pTjf/dlRLvNxWBE06kg=;
	b=igKiY7o5H3dICBhTl92XrQQ3xZayDQC9HqqHwPvOQ7yfknhvE1V/iOrIlYnTPJZWVUtr
	 EA5uhdZpeOaqbaPesjeeJroGdw3Kr1ieOIhGc66yLGnW7osrdM2rZY46rbfWerAedsMkm
	 eCZxXiNGBcKmiG53/5Us45ZfqJICnDVkjrq/9WvyAlTY6XA78GTT20qBcZSttb9uNbarX
	 P3lzWalGtFcmjpYxszCIU7LR/l1MfJdKnJ1vq4ZebnXmPxa+48VvwXfGpa+MZF6H3hmBe
	 gpywBliB1LAJ/hKnu6OLNGo8PpPd4kAKW8/iCWg/+W8EdN+ZmomyuueoXy/bJbEJCOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=X3T0qPpT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECCB2606A31D;
	Mon,  7 Dec 2026 19:04:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECCB2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=X3T0qPpT
Received: from pengutronix.de (p20030102af17cb00e451786be06892e0.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:e451:786b:e068:92e0])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 12571201AEF;
	Mon, 07 Dec 2026 20:04:11 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796670251;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=vR6LfZqA67Vl/UKhwRi9uDp5pTjf/dlRLvNxWBE06kg=;
	b=X3T0qPpTHGWJsZUuWFcCQujORWwYLCGl3z279JyxJUk8c3OfVVSIit6x+hLHojCNjahgVm
	tL8P+zWPjlLqPSpXNfZPQRTfjw+O4KloUizNRCcRccv05Waqy5fQD8qfO4f/QFLmzRHf00
	rxIQ5uPy433EEztFr6GVapiMooU95kgtsubaCXBIQ1TmD+3SWQv02Prp6LuzOm86nVwz/x
	Uk1lXyX4Pg5eWuUkJ5aa48dSOI5co2CtWTvoolHksgdKiCRVR83cfr1Xd6hOwYUaC+4ufc
	OTXssN9pwMPIDPM0vF4coMakH3M3ZhSJBk62R3krfdSUHEUowGp+p4eqWwAdUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796670251;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=vR6LfZqA67Vl/UKhwRi9uDp5pTjf/dlRLvNxWBE06kg=;
	b=K5V1uaWPOJr8rIDx+dCKUheNTvE7IIGdTW/Nn6OeMiKDGe/SmflE4rNzYDDwJqi8UbLNlM
	OHdTefjKJtpRLh6Z6YrE6QYHeVR7SPo8eMeS+DGn3y8YnenOYyTOMDSMUAU1tyGWhLPqCK
	TOn2NFsTTwzTcAhXHSOSPmYSUGOrkJDOQgKuR4TBKIs+EjOktAI1xl5CawO0b23Fepg+5E
	pTFQGNjVm3RoE4vpS0E7OAHYeF/2ANPpf6fAzcSIGgVK6d7V3sZQ2UAIHu5lSqBZDCiXiN
	95rz/Np/dccQU36JOm6Yzz+716AUxmEsB+QB296aEJmF88VxgoHeDyKflv39Zg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796670251; a=rsa-sha256;
	cv=none;
	b=Ugo9pSdKNK7cJrNmrxF4s9uVrC9YybSPA0gqLOnkkKEpZl8k71F3+HlXlB5YQbA7BvZQLa
	ns4d4bpSM7+JDEUQMhZtObK8XKdDo0YZSf0AStz7H5017WqBb7o1QyFXBfbeL3QQOWRBQi
	7iFNZp9FMZNWuWRAxnqLsvC35kiTPGUh1zFV5WI5Qtth2lJTdZmQqeMcE/s2YL0GwmAta+
	IccF6PO8tbvem/cBpqAzwS2miAjEsLQEXEifGldSKkkEFYaI1bPIB5lJl0taiI3/7zmFvW
	df9cH02GTu/fDmZQVxUY1darbElkX9VBbWgh9Wav1FqkM3/wHalE8E5KbSANsg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	kernel@pengutronix.de,
	linux-kselftest@vger.kernel.org,
	fmaurer@redhat.com
Subject: [PATCH net-next 0/9] pull-request: can-next 2026-12-07
Date: Mon,  7 Dec 2026 20:02:59 +0100
Message-ID: <20261207190408.3269333-1-mkl@pengutronix.de>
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

this is a pull request of 9 patches for net-next/main.

This pull request consists of 9 patches by Oleksij Rempel that add
self tests for the CAN J1939 protocol.

regards,
Marc

The following changes since commit a16891a6c2f7d76bc491eacfe35e9e6408d7e4b5:

  cxgb4: reject zero-length write to the MPS trace debugfs files (2026-12-06 22:45:29 -0500)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/mkl/linux-can-next.git tags/linux-can-next-for-7.5-20261207

for you to fetch changes up to 84c93910b202c76772e40bb963bceeb347376147:

  Merge patch series "selftests: can: add J1939 socket and transport tests" (2026-12-07 19:50:40 +0100)

----------------------------------------------------------------
linux-can-next-for-7.5-20261207

----------------------------------------------------------------
Marc Kleine-Budde (1):
      Merge patch series "selftests: can: add J1939 socket and transport tests"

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

 MAINTAINERS                                        |   1 +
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
 19 files changed, 3443 insertions(+), 3 deletions(-)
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

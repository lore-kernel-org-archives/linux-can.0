Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797972894;
	b=EhmiMMT4wCGU/MitxvEtHAI+/zNY2rTvpenp58n2M5G9orLql790VuehWeGr3OtjGKGb
	 gVUNnTfgVjHDKPWDNLRfCrISuhF0xRSbBDEMjSsHhHDNLAhVJF2Qo/cGvziha9luB2Djk
	 1Z+LmsOudkDrZ99IsjCT0JVlJk2963g4+BvcSaOs+CEU4IFNbJMOJVPSt2425Ey6Irpqw
	 UbtLrDqCTr7zkKOPWGuWgPM99WWRvp7XQGnreXlF2ZULliB2lon+oN5aTBk78gos6nbRU
	 NLJLP0Teed77uspIx20t4XCMi3m09GhWuWWl5S0O6npWSavOlr3GF7Z8TIuN0O7SsPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972894;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=t2vSs1lvZEtLfLIqlYuQ/lhz2Dy3gEbsA3uBBQj6IFc=;
	b=xBQlnHF/4ZMoBUmFj+uBPAxb6JpN/WVpcuMPj+4YwGkoPj3NQrCyfW3K9QhMBiD/AkAP
	 4l0c8s1LL+5FVFGy0nkf7WpgfYNjt/q8Elynws9hCen1c5MXif0+ScJUiKkyiZx3TIO1K
	 jsL8Cm+eI6NDEbcFrpLtpE1KzpBM5hNZKAJR7/GGlS2f8ZQjInJ2PWKO/gIw0Cl/a5TIk
	 RYjMXp/Gxmh1QRhPOY5bh3QmUKOaLiPeWJKVOHT8pmcOZiNUoSPWdTzWx9NhZKtauJMV2
	 OD1uGCh59BJa/RvMLkBs5E+BU+uFU07OXIY79h4P2bn8nQOYqJnGTzWxRjOAGDZW+lQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=O3JENbaJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C4AC606A334;
	Tue, 22 Dec 2026 20:54:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C4AC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=O3JENbaJ
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::ac])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id B5FB92003A3;
	Tue, 22 Dec 2026 21:54:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797972886;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=t2vSs1lvZEtLfLIqlYuQ/lhz2Dy3gEbsA3uBBQj6IFc=;
	b=O3JENbaJMtrBDNdk90oejCajCsa3Tb807dMu573B4YSx9Igsi5soZyPI4t7OSD+jmffo/M
	z4xxmRq4BZs5VqSQx8N4K6DKcTa5j6fbpQwbN2wdrNhwivjFyCDglqkOu/iiuwsiMhnKpZ
	mvGsW5HzMLILYDESGCLNkwsB3MTvgXJlbJlLNxKqYtj+6m5Uc7y4glSnLCB78JgrbdZr+t
	KVjMCf2Jwr67kaj2fbWfA5XeSgt7M9szildWIZhTG2RP3gzNwEk6tOOPZIilvnYfsZin3A
	MKyQQ5tWXUOwM1Cr/EZRjEtaJYIS4IZZhI3NF44EJM1T80Tja0NTdPEptoveeg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797972886; a=rsa-sha256;
	cv=none;
	b=dZZBUjwO18z3UYIkMbG9FUZ3o/j9JTXWAy3SXoYNUtFRV5YsH7KUJ65RftetWPyuEyAkVJ
	K1hmiBY4Api2Gy7IhjQaFf6muB/2lEu6R2exEjrZCg4DTEO8h14Tf2RelvTWUxHlHa4qDA
	puCoYnMutLyw7YLImykpcT9GsqsPs+AplK+BfCV06v47cThQh38sRk65DQfi3mrZvFVq2c
	GWsJUv5Rt9YAyT621RSzllXLREFkNVKVaW1WhkMs+CXWV7I9rEu/btIISprnAdyziPlRue
	rNv7Mx07dv4tNThjaHwkby6x9NwnTfL/IAImydO8WwBvFYM2k3mlAULMTRlkkA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797972886;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=t2vSs1lvZEtLfLIqlYuQ/lhz2Dy3gEbsA3uBBQj6IFc=;
	b=COt2gzbs01CGQrxSpXgvgtL5pRZEldBmMgTe7VAICuk/h8PstHed9L7HaWXExYhjdfArx6
	eyYtwN+r1ysmA4IBPF8j6tT1iOx0sgZugxaLSoN9JBWawhcX2Y9U2CsCC5KPsogdmqv5/q
	UIROeDNvVicDLuX3DAx8qIpbSKyfoDW0s2GEEvNt4J4C+rfA5I8PlXO4I5hEWLWbs5M2Ay
	V77p3jmEGdxJmSo+QF8oiCbF0/SRIgow4+YMNKR8OMv5rlYOl37kQLJV7hu2M7JrIVJW3e
	w+LU3RtrTOVS89v7bNWrGmbX5qPFka0ZsE+EqSZl7cNVmMkGXdzJUoPtLUCbeQ==
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1058)
	id A98B938097E; Tue, 22 Dec 2026 21:54:46 +0100 (CET)
From: Oleksij Rempel <o.rempel@pengutronix.de>
Subject: [PATCH can-next v2 00/14] can: j1939: serialize transport sessions
 and fix receive checks
Date: Tue, 22 Dec 2026 21:54:43 +0100
Message-Id: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de>
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAJPjKmsC/4WOQQ6DIBREr2L+ur8FRKJd9R6NC9Sv0kQwYA2N8
 e5F032XkzfzMhsE8oYC3LMNPK0mGGdTEJcM2lHbgdB0KYNgQnHBc3Se8MWrvEIfsTeRAh4MucB
 EWVOVrOykrkhBcsyezk5SPKHVFi3FBepEGh0IG69tOx7+Tq80JbqcjdukjT32owmL85/z3spPy
 +9J8efJypGh7nupZKGUYPIxkx3ei3fWxGtHUO/7/gUcHTA3/wAAAA==
X-Change-ID: 20261213-ore-j1939-rx-fixes-2026-12-13-0b9808d4a9e6
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 Robin van der Gracht <robin@protonic.nl>, Shuah Khan <shuah@kernel.org>
Cc: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>, 
 linux-can@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 kernel@pengutronix.de, Oleksij Rempel <o.rempel@pengutronix.de>
X-Mailer: b4 0.14.2

This series puts the state of a J1939 TP or ETP session under a lock of
its own. It also fixes checks in the session paths and adds selftests.

Changes in v2:
- Target can-next instead of can. The fixes now build on the lock in
  patch 1.
- v1 patches 1 to 4 are now patches 6, 7, 8 and 10.
- Link to v1: https://lore.kernel.org/r/20261215-ore-j1939-rx-fixes-2026-12-13-v1-0-aff464566204@pengutronix.de

---
Oleksij Rempel (14):
      can: j1939: transport: serialize a session's state with a lock
      can: j1939: annotate the locks for context analysis
      can: j1939: transport: handle a peer abort with reason 0 as unknown
      can: j1939: socket: keep the result of a completed session
      can: j1939: transport: abort a TP receive session with a wrong packet count
      can: j1939: transport: do not complete a receive session before the data
      can: j1939: transport: ignore frames for an aborted session
      can: j1939: transport: abort a receive session on a bad DPO offset
      can: j1939: transport: set up the receive block when the CTS is sent
      can: j1939: transport: honour the packet count of an ETP DPO
      selftests: can: test bad and late frames in J1939 receive sessions
      selftests: can: test short DPO blocks in J1939 ETP receive
      selftests: can: test packet counts and DPO offsets in J1939 receive
      selftests: can: test the J1939 transmit session queue

 net/can/j1939/Makefile                             |   2 +
 net/can/j1939/j1939-priv.h                         |  30 +-
 net/can/j1939/main.c                               |   7 +-
 net/can/j1939/socket.c                             |  18 +-
 net/can/j1939/transport.c                          | 427 +++++++++----
 tools/testing/selftests/net/can/test_j1939_multi.c | 673 ++++++++++++++++++++-
 6 files changed, 991 insertions(+), 166 deletions(-)
---
base-commit: 73726e7bf8e67ff0c71e4034a23d16afb6412304
change-id: 20261213-ore-j1939-rx-fixes-2026-12-13-0b9808d4a9e6

Best regards,
-- 
Oleksij Rempel <o.rempel@pengutronix.de>


Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797592406;
	b=S5XtsdvHEU/67K7acm2MWpONjxQO3THVeY8Oyaw6scK9XKBRW8kN0vbNYpyuutmvyyQx
	 NuBjz8f6nLMtt4tXb3bWw2/tmNBCDOe1T6y+F+cCGEBbrm35WEtT2XQyJECX+xRndu0HX
	 lAyhY7b/ZXgj5SbvZs4kA17DaX34tpFyd63UOl5eBnWG7Ef4+vSHl1wEHtnfEExug88Mw
	 uaOIte/uGeTgcj264Oz3BqJKuy2laH2QmSrUqi5Z2JGT+knF8EJiiLR4KQiErlNmqowx/
	 IYZWUUfyVAhPQW9jeCpxfYKbHnTGHCzbnUI31DZVaFMpkMoi9iM6+ckE8ZYKP6b0uYg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592406;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=2Ie6e1c6GsXn7YmcLLgpIq1xVyoGZjZhxOsOQSoBit0=;
	b=u5ToUzbGPew5blh6PMi6R8ABWaHycb8O7jn9CEI+rgxMx5K88Ohek3S+wpYVID6X7qEn
	 pz+QtZivaY7nAp1hsg/u0CsXS04JvALdx0vE7UVOZj2KfatwU/ngxhmeMva4YyyFCweD6
	 HaEe7OO4n3UraHipod68ZpBIEIbFhnepLpiBGeSijtwRll+nB9qsKCY1lwaQfrzUwOiIi
	 GZa9fEAR+7HTQ4xV77XsSUq0K1RyjZYsCrSB3BMGPLkWxy02OA6XxFDVob7IKpzoYu6XN
	 EnsKVXwZxGTpqV4fTC+kPnp+BwVQHzVQ1nd9wxY9nCUlvVfhr4bdxJfzchg4KTV1oDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="GD/J6qA9";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C3A606A32E;
	Fri, 18 Dec 2026 11:13:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00C3A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=GD/J6qA9
Received: from pengutronix.de (p20030102af17cb00ce3a85e7338f6e9b.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:ce3a:85e7:338f:6e9b])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 6EF69201F1A;
	Fri, 18 Dec 2026 12:13:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797592402;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=2Ie6e1c6GsXn7YmcLLgpIq1xVyoGZjZhxOsOQSoBit0=;
	b=GD/J6qA9spZEKTfu4v5sY0vXDW7mcJPhtELmRWVHIFEPjT41LUMfQMAUuefQ0w8axK4VpC
	2raSBjc5xVVi/zQkPSLBYKqQgtsjC6Z+arBMikZzPizXaDDF8SavTdY7nkv5EWm36H9eWU
	y8xc1cidiJpLKXrUQL9KaUKeQTG9imG9wLaKbEumVaI2RNcfB9i54ZqjZQwXCjs4+mlL+X
	Mg/+SY4UIGl1/dWVFiTIOwkl8zSzzbP4RgucqQMm89r/GDykV8xWG3Fu91zheMSJ6ZXuXM
	2azxfJF4IMtAYULrhHK3PH9/NtwmmoyJsFJBLuzWVPewp+s3Nr8WcSVtiGb8mg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797592402; a=rsa-sha256;
	cv=none;
	b=RmgSkkM9DTFT1HHkkFzt9Y/P6Das1a/B5cOU5NYfs62CuQc4Kiag5YisyR2DYkZAeAqlcu
	hl128QZ87FQjCLTQGlrxr2h/Oc2sgtWe9XceCD6UNFSc5xbUb/JY2jQ8KTiG4Ccyr9PNYA
	jjfyzSW/AFxV/+84Y+wJ0HKnXBLHpSC5zN8akJ2TafTPTb5eYt7gH9v48o4o3Gkp7BxxyX
	zpFTyPNQcSrOi24j8xVN3wwHMi6RLcAZ35OF36W1Pdo0I8y/pngKrxFUdGVkK5G3kXERlO
	o9UV55phI/3fh6zuynQ40r1HnXY1Wy36FfD+lp+DHlO8+b/7SEnGGHm6F+KnRA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797592402;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=2Ie6e1c6GsXn7YmcLLgpIq1xVyoGZjZhxOsOQSoBit0=;
	b=JDSV//cjqMAzf9wAgf9Ct/fJfIhpmMpoXFR5izGGpHiyh7V22Bu9t34S8k1iIDwVjL9tRW
	w8G2eGYbscVia9V1tFTaRczW02Z0ft0SBATwqBtGJuu0jPnMp9bG1BnAJVQP/WnKez2zFQ
	A63WboXliu9p6lje9nWi+tBf2NYv71NzEKtO1z2kZsMsxrxGhJsHMC2Qrddy04esyIOClw
	snv1RsHQIwkzvCL9XzEpir3MtNZU/e8RCHmxImTqGmD2xO36vGDnEsD6PoZgEYqxsr7tAN
	Qg4weDCKQ/EiBxmi8sxqpbmTf7sq9grWRxUjRS/UIl+Pu7EUeJcJWeX73Iqe3Q==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de
Subject: [PATCH net-next 0/8] pull-request: can-next 2026-12-18
Date: Fri, 18 Dec 2026 11:45:54 +0100
Message-ID: <20261218111320.787409-1-mkl@pengutronix.de>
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

This is the pull request for "can" of 8 patches for net-next/main.

The first 3 patches are by YuanZhe Liu, Bin Yu, Cheng Wen, Sureshkumar
S and me. They target the bit-timing calculation and prevent overflows
in 32 bit math, which can be triggered by constants read from USB
devices or values provided by user-space.

Breno Leitao contributed 2 patches that convert the CAN_ISOTP and
CAN_J1939 protocols to getsockopt_iter.

Xu Rao's patch updates the CAN boardcast manager's (CAN_BCM)
documentatin with regards to cyclic transmission failures.

Oliver Hartkopp's patch adds TX_TIMER_FORWARD for phase stable cyclic
transmission to the CAN boardcast manager (CAN_BCM).

The last patch is by Zhu Jun and fixes statistics updates on
concurrent receive in the CAN gateway protocol (CAN_GW).

regards,
Marc

The following changes since commit d3b2e59b37b1d0ac7523f8af27388cd013f86b6a:

  tools: ynl-gen: avoid shadow local variable declarations (2026-12-17 17:59:34 -0800)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/mkl/linux-can-next.git tags/linux-can-next-for-7.5-20261218

for you to fetch changes up to 9121765de0e78b2873e36714daea17162fed91c4:

  can: gw: avoid losing statistics updates on concurrent receive (2026-12-18 10:31:22 +0100)

----------------------------------------------------------------
linux-can-next-for-7.5-20261218

----------------------------------------------------------------
Breno Leitao (2):
      can: j1939: convert to getsockopt_iter
      can: isotp: convert to getsockopt_iter

Marc Kleine-Budde (3):
      can: bittiming: can_fixup_bittiming(): reject too high values for prop-seg/phase-seg1
      Merge patch series "can: bittiming: fix integer overflows in the userspace bit rate conversion and reject invalid timing constants"
      Merge patch series "net: convert remaining CAN protocols to getsockopt_iter"

Oliver Hartkopp (1):
      can: bcm: add TX_TIMER_FORWARD for phase stable cyclic transmissions

Sureshkumar S (1):
      can: bittiming: can_calc_bittiming(): fix potential divide-by-zero

Xu Rao (1):
      can: bcm: Document cyclic transmission failures

YuanZhe Liu (1):
      can: bittiming: register_candev(): reject unusable bit-timing constants

Zhu Jun (1):
      can: gw: avoid losing statistics updates on concurrent receive

 Documentation/networking/can.rst     | 23 +++++++++
 drivers/net/can/dev/bittiming.c      |  8 +++-
 drivers/net/can/dev/calc_bittiming.c |  8 +++-
 drivers/net/can/dev/dev.c            | 93 ++++++++++++++++++++++++++++++++++--
 include/uapi/linux/can/bcm.h         |  1 +
 net/can/bcm.c                        | 50 ++++++++++++-------
 net/can/gw.c                         | 43 +++++++++--------
 net/can/isotp.c                      | 12 ++---
 net/can/j1939/socket.c               | 21 ++++----
 9 files changed, 203 insertions(+), 56 deletions(-)

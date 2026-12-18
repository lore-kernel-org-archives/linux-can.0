Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797604326;
	b=JKYULizNBwQjDX8Lx+kYdOK8vvkiHocNp3myIeTmpi+R8lfe8ozYpNzUkBnZ2TIUxPg6
	 odhR/5d++gKEkufrPuZKdf8WwCiwZwYD0fucqoDFjv/2YpMdkyCDSsKQ1Ppgg269S/sUX
	 vSqMt4Crz3q/yA8PYJtBT7cvS1OG2CvYWyq/m6cdwUDGNYRM2x//XzoYpHz7V4MmlxEJ4
	 Hml726m76yyZPSscmYwSfT9rhUfHcvV05HgmBSrjWwkQCwNmiqk/D1JE9dfs5jeIrpCff
	 NlDQZwOCQiQePNduvLMgJiV6EIAaKQpLacF565TB6pCfN0/st8p1jvbgqTs8XbkwCGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797604326;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=0uLbIGegnD6m98+i9PhkrwAmAxKF7wOBCUqBafwu6Pg=;
	b=1rYWhPcGsV/v4zxUHGO+GszA2vLOxZQVETVe5fjLgVdbbKSBzUoCRsk4JtnZE/xX442M
	 vF1Mb0UtouHifXuQ7aec3qRVCDuMdCe9Br6wanklOmROh/ZepSAduvi6aBCliGRx5gNvD
	 mIHrrlh3PG6IwR4OPLICL5NjgLCNv/MAwUqGCzNqtbDD6mxRCwzc3Tj8xUeHmKJBbuCU/
	 95yMm7kFGZNE5c7NXXPite3CfoRaXQ5ovOYJOwze+PJN50+QA7Nqtiuu9OQLMCRzt62K1
	 ZQdQIY+XKyihwL60JJKtib7ye8WPNGGe2a64iDlKXnrZN36GP9ZZK9dsq76fm013o+Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=GY8Od87Q;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF1CA606A32F;
	Fri, 18 Dec 2026 14:32:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF1CA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=GY8Od87Q
Received: from pengutronix.de (p20030102af17cb00ce3a85e7338f6e9b.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:ce3a:85e7:338f:6e9b])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 8F1AB201223;
	Fri, 18 Dec 2026 15:31:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797604312;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=0uLbIGegnD6m98+i9PhkrwAmAxKF7wOBCUqBafwu6Pg=;
	b=GY8Od87Qgh5kXTcjN17ht4oqReWBXUjBV2FFXmAvxC0Sv2JIc41mO/YIcJx71en2fOBfX8
	O6Swk1dstabxHmlaUeSayKY3G+/2YM2hZ/+qMapar3sx5uz28IWMXXf3tv49RCjFGG9JWz
	KA9PkGxtiFuBKHmbneJvh8Z0d8hz+7wqEHP1S36K5XgUq6fcvXUcFLXHQ1ReDGPPe241JW
	V0iTyp4wTpe0bCxwHCAFGnrna3xLiqHbUv1m9KRwsl2Cl9TZ4fhWMtIqaqMVbhZAWWzjgq
	q5Aq6PdMkQOSZIDR8TgIqLjKWQurUKk1LqaS0W8xJhbL20JZpCciQfSIYOnSig==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797604312; a=rsa-sha256;
	cv=none;
	b=ItDMgR+nbKDXwiiSac8zcq2YOBI4gVFQ5IytoiaBPo6urIaarysqw8ijmxREwOoSzevY69
	hUaR8KwamqH8rQDDcPWCbsWyFwGDI++GlykuojJfeuiwTXbchRkfvYD5qGM5uQuFyCK5EI
	XUB6uheynay+8Cic+Ksc4EX7RrnAHE+DNiusQhPqpwgISbplRS6k0V1YuJFqp/qNOqnXEL
	0MH9ff09U2m22UP8XHks5tAIwYMXHYswBr9OKK+xjKPvRygt8674iDGQSRWZl3O5uiFQPO
	zfdP1HcJ4FQZQ5/fw1NBKiPLTxoBBFqzcvfYdnFxu4cRE4eLmzVmTgKOxkqlhQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797604312;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=0uLbIGegnD6m98+i9PhkrwAmAxKF7wOBCUqBafwu6Pg=;
	b=gEhTOKoc8ERowQt7s4VRnedq4mstNKwcbtgaLfr0gcTslk+6OzlcLfF3S8PwAlHPEetHzk
	zJ54wdTqaKV7hzgN1mW8bTyx0Wp17RTY/nt4ZUr/I4kId5J7I2Dc94LLR4fty2ypKmo3Nl
	+H++EVnHp7tBwnEy5ClGl9eT/b8l1EgzVQqaDA4ErGWFgr13Ppg7vVJkaTiWKb7pbPDEut
	YwjI8xVimMzLPO1E6G6I3zDzLT4pdxf4vdbY2H3j8/1i5NDjkEoxHarYNleZlqQNEPrluk
	PFFJcyo24Wnp5Y8Wr/KlVLi/xRb/9KWkdKfn/z0c10SBBihGQcfPojuEUWG3ug==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de
Subject: [PATCH net-next 0/8] pull-request: can-next 2026-12-18-2
Date: Fri, 18 Dec 2026 15:19:05 +0100
Message-ID: <20261218143146.824403-1-mkl@pengutronix.de>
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

this supersedes the PR "linux-can-next-for-7.5-20261218".

This is the pull request for "can/" of 8 patches for net-next/main.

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

  git://git.kernel.org/pub/scm/linux/kernel/git/mkl/linux-can-next.git tags/linux-can-next-for-7.5-20261218-2

for you to fetch changes up to 736a6f541ee0c5001dc0c72fb1e3c892ae026c47:

  can: gw: avoid losing statistics updates on concurrent receive (2026-12-18 13:06:27 +0100)

----------------------------------------------------------------
linux-can-next-for-7.5-20261218-2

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

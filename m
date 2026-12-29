Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798533599;
	b=wApU6GqSwZAttzkbNlp4Hyt5cYonKGAr8O+YyFS9lHg8HwQIa8bqpKFbZTKAcQCcUkcJ
	 GVJLBgoSiawW/Q8jnL46D8iw5lq8RpLxXQhDS/SZkJHsHN5ZdRMzEzWu0mU28UPthnjcu
	 VOXX6MyhOV/Nq606Squ4beCxK22aiFkBS91DSm/d9xxQaMIRb92MJ5m1CWOnfq9Ezh2N6
	 sb9BEjDFCzH1k3HOCc3t+TSncwhM+UXl8un0LCBzgPT5ISOgrjV8qdjaFLu39zt7IZvS9
	 OqnrX5fgFtMSNEu1pj5GcIzDpWLhDQH7o0K5ZFc6QU5UhgAWUGptv5GON/1/Pvs22hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798533599;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:
	 Content-Type:CMS-TYPE:X-CMS-RootMailID:References;
	bh=fv/FixkZuHu11UqwNFrR3vfo4SE0AoA61/60elYx9/A=;
	b=hGkG/8qGjMv2xub+4D7xlR2JGk2p89kMI+n345LZeneRV0mlg+DwjXLf2hINx9EIIRpg
	 Vf2h4nP7+7c+ewTkNyP0Xpu4t88UKHFEOtlumBCiG7mK6Ys2bKbKBe9lQhA6hYbtP8idI
	 89I/eF3GZX0Bmbx+PpWJbkf8ykr9ACvcDBqDQGaSAEWx2oN2hawWMO8DIxZHS+JepcH1A
	 lqfV7zsd14caz+A4sTZEBishl8EXTy1PYjH25/HzEcBivRyisbwXdFrIN4cEhDh3Qaxv2
	 7SEcRSHjtWu1LWrRFoBBGiNzWQfMgNMowirNZvghuVbMImOSEzw/fYvmFO/N/VY6OTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=A3OfHuUM;
	arc=none smtp.remote-ip=203.254.224.25
Received: from mailout2.samsung.com (mailout2.samsung.com [203.254.224.25])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27170606A31F
	for <linux-can@vger.kernel.org>; Tue, 29 Dec 2026 08:39:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27170606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=A3OfHuUM
Received: from epcas1p4.samsung.com (unknown [182.195.41.48])
	by mailout2.samsung.com (KnoxPortal) with ESMTP id 20261229083949epoutp0226fd8712305f8419ae8394879dac55b8~1rMVP1BhM2348423484epoutp02T
	for <linux-can@vger.kernel.org>; Tue, 29 Dec 2026 08:39:49 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.samsung.com 20261229083949epoutp0226fd8712305f8419ae8394879dac55b8~1rMVP1BhM2348423484epoutp02T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1798533589;
	bh=fv/FixkZuHu11UqwNFrR3vfo4SE0AoA61/60elYx9/A=;
	h=From:To:Cc:Subject:Date:References:From;
	b=A3OfHuUM8j0z9w/sAP80qRcGNCnaaG79lGCUBFtdfYFaZKKLWjkW653PEsJRjBurS
	 4kGOg+KL4oGtJ3d1r6xgiEMSeRRKuG/2ua7N9YjuW57D44ZLuTCxs3AV3N1bB7GxtR
	 KiiSF0BLIdgY1Uqsrawq5z7a9EuKvJqnnxpyVHmg=
Received: from epsnrtp01.localdomain (unknown [182.195.42.153]) by
	epcas1p4.samsung.com (KnoxPortal) with ESMTPS id
	20261229083949epcas1p434ac9e984cb73c4948b322c9f6747dad~1rMVCeDKb2319423194epcas1p4a;
	Tue, 29 Dec 2026 08:39:49 +0000 (GMT)
Received: from epcas1p4.samsung.com (unknown [182.195.41.48]) by
	epsnrtp01.localdomain (Postfix) with ESMTP id 4jz68P2qMDz6B9m9; Tue, 29 Dec
	2026 08:39:49 +0000 (GMT)
Received: from epsmtip2.samsung.com (unknown [182.195.34.31]) by
	epcas1p4.samsung.com (KnoxPortal) with ESMTPA id
	20261229083949epcas1p4fe5cff98e54b8881abb68b79756fe1c7~1rMU1T0PN2319423194epcas1p4Z;
	Tue, 29 Dec 2026 08:39:49 +0000 (GMT)
Received: from 400TEA.. (unknown [10.113.178.236]) by epsmtip2.samsung.com
	(KnoxPortal) with ESMTPA id
	20261229083949epsmtip28a23aec68919c6f9296b5245ee4104e3~1rMUyNc0e2856528565epsmtip2O;
	Tue, 29 Dec 2026 08:39:49 +0000 (GMT)
From: Heo Joonyoung <jy7805.heo@samsung.com>
To: msp@baylibre.com, mkl@pengutronix.de, mailhol@kernel.org
Cc: linux-can@vger.kernel.org, Heo Joonyoung <jy7805.heo@samsung.com>
Subject: [RFC PATCH can-next] can: m_can: m_can_platform: use
 writel_relaxed() for Message RAM writes
Date: Tue, 29 Dec 2026 17:39:45 +0900
Message-Id: <20261229083945.1768958-1-jy7805.heo@samsung.com>
X-Mailer: git-send-email 2.34.1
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
X-CMS-MailID: 20261229083949epcas1p4fe5cff98e54b8881abb68b79756fe1c7
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
CMS-TYPE: 101P
X-CMS-RootMailID: 20261229083949epcas1p4fe5cff98e54b8881abb68b79756fe1c7
References: <CGME20261229083949epcas1p4fe5cff98e54b8881abb68b79756fe1c7@epcas1p4.samsung.com>

iomap_write_fifo() writes a TX buffer element one 32-bit word at a time
with iowrite32(). On arm64 every iowrite32() is a writel(), i.e. a
"dmb oshst" barrier followed by the store, so a 64 byte CAN FD frame
(2 header words + 16 data words) issues 18 barriers before the frame is
even requested for transmission.

These per-word barriers are not needed. The controller only reads a TX
buffer element after the corresponding bit is set in TXBAR, and
m_can_tx_handler() sets TXBAR with m_can_write(), i.e. writel(), after
m_can_fifo_write() has returned. Accesses to the same peripheral from
one CPU thread stay ordered even with the relaxed accessors (see
Documentation/memory-barriers.txt), so the TXBAR write cannot overtake
the Message RAM writes. The only other user, m_can_init_ram(), runs from
m_can_chip_config() while CCCR.INIT is still set, and the register write
that clears CCCR.INIT comes later, so the same ordering applies.

Use writel_relaxed() in the write loop. The words are still written in
program order and with the same little-endian conversion as before;
only the per-word barrier is dropped. __iowrite32_copy() was considered
but not used: it is documented as not guaranteeing access order, it
uses __raw_writel() without endianness conversion, and on arm64 it is
tuned for write-combining mappings (DGH hint) rather than the
Device-nGnRE mapping used for the Message RAM.

The same change in NVIDIA's out-of-tree mttcan driver, which drives a
Bosch M_TTCAN controller with the same word-by-word writel() pattern,
reduced the time of an application ioctl that queues 12 CAN FD frames
(8 of 64 bytes, 4 short ones) on a Jetson AGX Thor from 552 us to
229 us (p50). In a separate test module, writing one 64 byte element to
the Message RAM took 38.2 us with writel() and 13.5 us with
writel_relaxed() plus a final readl() to wait for completion (p50).

This patch was created with LLM assistance.

Signed-off-by: Heo Joonyoung <jy7805.heo@samsung.com>
---

Notes:
    RFC: the numbers above come from NVIDIA's out-of-tree mttcan driver on
    Jetson AGX Thor (Bosch M_TTCAN, same word-by-word writel() pattern).
    I have no hardware that uses m_can_platform, so this change itself is
    only build-tested. Test results on an m_can_platform user (for example
    TI AM62x/AM64x or STM32MP1) would be very welcome.
    
    Build-tested with W=1: arm64 defconfig and arm multi_v7_defconfig
    (CAN_M_CAN_PLATFORM=y/m/n), x86_64 defconfig (=y/m).

 drivers/net/can/m_can/m_can_platform.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/can/m_can/m_can_platform.c b/drivers/net/can/m_can/m_can_platform.c
index 51dd41dbf..c393f760e 100644
--- a/drivers/net/can/m_can/m_can_platform.c
+++ b/drivers/net/can/m_can/m_can_platform.c
@@ -59,8 +59,9 @@ static int iomap_write_fifo(struct m_can_classdev *cdev, int offset,
 	struct m_can_plat_priv *priv = cdev_to_priv(cdev);
 	void __iomem *dst = priv->mram_base + offset;
 
+	/* Ordered before the caller's later register write (e.g. TXBAR) */
 	while (val_count--) {
-		iowrite32(*(unsigned int *)val, dst);
+		writel_relaxed(*(unsigned int *)val, dst);
 		val += 4;
 		dst += 4;
 	}

base-commit: 73726e7bf8e67ff0c71e4034a23d16afb6412304
-- 
2.34.1


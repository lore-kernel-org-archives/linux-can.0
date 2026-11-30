Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796025830;
	b=1Lcdae2OKWOfFG9qN/KTXa+xglhJfWg0XjebUHGkNqjfyUx8DDVq9di9nGhHFCsO8HpN
	 ou7nU7aonRx5XQPAbrpCpbAck+EYi1fCABw8MLyE4ig7dyhxlcHbbtLBQ4+L4Av2isr57
	 puXOWETr+uS9xzQDHDiyKCRtUq/tsnVf4bFQTphPiKHikQfOjU+Rr4hwP6caiF/8RWtpp
	 FO0CWS89IkgJbVdi3k3+lwSGwF9Zp0nOHCbeJFD2vgRUNIzF1qgNDyz4tRRDTXw0OvZKC
	 q9eL7nnZVlZFNujxec6mq301rqPJNE7H0p+t6PlNXHz8zXdrcmGdNVbWAOG2p1iVcLA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025830;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=nu+FeAsI2J8IAnnN66gAI9DWpnksamZxOwdyQIHrNxc=;
	b=Q+7ZujvdnoRgQL8U7UQdeiXCbI2l6pqIKZrYrI4ryMPNG6eG3ptJejAhEYmGnEGidV/e
	 lz2vkb3B+Z6kAW0P049jvpM1BC+8GNVgTDrpy6GatBDvhZlVf2MmXxIwaaREIdiBa+zYC
	 nCQDWOx/owIyhc26u0u+4gl0nTEww6ZcDczUIVETSPge7P7iq4TZM/2SBCznlOMA0YlTt
	 NLeX3wJGj55lOOd0QTSL8jrdWmCkd+N0/836UeshjH6O4WBHJ73NQwCNauL3Qvm8ml1h9
	 FVDl5nVn5aSTWMuJA4FL6qqUQcRz9FnHokmwix04eVkpPjhEpNJubGLNBjc980a4M5g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=J2du3LkR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99FCF606A339
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 08:03:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99FCF606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=J2du3LkR
Received: from hardanger.blackshift.org (p20030102af17cb000b6919cc16900304.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:b69:19cc:1690:304])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id DBF24205ABC;
	Mon, 30 Nov 2026 09:03:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796025826;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nu+FeAsI2J8IAnnN66gAI9DWpnksamZxOwdyQIHrNxc=;
	b=J2du3LkR4grQdyPQ/0IGXjSB9G1Y914HbV5FFDZ/zvoNa4qdOxWad8JA1swU7SEzjF/huJ
	c+AONWQ5ou+yF4RcsABSijIyoFLJqssr5gyc/2hPWw7i97Y+SLa6KpPL/tCkDPysVr9y/L
	hBL+jT5sVPHqoNnJfq3kRFcjGq/hjg6zQXAwk2fVRq7UPoZJgYFP9eqJ3/51nP0frnhBm5
	2RbQhSa1Eh0KCXqvNAKZxhhE2bofZExqbA/4B6f0Zl3OYYMH0OxoIJTcREbJmEKnEx7m1g
	WWWt5nbfsXP/CbQ7UdfPNULODwvP/9lx5T/kJ/Iv+ZILdkntKRBsCXc4XV9lXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796025826;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=nu+FeAsI2J8IAnnN66gAI9DWpnksamZxOwdyQIHrNxc=;
	b=X48UHC9JtMn2qki49/sF0CeGNfEFBtPm969Ffhms13KVdAK/bH6U6tYwfGOWruLVUpE7L4
	ijAQGRAVdv2/TqmmYgJRzaxx6f9E/V3d0166mqES12S+omltttW0yDGLs4ESXLym9qxcLG
	Ze5xlViuwN+Nj07YIvki4p8mhZ+vvphwyDnBVyF6Nz0rTbW/zrOeW3M2qwQXElFzslgd5u
	5nR8PpPO/SdsQaRVb1gKATrufY34kQRsQv1dzEGD9ywT4lLpDRs+09/At1y2kC+7z3AnDH
	egRnpeA3IUZ5e91/Nc7EMBY3XVq43B8y7kOA9Ycqm2h1a+uutnNKuhghf2bMbA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796025826; a=rsa-sha256;
	cv=none;
	b=K/vo/RFCFXfHwDsWCTMO0MDX+Wb76aSyrLhFNgvqabWYCPIveP6SjvWN8Ul/NJug06yTQW
	weASd+0bL91/fpU7phbfPNQLGGWyfdJu2+cUA2f3alMwTe+caq2wEPcgJ4DBFaJyazF5qI
	Vb6BPvciQTF9Cg13hjPzYD4KIrATRcsP4gYBuvXN8Lc0kt+NHQ6TvCA1f7HNXZCR0ZaGJP
	htKzFClOjcsLFK09HrsJjmkTQ3dZXk8VTid5TCY7F0/0P+LmANj90VMl7SlrXFGe6CH9oc
	0LyKwURaFvdQJu3mIeLaYUXUTVkx/ilzJSF3fBQbeBMEy9tT9y4Uy1sicmhFBA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 30 Nov 2026 09:03:35 +0100
Subject: [PATCH can-next v12 6/9] can: gs_usb: add support for context
 analysis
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
Message-Id: <20261130-gs_usb-fixes-v12-6-9ba1f84c179a@pengutronix.de>
References: <20261130-gs_usb-fixes-v12-0-9ba1f84c179a@pengutronix.de>
In-Reply-To: <20261130-gs_usb-fixes-v12-0-9ba1f84c179a@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, Peter Fink <pfink@christ-es.de>, 
 Eric Evenchick <eric@evenchick.com>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1468; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=X1OpTbE+T5V2iu4Kqgjp4YFmmNjBHALvhXmIulOP3S4=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjm1b1dzj1VJEm7KnzdIqWD5yYe/7TtXtm+sMItp36Ul
 729v45lW0cpC4MYF4OsmCLL0h8nFAUCHUp7XyZMgpnDygQyhIGLUwAm0nSMkWHdjZ2KUxun7o40
 O5ecy13/Yv1d9zUHZ3v7MRVIR7S85/rJyLD1+WU3zoJlPWqOBtN39lk5t77bczx9x5qU3ffyxev
 D2xkA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

Enable context analysis for the gs_usb driver.

Tag the hardware timestamp counter infrastructure in struct gs_usb as
guarded by the tc_lock.

This has been tested on Debian testing with clang-23 and clang-24.

| Debian clang version 23.1.5 (2)
| Debian clang version 24.0.0 (++20261119065354+16721c9d8e82-1~exp1)

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/Makefile | 2 ++
 drivers/net/can/usb/gs_usb.c | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/can/usb/Makefile b/drivers/net/can/usb/Makefile
index fcafb1ac262e..b2e1539f1d52 100644
--- a/drivers/net/can/usb/Makefile
+++ b/drivers/net/can/usb/Makefile
@@ -3,6 +3,8 @@
 #  Makefile for the Linux Controller Area Network USB drivers.
 #
 
+CONTEXT_ANALYSIS_gs_usb.o := y
+
 obj-$(CONFIG_CAN_8DEV_USB) += usb_8dev.o
 obj-$(CONFIG_CAN_EMS_USB) += ems_usb.o
 obj-$(CONFIG_CAN_ESD_USB) += esd_usb.o
diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index ccdcb264c7f5..408ff40389e5 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -340,7 +340,7 @@ struct gs_usb {
 
 	/* time counter for hardware timestamps */
 	struct gs_usb_timer tc_active;
-	struct gs_usb_timer tc_snapshot;
+	struct gs_usb_timer tc_snapshot __guarded_by(&tc_lock);
 	seqlock_t tc_lock; /* seqlock to guard access tc_snapshot */
 	struct delayed_work timestamp;
 

-- 
2.53.0


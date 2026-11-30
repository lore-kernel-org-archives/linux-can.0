Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796024259;
	b=SMADRCytAM1mkZaKKLAywWeJ7xxX3dhENuAMkYyDpRq4EtXbXMpJoWycgo5PVZen8sUd
	 tN1p+TEHYGqx6rzHJwaSW9n5ED3CeeQTxtnjxfdwH5Mq8vDf/LoWdciEMkmeRyVwc1kb1
	 5ECSCBOHQSEMKrjcKnWj6cZjpwnpburabYY3llkT/wiAHUr2EYoFSqqLev8NCrmmgpc9G
	 CtxMGchdoGeZqgpAgvxbyLe+8gIGAavC3jD2aN6dxt/SmQagj4sNYxTXpB1R2qB4Fi4Tm
	 xHHx6RgJW2nxJJHjIQE2HcNuceAL3JEhPa5uQp2i+Gt0Aco7kkeSFV5HfGbBwaZIBtA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024259;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=BN6nTHPwcWs8jqPpVjsCDZBm5DbqFbekb844TwAygLM=;
	b=EXxsrRI0U32dIu4FBTfzjZkbNKPJoY8umTtXFcG08iLfIkFPfNN45jSYdUZxOn7+7iBI
	 uI01itNEmuGuS+GFyrusAgu1KQGKtD7ZTgoAzqdAq6y10n3A/6jNg7hB4N3OJRXdFFvh+
	 hbk2A/ACqeYm22Ngg3MIkbJZDlT4eaeHxyExnnS7u7n+H0kUdgivT/Xv4J3a/WEqhnSg8
	 07NWPNOm/RpSqTgi3NLMsjJN89CHoCxTlyULCfCSRwBACSMro0FnSkabzddxzR6eNU1q9
	 D4hTEgW5jIU8lAd98874MZAsUYVNAo7otLTarx5R1LjZCTwM5f5+G/bt0/QTLu58LEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=MOiCsIfm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92BDC606A327
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 07:37:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92BDC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=MOiCsIfm
Received: from hardanger.blackshift.org (p20030102af17cb000b6919cc16900304.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:b69:19cc:1690:304])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 63A24202AD4;
	Mon, 30 Nov 2026 08:37:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796024254;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BN6nTHPwcWs8jqPpVjsCDZBm5DbqFbekb844TwAygLM=;
	b=MOiCsIfmxUqe8mD+OV4GECJVp7woZ3hISSA/K9mNt+c5sale/CYxX3/C10CJwPl31l6H9i
	3Oo2c/DKls0gZqcnPiimr9LPdmmVFyUFwNnJP7yuS0I2CKadE/nPETifL4pif62MWQYQn1
	uRonm+E/igBB769WVC0eNQgaihmacqgQ4tMNk/I2bnCoEMRyy4ZdmUCVSvG1g0ati6InlB
	pHryFgSECyR0u2AHoT1iR5ELEGYlc2V6ZSd+octaPeWrtDjyDj9agp6maP2uEhhU9qNaqo
	XBD8HtqjHh3l9Zztfbs1sfQxBodh1+ajyhmV0U5vuMvKRDhWAxjHrs36Fz59ig==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796024254;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BN6nTHPwcWs8jqPpVjsCDZBm5DbqFbekb844TwAygLM=;
	b=a5GPUZtjweO94c73KnOWLjTBoivQ1PO81/oZmKdsBbQr5e5SCGwqOie8tKItlLbRSP+2++
	J6h7FLO1T7xA1be3PN1HAVZRdov2NRXjZNxZl4r09qL59dYsnvIdVH3lWNzeLEpgBxCsI9
	CLhVcg7kYzMtkJ/sCk3l4eBg0wlXpVVtasIaxFkOo4VPwc78LWqnM1P/bsWRA1wwIxswWR
	zlYjFrlYMFzTONQ+qTxcsJl0OSE1Z6DTkZ5zLIhoItAWZ4qm6IaWXCfIjaLdB27WlNr+Yz
	nxnsW6K4UOr+/oUR5napoga+J/ckBh5+XsCdY1igg1fOY0eeRlJkhhs3DYi6Rg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796024254; a=rsa-sha256;
	cv=none;
	b=Hhf5uUmwrOnP/yIG8a4ozkJs8EKZrWUQp1QPaFqknDefkaS2aomepRGOnPnqwve9PRO+Pq
	vMNVirB0wojEYMchxM0Gv+xRrH3bAGyj6gEd/1YXCa34zs2cZfcToEaUQNG9lzMYaLDHtC
	GOYQyEjxvIZsUISwvtH8pgehNVKlchIXrz84jfNke0jpV5OUx3JsTTE6FeWVLITtN/ewTm
	4w++FckbI93b+wRLnNhpXx0FmTbLxlNpnuy8B+EirXNpfmbL7B9eOFTvUoOXW0tqnh6xuu
	NJa9PULJ7X0P0+NzsCT9gPa2XqKEcmmLAq8MT5YUzPVptgANGteHj2c5/WvQhQ==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 30 Nov 2026 08:37:17 +0100
Subject: [PATCH can-next v11 6/9] can: gs_usb: add support for context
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
Message-Id: <20261130-gs_usb-fixes-v11-6-3f052bb620d4@pengutronix.de>
References: <20261130-gs_usb-fixes-v11-0-3f052bb620d4@pengutronix.de>
In-Reply-To: <20261130-gs_usb-fixes-v11-0-3f052bb620d4@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, Peter Fink <pfink@christ-es.de>, 
 Eric Evenchick <eric@evenchick.com>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1627; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=BvsXecfRy9NA6GMFYFe5zwM3PyGkrwq290udZZp77lQ=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjmVd8uzDaBYXuB5Y75m5WetK07ub2JZ3uUquZzH2G/8
 0ypNxbEd5SyMIhxMciKKbIs/XFCUSDQobT3ZcIkmDmsTCBDGLg4BWAiT74x/I99/s0/4b68qr9V
 0bmlLmqp2na3HQ6s83sl5vK0+3noz6sMfyUTlTPOZ0UeXlrWbXz+9KdCn0w9xmOeWi0VT5dp1e6
 34wQA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

Enable context analysis for the gs_usb driver.

Tag the hardware timestamp counter infrastructure in struct gs_usb as
guarded by the tc_lock. Fix the existing annotation for
gs_usb_timestamp_read(), add context analysis annotation regarding the
tc_lock to the low level timestamp reading functions.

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
index df24027dc0c6..745ea33134a1 100644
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


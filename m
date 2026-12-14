Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797286012;
	b=y3vWrbCDeanxXY+zZU2/htEAHyXHIOfVK8V+NvLnhJuPndTMwOXHlB0Xb9khecb0UII2
	 Oy1i53PL1krL5VwfwR9Zvj6GJMOEwsO6+pIAq+ik2satPGq/ghVCUEl0ouHv+m79DZxuL
	 fCcjbGGtZGkiJr4lBEbV8/V8nDfGNZSa37dImw8aVmSpqK02dRhemuaO5ivy3Vwat8VQU
	 Zg+Hw2Xld1gnYfw3l5ps0K4PdASoFAIBd3BPRFjZ08CuL/AgvOybWcZj0ftOSd1DiSOuz
	 BrJkxuTFis4Fp8qo5/ltQBPnzr+zEv87cedb0AgP5ZHUwj4SQcq5aSLckj35HX6Nsow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797286012;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ZT6XFrpncAJyISmFCYvMLFZ+1+5eerTsU36m1NXhi4Q=;
	b=rDKzZUz5A/KhL48qpVetm4gB1Gw9dyTl11Z/Da7lyhDQ/yNoesHkIkdBnCr+9gb1yka8
	 iUqGsbNUR2dZtuvZlRLUcxxVKjaZ7qSodWx8SeKrvlkpdUDxqR/TYBwxss5oPilfkYJHS
	 bKiyLvcL1yRNGrqN/oQRUaLQ+MCdzJV+5cSuvw7ddc4UmHHu3aTPCReovzdBY82YcX7he
	 ZHxHYZJ+3EJo2g8BgbqwUkr6Ah/8810pBGhltY+D/kxRcL4bfZ8VQ9fe1FCgN/P6Z2pZa
	 0IkRveN6HcrV3JOuQWFxJwxkyb4SxLt4d8Fa4J/A1qGpGu3YEQRibTTLQmDxGOB9wFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=drznfJbi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D128606A329
	for <linux-can@vger.kernel.org>; Mon, 14 Dec 2026 22:06:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D128606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=drznfJbi
Received: from pengutronix.de (p20030102af17cb009ed108b7efa8616a.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9ed1:8b7:efa8:616a])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 8201F201EB5;
	Mon, 14 Dec 2026 23:06:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797286006;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZT6XFrpncAJyISmFCYvMLFZ+1+5eerTsU36m1NXhi4Q=;
	b=drznfJbiyWxg9apGO2fkUfwQsCh8TAYTrZ2f5U7hLM2wSnnNYIbfQh1jTYknL8Oo5lSyrw
	r5gFAUGrgIlxHisj3afvQqSPF2DQ7SYhf4/6155Qi60kf5e9oRd2LwkmxOrXcaAe8jVuxb
	nrslgfCrbaO2KIMnvQ6jAE9tysK4reVLSJJ0NeOMxa2PnSvAT+kuZevOQMK5X4i6z8h83b
	jq3JPMXSBQkcdJZpbGLJBYpPRMNFnzFDEvWXGlyONiIubDdEtI4Tr/KkM/9/qJ9R/AVE0D
	Lh1j8/e0I7OTGcafvQi46sPGtgHi4pRe1P+NgpHw14arrpyNLSqRMgvX+CDWDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797286006;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZT6XFrpncAJyISmFCYvMLFZ+1+5eerTsU36m1NXhi4Q=;
	b=bJ4ycs6UMfEqII4Aw+p69yBU2Cu03UViPiRgTwxvyXd86/+oS3KqtX2idYA/ROsO0ayctS
	vyhOrrAloy9K/d0xdNACBOJh4J1LNpLvptdLNMXGPKf849Z4rvh98OWAvD4yLqa4Vo+I9n
	Ik4nLv8lIKWxo/b3UuaafkqqKuyMo3W/BUnCU/DSsfz5wVwnpf49JNtWJGXtpe0sYodlVI
	2AUhbsoU3zmB6WPWt1iAWxsdvRvTL5edy3PnButIeCEp0Q4ejYfHf165+Mzl2ExxPBwqab
	ZMzpIt7punfeChVYJOXhVQHmD+nL7ATD+iHagMIFfdv4eyiLBCUa3HUekHwF+g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797286006; a=rsa-sha256;
	cv=none;
	b=KWCoGUz8k648Nexw1FRean2BHXL19kIuAgr8WtRDMls+6a4fRTi/ytfxwIrREr2tF2mIhw
	WkPcHoRKMaJzBRLS1KNV28BHmHBWvPhfauOL+I6MaOH8dgSPww20TfuWrehpi2zTrOnpyN
	00gYZEEaf5tgenUMMgLT5GyOyWFLT2HeAgQQhgonKWvqyw61yrLtnDakjQAwMBDeusdZee
	1P5Q0j1NORXM5a3qM7gnEljjYCy0+NK1fhzBjsM1vChjtQdt10NqWuC8lp3f80SBfEY5ls
	Gx6jtrFbaNkdR/hNuMVuZtBc7bdlxUwXSZYiu7RQIuNaA19PG/w+utFf2nwYSw==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 14 Dec 2026 23:06:23 +0100
Subject: [PATCH can-next v4 2/8] can: gs_usb: detach all interfaces if
 usb_submit_urb() fails with -ENODEV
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
Message-Id: <20261214-b4-gs_usb-fixes-part2-v4-2-df155ed6db9b@pengutronix.de>
References: <20261214-b4-gs_usb-fixes-part2-v4-0-df155ed6db9b@pengutronix.de>
In-Reply-To: <20261214-b4-gs_usb-fixes-part2-v4-0-df155ed6db9b@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=2410; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=0lXF9phC6MK+y7D7G+fwD4Od5ZpA4rx11Pk4Go8+p6w=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYshWyEjpVVob1ur/Wc3dK22J899Znyca1jxx+P3E/tG+H
 Oaktx8sOkpZGMS4GGTFFFmW/jihKBDoUNr7MmESzBxWJpAhDFycAjCR138YGd5mWy9/u15MnO1f
 G++cbff35mc0zGnr6X0akna4PuzATEtGhu2XNeaHsWdlGJSqy2+r3l/6etd5C24f1+mBnife7T/
 VzQ8A
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

The "usb_submit_urb()" error -ENODEV indicates that the USB device is no
longer present. Since this affects all network interfaces of the USB
device, disconnect all of them.

Create a new function gs_usb_netif_device_detach_all(), that calls
netif_device_detach() on all interfaces and call it, if usb_submit_urb()
fails with -ENODEV.

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 56325a38875c..464fd8bda72f 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -413,6 +413,14 @@ static int gs_cmd_reset(struct gs_can *dev)
 				    GFP_KERNEL);
 }
 
+static void gs_usb_netif_device_detach_all(const struct gs_usb *parent)
+{
+	for (u8 i = 0; i < parent->channel_cnt; i++) {
+		if (parent->canch[i])
+			netif_device_detach(parent->canch[i]->netdev);
+	}
+}
+
 static inline int gs_usb_get_timestamp(const struct gs_usb *parent,
 				       u32 *timestamp_p)
 {
@@ -796,16 +804,12 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 	usb_unanchor_urb(urb);
 
 	/* USB failure take down all interfaces */
-	if (rc == -ENODEV) {
-		for (rc = 0; rc < parent->channel_cnt; rc++) {
-			if (parent->canch[rc])
-				netif_device_detach(parent->canch[rc]->netdev);
-		}
-	} else if (rc != -ESHUTDOWN) {
+	if (rc == -ENODEV)
+		gs_usb_netif_device_detach_all(parent);
+	else if (rc != -ESHUTDOWN)
 		dev_info_ratelimited(&parent->udev->dev,
 				     "failed to re-submit IN URB: %pe\n",
 				     ERR_PTR(rc));
-	}
 }
 
 static int gs_usb_set_bittiming(struct gs_can *dev)
@@ -956,7 +960,7 @@ static netdev_tx_t gs_can_start_xmit(struct sk_buff *skb,
 		usb_unanchor_urb(urb);
 
 		if (rc == -ENODEV) {
-			netif_device_detach(netdev);
+			gs_usb_netif_device_detach_all(dev->parent);
 		} else {
 			netdev_err(netdev, "usb_submit failed (err=%d)\n", rc);
 			stats->tx_dropped++;
@@ -1055,7 +1059,7 @@ static int gs_can_open(struct net_device *netdev)
 			rc = usb_submit_urb(urb, GFP_KERNEL);
 			if (rc) {
 				if (rc == -ENODEV)
-					netif_device_detach(dev->netdev);
+					gs_usb_netif_device_detach_all(parent);
 
 				netdev_err(netdev,
 					   "usb_submit_urb() failed, error %pe\n",

-- 
2.53.0


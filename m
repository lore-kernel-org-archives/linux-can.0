Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796689339;
	b=NcD7+ER74U8v3vBttgGYhHoW9kPYuaSVGVqzm7HvJTKem7gkSo5b56+viu8AogcHX11u
	 42Pc57A+8Q/jfvJBiJdRopJQZm2J0OkNTPmxb0vK+bLT/jWb0s9+0pL3AJJivHtFe5ttL
	 0jEGiRXvwiPCROw5dLwMnRUPtCFs6ifBnz1H9dpITQ4V3VkhgGyHuKrThg+e9/8YyQbFu
	 k0UKloVpzvin9y0GKQ7+J43UZ+9Rez4v/ud6Ko7n1tI8K13ggjEItP1+PYkVcuYix3qZ6
	 kDWkzXYjafKO96/xx07f7K/KMBl22+sRUqU5EmXIlVONRIdEgjAoKvqqfUUR8VVg+YQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689339;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ZT6XFrpncAJyISmFCYvMLFZ+1+5eerTsU36m1NXhi4Q=;
	b=xE2vd6Ktq75RPzf/MS/UUGLmiVgVzLHEGOqM6sTqTOZ+gLmlCJODVfAaMzJyxHas6pWM
	 EVfHkILSLXQzyBH4ZQ808AUSv8xv5ib0Pn4daAxin9V3LIiLps1mIBS44XWonkJpih2tS
	 lYU0v7zIn4yoxr+58Ta+GLZdayns94s/NCyYsTGNFTs57IG+YUehYQM00gpskouLG7tcV
	 DbRpTp0s8XbbdKjvpDy7gtTN9nkoZ8rdxyFn9rK7iGXQSME4i7T2OEgeovbVSkIxHQLiM
	 5IazFeANhqacchO6zlvbW5KFk6RNebdaAo2idLeD5gUw83m2tJ2TpHrhMUn+38qQ6ug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=JfuXREy6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38DE4606A31D
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 00:22:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38DE4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=JfuXREy6
Received: from pengutronix.de (p20030102af17cb006654b2507a136b36.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:6654:b250:7a13:6b36])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 6B63B205B64;
	Tue, 08 Dec 2026 01:22:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796689332;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZT6XFrpncAJyISmFCYvMLFZ+1+5eerTsU36m1NXhi4Q=;
	b=JfuXREy6yrelTk10o7xsPPgpDFxyIPT6VvA0fjd0SVQQLujd48IMwMcGxBYmc+vciAVm/G
	kjC4kHw4sBHGWLjGNE81OH0vC+PG6Alzy8WSdVA1no0Plza0nlFap5GCtC8KkzTVDsC5i9
	ZaL7mXiE6ZK1DRwEfkRsN118Us7AGpXvptnHLD1Yk8mgVHaUXY0J6N46fWkh1i9LbtBEEV
	tq1mPADOkrM5JYoN62x3GBdE0o0+f2/NZHm/wWHw5Jgs6vx2JYrx4Em1aloy3wSpAfTkjZ
	5dtew1oeXtoujc/MffarHZZrxpnM5Sm/wo/JUbU9P6h5GgWLYS5syg3KNsYCRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796689332;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZT6XFrpncAJyISmFCYvMLFZ+1+5eerTsU36m1NXhi4Q=;
	b=SeP7tpyDrYvgOWU50D9Re4M1NPvELipPKuqpdDkSAbnXDgyEWzQNC7z2JBU0nUM/oONeq3
	LuJ8CfRFlhfKPBRwQP6mOv7w4yaFwsQviBF0xTSbF+qs+JVrjhHhD7o9AFR9v9jzeQKHZj
	lF66IDhyobVLJArKvKSsZ2HwhpOQ5VBERC0P96UcO/1ka6o68zRDaD54V8EXT5awCuYS8j
	PrkEIS7Dg3GzcuS0DBIy6q2nOgwK50k+zwXP7E27pALRtp4noNkKFKE7D6ixnmf9rWR0BW
	4Esw7rZ6w44dfOxWQyhiJmSGM/FUrLIeezyC4mre8YkiHjCNDBfYTUAEPGMGnA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796689332; a=rsa-sha256;
	cv=none;
	b=HYNr1BuE2mwbyub8yFrPSOQ0zW+susu2ukxh0QRVF/7/iKjPUfCXpWBjKuCXixnAlicFGD
	FauKKlWTMw025Jvr5eBDUCz85X8rcIt+SuLARyKKGBYXfMqdogYHB3D8s82oRaFdKif3pu
	DdwU4nl/X7YgbW/C5gbqwSb5cVTapztYsaCWKQBYKXicPpuYROp4bzIeROS3qCpnNSDuSb
	l65K+qZuhWZSHY4QU6cXWnb4fsiFaXrioqWeCCNz+oW+Wby749x/PdAqJfrENuJEw8Kv1c
	8T0G5GwuxHTWp/b2CU1qZiBI6cwpqXaZsnreQ3C1lOAmF/GY+mNh7FIyQNPOKg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 08 Dec 2026 01:21:50 +0100
Subject: [PATCH can-next v2 2/8] can: gs_usb: detach all interfaces if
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
Message-Id: <20261208-b4-gs_usb-fixes-part2-v2-2-8ea2abd349a5@pengutronix.de>
References: <20261208-b4-gs_usb-fixes-part2-v2-0-8ea2abd349a5@pengutronix.de>
In-Reply-To: <20261208-b4-gs_usb-fixes-part2-v2-0-8ea2abd349a5@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=2410; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=0lXF9phC6MK+y7D7G+fwD4Od5ZpA4rx11Pk4Go8+p6w=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsgW9130w/126cu+alN2MTUTpVW5f17bfPkZ7KR094yqx
 IPPHk81O0pZGMS4GGTFFFmW/jihKBDoUNr7MmESzBxWJpAhDFycAjCRd2qMDKsYpu5IeLbGz6Oz
 o/DM+qfnEjwcj+hb71oSJSr1+Z/ox88M/4M3nhb1atjKf29fd2TMfMlUw3mqlnanft+K3Z7rpbD
 tHTsA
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


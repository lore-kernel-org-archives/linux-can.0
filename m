Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796253010;
	b=gKuYUC3rby7TMJBUaA5krzID1AhZ2Mg7di/jgACSPyawEfGt/9XuaM7IhI707Od9uK4W
	 ZULnQGETekFK1HWwV3VS/twwL/G0RN8bXV6mHAB//vbMJYtGZ1hdhbCg18cFXDsDxi9+S
	 x2ht5NExTjV596nOMi0tEFLKrdSeP3gOPC+zhDOvAhTt1+A8crRPvOAuK4kSNhBU9vauH
	 XWomPlKisSCKWW2W/DFgCrET8gnCRnWb6ihlcjIq1b364PQO+ag3t0mLr5TCoT5ng9Hh+
	 Jo3dn/V9OvzylqufV/811bxd/LxJJoQA6YXYnt4wdzj83mH553Wow8DSBYNd79Uoltw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796253010;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=m7YkOKAvLan+4hoLfYQQiaze20pe4zn7cfnkWT0HsAI=;
	b=N+VUe87mRh0x9EHe5eaIvddOqwnEsr5CwjPFFxqqWl5a0SQn9sDkuWhHe+T/Mt8VUsWu
	 pUSNlfhCrk2eKCfvAMxAzhu1W/3dj7mZ0JgVGehKJ/64NwNf/KQLr+3DOLr8yWcbI5KlR
	 ojaNN0THj+2Mxl3DIbRT8M9BC127bkE++wDWKVtl33OOLjVoFg4i91N415E5SCVgIe8Ns
	 VSdP51KxE+kluR9aPv47LXjPPdq+k7LyaicE/hgmVtgiWN7GGdXqTuWy6O3BktrYH8VIe
	 W33e9AkR9+iO+Nh31J7k0ONbPMJg5EoA+Bvv+DEq7bA+xgI8EceuxZIm4fWuTOYsOHQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Ll9HBcbl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 573F8606A32D;
	Wed,  2 Dec 2026 23:10:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 573F8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Ll9HBcbl
Received: from pengutronix.de (unknown [IPv6:2a0e:1580:1000::2dff:fe0e:e982])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 843AD201923;
	Thu, 03 Dec 2026 00:10:04 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796253004;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=m7YkOKAvLan+4hoLfYQQiaze20pe4zn7cfnkWT0HsAI=;
	b=Ll9HBcbldAXZc0xBXVAsVWP9oIjRStqhC5ZnvIRtbU75hokwbuNZ6YWwZjnM3iMXqAO/hn
	h8h6xuCtsH5pz+G0FJ7b3ykDuUpM1ufZXE7EeqEdPxjA4OX/pdsQAwyLx2hyBEUMDp2M53
	iVsbi/zdKcHnSvGze8IayzblUhBbcsruEEHTCySIvb92oVyIGNP2Jw5ukC5DKnsWdGJiqq
	WbnH3qfWbYejM9Hyg9buhiccf/3sK4CLOn8a/o8Drvl1124Hp8jHulHNx9cmLT7vUG4Yle
	vKD5a1hgoxTqQe6vKLv3ko8+DsiwHxJ5x/tXcO97DhBpmFDPZvs6RGtbpR92gg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796253004;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=m7YkOKAvLan+4hoLfYQQiaze20pe4zn7cfnkWT0HsAI=;
	b=aqzPrjuNywEDlLfMOzMY+2e4jpODgNY+o4ZBL07pC1+EI6521EcUURHGG21VGe80zRf+35
	UziOLhATITB79UgHNmkHO5+B5NwHxsWHT+ppIuJ2VBWu6ICFhT4sr09iI8xADbd5q9JXgU
	bTwpguEQXoEy3WShZxXpetUrqo1IVW5eaeU0OtH6S+dbNgIRrregfVzlgx16MB6uKoJm3r
	pyw8L5PvLLyzRsyoH0MvzQSAOKoqsxIRRKGiMNRy541/5KefLcul8zpuYYWQHw8vh6KXop
	P8IVoJj0daK+kBQlVMGT3XxAo9XfA9EHpgfd+OG+TT0MDzLLccziRi9K2eB+iA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796253004; a=rsa-sha256;
	cv=none;
	b=GCeV6iJ/QMAEg+c1ukan0jiASBG8GbmaAJhmmypQW0nIsIOb4q7nnC/V5Y60WLqhSbZTQj
	UBAfYQ9W3WL4uBV1I+YqyzPvBN2366FFxLYpcfnc2iXzuCsYzrHp22aMrNgeyhLuhVvM8j
	fz4wauYpHdF8A7r+1nczoNyOwTUmzQ54ZwQdpZ0sqylCHcIOdVOBPur6cfoA/1LGJ03yVn
	HNAdimjA3t+epgJuJirZr37wFQGPkNwhwOYdO3JRvY2vNkfxre/KIJMBNGrPx9qHjSEKB6
	BBp+e6fww7RSHtcJtED/OmOQ/49HXdfLTzhcHXVP5IOCd6dnJp+suzik/MgM+g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	kernel@pengutronix.de,
	=?UTF-8?q?St=C3=A9phane=20Grosjean?= <s.grosjean@peak-system.fr>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 15/23] can: peak_usb: reject records for unset channels in PCAN-USB Pro
Date: Thu,  3 Dec 2026 00:04:40 +0100
Message-ID: <20261202230853.2665144-16-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202230853.2665144-1-mkl@pengutronix.de>
References: <20261202230853.2665144-1-mkl@pengutronix.de>
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Stéphane Grosjean <s.grosjean@peak-system.fr>

Records received from a PCAN-USB Pro device carry a CAN channel number
used to index the CAN device table usb_if->dev[]. The decoders only
check this number against the size of the table.

The slot of channel 1 stays NULL until that channel has been
initialized, while the RX URBs of channel 0, which share the same
bulk-in endpoint, may already be running. A record for channel 1
received in that window leads to a NULL pointer dereference in URB
completion context. Moreover, when probing channel 1 fails after its
slot has been filled, the slot keeps pointing to the freed channel.

Reject records for a channel whose slot is empty, and clear the slot
of a channel in pcan_usb_pro_free(). Slots are published with
smp_store_release() and read with READ_ONCE().

Fixes: d8a199355f8f ("can: usb: PEAK-System Technik PCAN-USB Pro specific part")
Signed-off-by: Stéphane Grosjean <s.grosjean@peak-system.fr>
Link: https://patch.msgid.link/20261126-canfd_check_channel_idx-v9-6-abe0099b4585@peak-system.fr
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/peak_usb/pcan_usb_pro.c | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/drivers/net/can/usb/peak_usb/pcan_usb_pro.c b/drivers/net/can/usb/peak_usb/pcan_usb_pro.c
index e38aee7834ce..9e2f48683a9d 100644
--- a/drivers/net/can/usb/peak_usb/pcan_usb_pro.c
+++ b/drivers/net/can/usb/peak_usb/pcan_usb_pro.c
@@ -543,7 +543,12 @@ static int pcan_usb_pro_handle_canmsg(struct pcan_usb_pro_interface *usb_if,
 	if (ctrl_idx >= ARRAY_SIZE(usb_if->dev))
 		return -EINVAL;
 
-	dev = usb_if->dev[ctrl_idx];
+	dev = READ_ONCE(usb_if->dev[ctrl_idx]);
+
+	/* reject records for a channel that is not (or no longer) set up */
+	if (!dev)
+		return -EINVAL;
+
 	netdev = dev->netdev;
 
 	skb = alloc_can_skb(netdev, &can_frame);
@@ -590,7 +595,12 @@ static int pcan_usb_pro_handle_error(struct pcan_usb_pro_interface *usb_if,
 	if (ctrl_idx >= ARRAY_SIZE(usb_if->dev))
 		return -EINVAL;
 
-	dev = usb_if->dev[ctrl_idx];
+	dev = READ_ONCE(usb_if->dev[ctrl_idx]);
+
+	/* reject records for a channel that is not (or no longer) set up */
+	if (!dev)
+		return -EINVAL;
+
 	netdev = dev->netdev;
 
 	/* nothing should be sent while in BUS_OFF state */
@@ -933,7 +943,8 @@ static int pcan_usb_pro_init(struct peak_usb_device *dev)
 	}
 
 	pdev->usb_if = usb_if;
-	usb_if->dev[dev->ctrl_idx] = dev;
+	/* publish dev to the decoders */
+	smp_store_release(&usb_if->dev[dev->ctrl_idx], dev);
 
 	/* set LED in default state (end of init phase) */
 	pcan_usb_pro_set_led(dev, PCAN_USBPRO_LED_DEVICE, 1);
@@ -981,6 +992,9 @@ static void pcan_usb_pro_exit(struct peak_usb_device *dev)
  */
 static void pcan_usb_pro_free(struct peak_usb_device *dev)
 {
+	/* clear this channel's slot: dev is going to be freed */
+	WRITE_ONCE(pcan_usb_pro_dev_if(dev)->dev[dev->ctrl_idx], NULL);
+
 	/* last device: can free pcan_usb_pro_interface object now */
 	if (!dev->prev_siblings && !dev->next_siblings)
 		kfree(pcan_usb_pro_dev_if(dev));
-- 
2.53.0


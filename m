Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796578782;
	b=CnURc0Lsv2/tXlCHhvDoX53rYxI+vOHhubVypZOz5dvSE9nAX61f9wDEb9x6y/T+MZ3H
	 fJX9qINIBmq7lGLgWwWx+TJat6V+KZk/xAAB/rUA2HJF+VhsLY3+4njWMnoU07ndbcOMk
	 +u5Lp8qTyrZqdtDcBtlL1PnczT4R6Nl+arptR2++uDaoqm0MgzlPXEnVhMsP9D32VwMB9
	 RN+ey2/Ffz5xxSZ3x8l7TxNfvZxn1Ytn+0X9B8t1V0FcSUqSb3yYBSPNWQETHgqnzE1M9
	 yIzDcUFwI5Lf1m/ikt4r+5KjTAcP7UsuuXILh313iF5mOr4OsugNU/jKQ/ovJ5iyzPw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578782;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Qn7qsk52M0Hpno3vcsk5IZ/h/Zk0p7qybjZ9WDxaT34=;
	b=dHBtTY9xHfFw+mh0QGE2YVozg7UBt4/baFRDBxRon+DbBxyh9lczzq7imlKUnZo8ALwY
	 Gdx6WyNdDkDxgpaUEKnm0kz+DtOyz7Mys2xMw+NC03oiPPsFEJ7cqnn/kB947wT+olntL
	 PaZs2ca7oSPw1vUSRrBVTQdCoaeRdBAv9JVuy61BUDyMgJ/bNv9s0F/Yv9lXZ4znymVEN
	 Y4heWPULunOXguNLj5PtiSu4fSg6Cvpc6PFb5SoK9HBAjEdDy5Es0cFpbzSJ6/gK92y5a
	 LhrDRkOEv/PDh/sPiYZZvhblRovuuLYEIggWWXk/wnkBOMZ1I7KRBa80ZDt0EKDSYlg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=I1kDrYDX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C891606A685;
	Sun,  6 Dec 2026 17:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C891606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=I1kDrYDX
Received: from pengutronix.de (p20030102af17cb00de37061c349f40a6.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:de37:61c:349f:40a6])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 09AEC205C1F;
	Sun, 06 Dec 2026 18:39:37 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796578777;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Qn7qsk52M0Hpno3vcsk5IZ/h/Zk0p7qybjZ9WDxaT34=;
	b=I1kDrYDXCs6+9cRQkjvEj4Rd+//Z5WPUlLG+hmnVPKpOtkZQFsemC+aGP623Xh2WIa/7zl
	E2VPUPpyKZmX8Sr79gJLkJdFHfqxbY5m/pwXyHfFJColW7t/XLLAqUxSpx04qLCoc6c92h
	eleWHu2py/TvsSqZSmnmhW3MccB2tD+f9/I7FdHm2E79EGZM4iExjkSBexL0wRdYCJMT3C
	/jnAR68VaZi+SeSYZmEQMd1xbWBlb1LB9kEOcyyqfVv/V1emyBqVUcaQWQdxg/BC28w+f9
	Sfr0HLBSFpMENA8Uq7d/JdWPQQKl69mGqiDZ+Q3HsITd+Mr40AImRJx/hVitdQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796578777;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Qn7qsk52M0Hpno3vcsk5IZ/h/Zk0p7qybjZ9WDxaT34=;
	b=OqvJH4S7LMA0CxeAqq6yJTzKWGr13F1bmUBU3jtPP7/wikZ2E6XlKVOkQuI/bqezTFCHJa
	UEHuY4aw6E9acqTFyY/9sTm39c7R9McWaU+txazASDZ0w/8lca/4tIOpdH7P5RSlp45O4O
	e/4yGoRmuC9UuTQWhze6NgGfLakMXHmaCEBlJEPsiFDAa0CsbYbyhAXiAZ+ItlhV+xX0mf
	eM/BVTCky2S42ygGycpXtcWezmbkpg8XKOcESTRh7L2Hv5a7d9/zZjd8mwSAvb7ipf5gdK
	CNWUETxClqzWm3A+qI2xZKwWecfBVYu6lpnGWd/kJ8VtgFaeBSsd6fanrC4u7Q==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796578777; a=rsa-sha256;
	cv=none;
	b=RyVlp6djTZfDBSCYNCoUlqO8Yb6wcK4JBIWSU06Wv4qbMrz/VNtMHp0HUQjL1ORe+sVrUw
	Eowf7uZ0ayXO9Rt04Hj5cXMxU2J5mbRqNKa6lDw+6exadXSkkK/qR6MUbxV/XXSG4MV3z4
	VRbSamZ+ptpjnsiBhVUxV+DgJO/r76tDwX24mTCDB3VTbGe1x99C3XwiV5Y6YMr7XwB0RA
	AbneLDZvca8D6HXp+9VRq+DPlgNCxJWgJ1UsvDGpOGEM/3gjCBvEmJMZIDcXjOORP52wRM
	h6LSJu0gh72DUKipRP2rRbxQv7qPb17zdpCHVlnSGJlix2t8wVZOoqULvlQeAg==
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
Subject: [PATCH net-next 16/24] can: peak_usb: reject records for unset channels in PCAN-USB Pro
Date: Sun,  6 Dec 2026 18:37:21 +0100
Message-ID: <20261206173931.2992820-17-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206173931.2992820-1-mkl@pengutronix.de>
References: <20261206173931.2992820-1-mkl@pengutronix.de>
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

Once "register the netdevs only once all channels are set up" is applied,
the netdevs are registered (and so can be opened, which submits the RX
URBs) only after every channel has been set up, and peak_usb_disconnect()
poisons the RX URBs of all the channels before dev_free() clears any slot.

So a record for an empty slot can no longer come from that window: it can
only come from a misbehaving device, and dropping the rest of such a buffer
is what the decoders already do for any other invalid record. The PCAN-USB
FD decoders handle an empty slot the same way since "harden channel
handling in PCAN-USB FD". The window only exists between these two patches
of the series.

Fixes: d8a199355f8f ("can: usb: PEAK-System Technik PCAN-USB Pro specific part")
Signed-off-by: Stéphane Grosjean <s.grosjean@peak-system.fr>
Link: https://patch.msgid.link/20261126-canfd_check_channel_idx-v9-6-abe0099b4585@peak-system.fr
[mkl: add Stéphane's feedback to sashiko]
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


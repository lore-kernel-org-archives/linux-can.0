Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797003078;
	b=2b4YVOBBpQpiXdT99tmIVexfbQBwkWzjFi6pK0qOcdsogMRoCiHjWEZXgWXChqSLkZ7r
	 IwdymMvvX9nghBbyBzbnikqyf6u1CIXp2zXEO/AUDAdzG+k+lr3L7iPZamETO38CakYlj
	 GO0eb0jkq31iNJ/4gmElfgRfYv/XtVuqvLM+LWpoRltnqvGgEBTIbH2tXEtbWsiAGJ8Zm
	 /eKJQI1xuOTh/BfE/qgkgLPkAPZ7G7GkIREW1EvF8q1+4rH7vXvOkQ4SOVPLhaJySKeWp
	 aQYnr2DGHE6upzTNbxKxFy65nZnpuKzIBSgId11Vyy1sLJx0TDzi/G77KX+C47h/v0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003078;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HZ4zBZTY0+/g9HQeISK1GoIpbuUrYNk3T4Lv/BvkwTE=;
	b=xDipCCzoyqeGXXSmGfAR8HNjA8XN/71nAhCDpEa0kbt65dB8o0pyjAuWt1fw2rpOrFeg
	 qjKHiJ29j9bUS8/STqKLzfMli27/2yODKYirbj2qi8BE3EZt3PvjZ4OLTedNCaY0hhrNq
	 BCcZ39HU0Yvx3CiJBsFAlzC9e+rB2k/8QGPGtun/m94le2kdQ/IZtCf92vdqyAbBpjP8r
	 wH1Oe2qgQZoLSdLx2kdFum1998XFunYzBvEEgbNdMPNbbjffDmHQP3cSTSsjpvN+I2DuD
	 jIVbRrupgfTY6/O0W8aDKGL9qaG+APKlkJUjvil/HDmtU5eFyxJbV2IhszHx/UqzxqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="TGFIi/Oh";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA15606A696;
	Fri, 11 Dec 2026 15:31:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TGFIi/Oh
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797003078;
	b=3oBeXcucUegAFtugp6c5RK4pwno4gS5ypG46CKhV1FEUv6efNt8mT8/T2lwNiOJbjkQT
	 7jdAwY5QTmZ2p+a3UMOUdFlZ2MpLgsopTLYZ1igKb3fWuVCoW3oXdpL+Q6BMsJmd3oFM1
	 AFlJ40QEvbBrYYbBd9dhIdlYU9NiDk0AY2P+De96RakiKbGXQDVuj6v6saxd5q3zc1rrK
	 GZpvYV+1Y4wgnGh3H9NUu4QAT+NF2XjPaNNWV0Cm1D5CjzssXTXdhyNcnuhiPKNMIifKK
	 g74VX0Cuki9YwO/tqJcXj/UnMvWiDP9gnZ+XxOYxcowvP8O7BDvb9vntM0OlyWeENOA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797003078;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HZ4zBZTY0+/g9HQeISK1GoIpbuUrYNk3T4Lv/BvkwTE=;
	b=ZLKyHACOZWLi/hdCnAlDj54cg+wQdv7L+9TAdwrydBTW75Vfmtmyi7HwRBxQ8h6jokMx
	 n+JA8xCYT1Kj1a88LHIF2GjXbr0GZs98fUm2Z5TpbMDxIUMvcMMpuvu5VOdqwYd9De1H9
	 5Oo1QyhLDkddOnRfKMKrq9cGi5Lq2P97Uj5YoDk4M/pmWXEJK+eB3UnOVZRRmIo6Wb7Fi
	 0D0PMRAPybqjDst7TRbbotKEYr/mXJYLxYwstj+cgL0r8Vo6FQa1jncb/XgZt6jNDtn8b
	 zWKLi+A1HWAMEXzCSKrt3fv7EK7YjZ5PJB+BQ8CrWOgYk5EZ5G9Rxc/5ltfzrvs/LcA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 512221F0156C;
	Fri, 11 Dec 2026 15:31:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003078;
	bh=HZ4zBZTY0+/g9HQeISK1GoIpbuUrYNk3T4Lv/BvkwTE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=TGFIi/OhjnIWccj1AqBhBkXBNtHqLWXtkb8FFv035o+Y5qOkw0Nt0OLnN0Y9ZZjIG
	 JtIJ6x30iHEHrhX1OYlVgswb4mBl/Angr92RsAVVdtkFgbDwrXXoc1qXp9uumJa5ld
	 cQ6ofvpHP2N3rNV47KVRE3hGZ2+srFkfRxAwprrSvhirGS08Ndzd/pa53UxAR3fH1r
	 7X9NkJd/D0YiK/qZK08ZUsCCEINxjO3wjfiLk9ZixxjJJa1hTedoBUZ+vN6ILJVODS
	 bME0fkjTWwJ9C05fYfftXP0aJFGP5lsPCAOHYKO3zLka/2Mx6+9zmfgdz4cifbVcCB
	 AsjVZwcAL20EA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9256C4D889;
	Fri, 11 Dec 2026 15:31:15 +0000 (UTC)
From: =?utf-8?q?St=C3=A9phane_Grosjean_via_B4_Relay?= <devnull+s.grosjean.peak-system.fr@kernel.org>
Date: Fri, 11 Dec 2026 16:30:48 +0100
Subject: [PATCH v10 07/15] can: peak_usb: reject records for unset channels
 in PCAN-USB Pro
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
Message-Id: <20261211-canfd_check_channel_idx-v10-7-dae38e6429e4@peak-system.fr>
References: <20261211-canfd_check_channel_idx-v10-0-dae38e6429e4@peak-system.fr>
In-Reply-To: <20261211-canfd_check_channel_idx-v10-0-dae38e6429e4@peak-system.fr>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Vincent Mailhol <mailhol@kernel.org>, 
 Wolfgang Grandegger <wg@grandegger.com>, 
 =?utf-8?q?St=C3=A9phane_Grosjean?= <s.grosjean@peak-system.fr>, 
 Dan Carpenter <error27@gmail.com>, Lukas Magel <lukas.magel@posteo.net>
Cc: linux-can@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Tristan Madani <tristmd@gmail.com>, 
 Tristan Madani <tristan@talencesecurity.com>, 
 =?utf-8?q?Stefan_G=C3=BCnther?= <stefangun@pm.me>, 
 Joas Antonio dos Santos <joasantonio108@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797003072; l=3658;
 i=s.grosjean@peak-system.fr; s=20261020; h=from:subject:message-id;
 bh=ZGDTnLzjAaiuZyqPiGhGBxxoKrhWbohc0IeJ1g+NU0M=;
 b=tZ+tTO5Nrg96w/C3FGQZZyJIvJNGvwg94FdlLzRv43q+soTMYMNvkCC/diDp1D1h9/3tpLngq
 hHGBOCkQ/6XDspde29QEGaA48EyVOOT1C/MikdGWzPInxJLeDrojNNN
X-Developer-Key: i=s.grosjean@peak-system.fr; a=ed25519;
 pk=bP7QV2zvvAKAfConZlUOGKGEcXL64SNUpVUm++Ai+/c=
X-Endpoint-Received: by B4 Relay for s.grosjean@peak-system.fr/20261020
 with auth_id=1250
X-Original-From: =?utf-8?q?St=C3=A9phane_Grosjean?= <s.grosjean@peak-system.fr>
Reply-To: s.grosjean@peak-system.fr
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



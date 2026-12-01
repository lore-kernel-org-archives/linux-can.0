Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796130345;
	b=1CaCJV1pgt1MTMZEfeUd6Y9ZvHVqkyTDXAIVjpIKFNMRJm90FMPKe9+7dytQS3cmfAqR
	 iZhqqV/ROGiDoiQM45U8D/f20bwnWXYFuWP0spTR1qCJlGuCR6HSjAMb1+KRnQB28RpTX
	 MjDbslMe93mT7h5dvXlJQa/0HhfbedI8HwpBBCWldlM1BR6ExXYy9RIzCdfSsHd1XyUPH
	 yN7Hyg7gOxihwRrWmQEQ0xE2yvu+wGwhbo3W6KY5Hzxtu3CZPjx0gbc+1m3/poSfhIDGx
	 VRy0nIKf/tvcNi3huYguPq3NuiRU3jNmTKE01APNZa13yaB7YKzrGgI0AbqvNAFjECA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130345;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=06P3j1ij9sn1n4JeTNG0BxLQ9HHn5eKmiznEt+LC3+8=;
	b=1oFcJqBiaxU1ho4OocmtFi8AXdxOWqu46eG47GEgCGJ/C+SBJ8Jku+oDTxqx5Nu6fwOT
	 +uILmhQJI+NGfqBdQAaU621/1GPaazMVvfLG8zZEradmQTjdwiYfGK7kMnYghDCG+T49r
	 eaG/DqT9loY6mwfVx5wVcB0CjsRbow02Kf0yhg3aC0MgfDhqnc9nDXIRlwTEEb/me+Jyn
	 hE9MOhFRciRYj/86wvJMwvdQyYfV/6YaMzgF3TlVTIRbhgByrsvsMm4V4HRzMPUmoyNwc
	 zpYB1fl+viQNE1Ew6AALCIF7NhZIYSwpLgYXtSyXqEYlINptNbuhXnNC82OTEi8N9TQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=HoaMnJ+K;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46CDC606A31A;
	Tue,  1 Dec 2026 13:05:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46CDC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=HoaMnJ+K
Received: from pengutronix.de (p20030102af17cb00c4330b233ae7cbb8.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:c433:b23:3ae7:cbb8])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 72AA720582F;
	Tue, 01 Dec 2026 14:05:39 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796130339;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=06P3j1ij9sn1n4JeTNG0BxLQ9HHn5eKmiznEt+LC3+8=;
	b=HoaMnJ+KNJmg5Hd3rIgqwrMLot99TAroG99A+GEait2O8yvZ1x95UIrO9ZzUAk5QDyrCEt
	/0D/FUxVxvFlGEBTG7heqk0twJK36NyIfMFoLyVEzjTqY4XLXoKQj2Pl5/TU5Jccm5eST0
	gR3ylYEVi81N9NJpl7wQiqIWuP+Q4oaxiy4AIViygA/FO7AfZtcx4Li0qJgCaxfcqeK6j6
	HiAFhwlYD79RpRt3ecRuceziXSOPoszqoMsz/17OXRvODSvqsHyjqtQ7lF8itQtZGM/op5
	d605M1WqruuFP/7gi9hjzhQVyfsCqkl/7z2dCNg7NwttzT+2T+t3+5r0AQe3bQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796130339;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=06P3j1ij9sn1n4JeTNG0BxLQ9HHn5eKmiznEt+LC3+8=;
	b=M5jBwLVLi7D3Aqg8dMgq3K5kZ4qcU1qNUL5je0rWvgjNa9wRTF4oqhAAHF50bu3V1jxY2s
	O+cgQWoi0hM2hk/WmmgQX3s6STHPzR0fhOpuWmIQPvDoaEZitdk2kOX5UQMWQtrCgkoofK
	x/KbZx9Yu+8QLNw2srm+XBNrJen3IPqnqujQyv90qRMA7mRJKA9pWYKzQMvKCEU6/YyI/p
	PokJCil7i2VgBJha8PBcP+JaEZH5ppY0bbHdKRv3BcpdEVPN3zgWj7jfWzxgsDsxlCW7+b
	2Z1VEQGPS8Byww9PwwNDPbGLWuPO11pNm8d/ritJQ9L40GhDiloLiQEHaNhDFQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796130339; a=rsa-sha256;
	cv=none;
	b=RGf7tpinD941CWlebyRrFfB9FfV9H38b02tS7Ou3cGqVs133g9I+C5LuUD4N8yhewlkuCX
	MCnhvS9UaoJFTbxXcALUi178kW2K0KKqx3ITi7R4PNLvpxFIMB2eK5XIz/j9+rnx89wWay
	nOBh7AX8D2Shk/5IM4J25fP3Hk/BVgUhyZKsbRyu3ghcKkD2mtbKb1z1UXAAOBxHAym2sK
	edQFx+D5jFfgCPh2X2LRHMM3ggdR/sCmQ4qbeG2232xzNNQVg3pEMobRcW5Rat8WyI/wDJ
	8P4ZI/HNPthzvKSuhUhRjE8Ya6+0TuOH2B5IsAX/ZAlclVo4aXML1GoqoomLpg==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	kernel@pengutronix.de,
	Vincent Mailhol <mailhol@kernel.org>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 9/9] can: gs_usb: gs_usb_receive_bulk_callback(): emit error message on invalid channel instead of disconnecting interfaces
Date: Tue,  1 Dec 2026 14:03:03 +0100
Message-ID: <20261201130450.2195418-10-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261201130450.2195418-1-mkl@pengutronix.de>
References: <20261201130450.2195418-1-mkl@pengutronix.de>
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

If the USB device sends an invalid channel, consider this a firmware glitch
and don't detach all network interfaces of the USB device silently.
Instead, display an error message and resubmit the URB.

Link: https://patch.msgid.link/20261201-gs_usb-fixes-v13-9-f28c5cf468da@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 40d867b830cf..a09cef3491bc 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -666,8 +666,13 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 	}
 
 	/* device reports out of range channel id */
-	if (hf->channel >= parent->channel_cnt)
-		goto device_detach;
+	if (hf->channel >= parent->channel_cnt) {
+		dev_err_ratelimited(&parent->udev->dev,
+				    "channel number out of range (channel=%u, channel_cnt=%u)\n",
+				    hf->channel, parent->channel_cnt);
+
+		goto resubmit_urb;
+	}
 
 	dev = parent->canch[hf->channel];
 
@@ -792,7 +797,6 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 
 	/* USB failure take down all interfaces */
 	if (rc == -ENODEV) {
-device_detach:
 		for (rc = 0; rc < parent->channel_cnt; rc++) {
 			if (parent->canch[rc])
 				netif_device_detach(parent->canch[rc]->netdev);
-- 
2.53.0


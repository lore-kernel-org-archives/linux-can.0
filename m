Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796997973;
	b=xl2t4PBRws1DW8VoEI9+vG9awSWDFcJzNKvRrf1K/aCAFMtt8S71WnWxbwkCwUahgH7/
	 c5ldLa/4U5nwvIcaEHwIbdMvoBlYpTn7+oTO+pB6W+R3Ps/o6G1wMTR/xhfEEme6OYqfn
	 08nC2i3cKEckYy8lYe2XcfyoXJcld6BQycLojB+3Jw1PrCf40c43Epu1fvQJpVLzs7m26
	 avWK6jLcyBire89K3K0/wNuVoeK7wK/n4hC/Gyz0VryMs0zRCLyCbZqMCCDBhSR8SIDFt
	 s9h6EUrSgRaP9coaUE7oyJPNtEzx7oqcBQATBbVvSLnOyh1MMe9SMkn9dIvijNL5Uaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997973;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ie3pQSGMSKRo3JjkYr9r+GU+AE+HwtQmke3DPHL1dS8=;
	b=c0We05s6vYqk9hw+b7X40B3RJ4QvWT+c6ueUEbAVYrKvV8/q6fqWPj/3/8uQZZWPzouF
	 MFldgInjsys1qp2IfNf1k0aRMD/XCZSLklYMuzHlP+3LGpxudZP1eORsdsk0pPzPH98OW
	 +H3uNENEEsoJ1sfxehi23+wWFpI8sS9iZMsi9v9xMDwbKpW1xXfY/3tmEfKyQn4tplwJ5
	 SmRShSCVOElsWYqKoMYgeyJLA/3+pZt9CREP2JsVbshtUcjKgW9aUpDvWCP7jDWfCKy0F
	 1k7r7TDVv4VnOIJ7td3MiFdBV5zWDsv+VrZ7t8p6eM9CJtn1jiBAT//3M2fZlke4ekQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=T1eFVrTH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEABF606A6AE;
	Fri, 11 Dec 2026 14:06:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEABF606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=T1eFVrTH
Received: from pengutronix.de (p20030102af17cb000705791b5e148598.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:705:791b:5e14:8598])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 55379202B1B;
	Fri, 11 Dec 2026 15:06:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796997961;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ie3pQSGMSKRo3JjkYr9r+GU+AE+HwtQmke3DPHL1dS8=;
	b=T1eFVrTHtcoa+K6fD+G2UltAJiilMzS6/+zZviV0ktKmBd7ZC3S5CV7H3KbxW/PS09slyp
	DaersG/bZYhV+dY+ceeIue9aP2EDi3L0KAYeaI+eWPPk9YT4SJllC0HFNacN/H5usDSNil
	Kp+JDldzapzAu8GGBLcqdW7m2Xhk9Lx4QcRFAdknU+ScKUBF3TzIpacKgEK9ShQy4sAd3i
	MbkIpO0HFUK6C+oKX8XzfSsgiK0TIZ9Ir9/ALTZX5u44e9gDsgRCBVnNrt6A8C6DmW2Tye
	Bn0ws0jLOEVR9IFTCQvCDkvHUNtkFJ/4JzIMZwgkLI2XCzeTGiOiQOdyj03xzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796997961;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ie3pQSGMSKRo3JjkYr9r+GU+AE+HwtQmke3DPHL1dS8=;
	b=YYnB7uZKKsp0uSdHQTI3dlASuV1hkzwQp1bIiKaR5El6wPF86ccgpKFqFwWah+xyOt9L7i
	cMOCHNty78Ydtk4dUG+ghmhAjE3fDZGh9nw23e3KLONdELqV2nGlchvuvEQTC/iXHtNBSM
	aMZZYfC+kpbAU/1GzItDYDvfAvt3DSJ+4kTu3S3uzJgO4ZE3J4BqA3SV1ijznAWg/RSJZJ
	J0H9hnqHKvnw9GUOihhWxnpKRcgRSRq0k8clITsV2WGrC6QBPoANf9qI0OZlqwOhX49ADx
	08ipEQ3l/lA/LTUF5VL8JEjMT8M/qkf5UIZvSUbsXqvx755dpWFMR3J/0U++Sg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796997961; a=rsa-sha256;
	cv=none;
	b=N5QjtbCqDzTdN7Yu9YHrAhHdtlvaAUAPKjJKY1zwCk+R0FpYMfzt8AfHTmnC2z+DExIQYI
	DWfMVRu3qonppKq8Iaj3zproIULZ34+9dF4vtrjUq5booL6OHuS4EQWtg7hG3wMigi/NXD
	vaXxj4hpRG4RIMZEH5wRyeO8sYVGxkwm+Lu7bZE/xrbxvjuQ45w6xjSe9L5KX0f+Vgp5xC
	jiuVwEoU7sOC566uEEf1aYhovL3B7CnV+FyqT988QE7MyH8osTFdraZkCL25YEBbKFfitF
	00u02nokK01iEXVe3P+xC0ueAgvd0Nu6uVUHNsHn/YQU11j4VOMonERhTjK8qA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Fri, 11 Dec 2026 15:05:48 +0100
Subject: [PATCH can-next v3 2/8] can: gs_usb: gs_usb_get_gs_can(): consider
 network interface not setup until GS_USB_BREQ_MODE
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
Message-Id: <20261211-gs_usb-new-features-v3-2-7aa56a3ee16f@pengutronix.de>
References: <20261211-gs_usb-new-features-v3-0-7aa56a3ee16f@pengutronix.de>
In-Reply-To: <20261211-gs_usb-new-features-v3-0-7aa56a3ee16f@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>
Cc: linux-can@vger.kernel.org, linux-kernel@vger.kernel.org, 
 kernel@pengutronix.de, Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=1970; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=gkLNCIIRy8Iek3qOW2peJOYC6Mi7OoeixP9dzPx/w3U=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsiWYXacrv30usGO79ofNRWW1TYH1dstPpi3YH6h/xmjw
 g3iv/2/d5SyMIhxMciKKbIs/XFCUSDQobT3ZcIkmDmsTCBDGLg4BWAiiy8zMrR9vlSp/vTHsjXf
 4nyDetZcnvwsc/GTSzZTDmy1if44a6sXI8OK6ce/rgxmipEqyPHTDPkxM/k0//sArb+h0+YmsJ5
 aEMQKAA==
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

In a multi channel setup, while the 2nd channel opens, the IN URBs are
already submitted.

If faulty firmware sends URBs for a channel that is not open, these URBs
are detected by the netif_running() check in gs_usb_get_gs_can(). However
there is a race window while opening the 2nd channel, __LINK_STATE_START is
set prior to calling gs_can_open().

Avoid the race window by also checking the CAN device
state (dev->can.state).

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 02a529f8b0f0..a5de7f804fe0 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -746,6 +746,9 @@ gs_usb_get_gs_can(const struct gs_usb *parent,
 	if (!netif_running(netdev))
 		return NULL;
 
+	if (READ_ONCE(dev->can.state) >= CAN_STATE_STOPPED)
+		return NULL;
+
 	return dev;
 }
 
@@ -1211,15 +1214,15 @@ static int gs_can_open(struct net_device *netdev)
 	}
 
 	/* finally start device */
-	dev->can.state = CAN_STATE_ERROR_ACTIVE;
 	dm.flags = cpu_to_le32(flags);
+	WRITE_ONCE(dev->can.state, CAN_STATE_ERROR_ACTIVE);
 	rc = usb_control_msg_send(dev->udev, 0, GS_USB_BREQ_MODE,
 				  USB_DIR_OUT | USB_TYPE_VENDOR | USB_RECIP_INTERFACE,
 				  dev->channel, 0, &dm, sizeof(dm), 1000,
 				  GFP_KERNEL);
 	if (rc) {
+		WRITE_ONCE(dev->can.state, CAN_STATE_STOPPED);
 		netdev_err(netdev, "Couldn't start device (err=%d)\n", rc);
-		dev->can.state = CAN_STATE_STOPPED;
 
 		goto out_usb_kill_anchored_urbs;
 	}
@@ -1306,7 +1309,7 @@ static int gs_can_close(struct net_device *netdev)
 	usb_kill_anchored_urbs(&dev->tx_submitted);
 	atomic_set(&dev->active_tx_urbs, 0);
 
-	dev->can.state = CAN_STATE_STOPPED;
+	WRITE_ONCE(dev->can.state, CAN_STATE_STOPPED);
 
 	/* reset the device */
 	gs_cmd_reset(dev);

-- 
2.53.0


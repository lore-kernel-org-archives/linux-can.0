Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796760819;
	b=b9jhELHr2t8Dc9NYjBwzinAGJF5tDJxy52O5U409goJNj8vhepYiKrHOVHlTbyLllvVV
	 NXYrCT41MGvV89wT7ssXl5GhkkUxYLpt6SrE9ytjA8HN8Nlohq5lKyDU//hW0YQXEWyXH
	 kutZswP4jsPgHRD7Ek67dcBZwYTiJiDIxjV8CZvCBk8zZwhkigjHzeeNddQ+7G4dveBJ/
	 9h482Gx865KiDNaQKN4uZr6jJSKamsuC9dzc+/qVuOQy1wLYWPC6FPzbBm+zMuK/c8YUB
	 37RAHBQzKFjL3Pa3e2Bjx289usckvJv7u4Yx7w3v5ZarQ5ZvyoCFXlxZtv8BFDOB3+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760819;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ySN4sh0RwXzriZIIYjg4q8LQckqbUmScDsj45zyghug=;
	b=GTdPo7jCEyoJlr+JmfPRONOt6EnMtqYXl+azKLXF0IF3DJbBDVR5u3EsC1TnV6JrWaCn
	 Wp2Ocnq9U+fr8dmMFiGKvwqCIasmNx0rVv9oZ7Sk0PTiDaDEPShv1dEktJjaijH1yjbMX
	 FLEhEQ4KyTEwElJgRb+UQpgzIBDVRCdZxaivLbKvlWziq0iT+roMTV9Gx/fL07yplME6Q
	 AZ6bNOVLki8naVRxwMeX3yNL3IJf1r/MTD7EAlUkMzQNzmQ9M1Fjpm5M1TEpBprujLhSU
	 mjqC+Hy83lU3akPLUIwusprwI2G/p/Lrv0Rp+yIe8S4YrTUUwrFvOrzUTdoWmgeN3Tw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=RAjbj6y4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F90D606A680;
	Tue,  8 Dec 2026 20:13:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F90D606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=RAjbj6y4
Received: from pengutronix.de (p20030102af17cb00a0c5f6d9cd7f933d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:a0c5:f6d9:cd7f:933d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 4E752200207;
	Tue, 08 Dec 2026 21:13:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796760813;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ySN4sh0RwXzriZIIYjg4q8LQckqbUmScDsj45zyghug=;
	b=RAjbj6y4bUoTFPJ/uMFwHT8EC2Jt5yAZT+fODXjr77RDohHq3f2lU6KjsBTg+7MNKaBxlj
	GJVK7QL4pYGay2JNAR2lJfNFIdf+rZSErHCayfFXkimScUQwjDztjqEIxFX77ZBGTRKlWP
	Pyb152J3hAXRQT+sU8vpjzVi4knXNhOFFCmKoYIeWThQkJZrV07+cnswnbrH4DsSJ83BLX
	VEJ+GduWmjwW+bhrWJ2xKSlRswOLngqzwwpdlQLXfaEhu7uZO08FjPS+0vrL6MMMQDcqZd
	43GsG+I5aNrzVw+9opZchZk+L8DWUUyIt7+xInmDXqci8Oer6Fv+b8NtVa7pAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796760813;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ySN4sh0RwXzriZIIYjg4q8LQckqbUmScDsj45zyghug=;
	b=IqJwrZjkGRPYgOtFIRUpjvEq+oyaNLOpNpCwwoaVCl9ZrbEIeTq6/8sCRVSv8TI8OSDkyP
	pK05GX4yqsLC8PN02H7WhmHgw1w05y85RsUirYTqUc4wSClQhXvD1izJ+kZHMd689CG+N5
	40iqPtLyi9cLfUGUYEpqWygTBlMYlvptNV7TCTASPQxvJDH3Gms78jzvA9L5VPbXlsICqs
	L8L6WoJwteQLcUSMR5mdiY6Rdgf3WRau/GDFRqAmmLZFhzTLePQ5oWFvzyHvQQXCJilDG5
	+Uw2UYGvAfNpxXW+JBqa8jkAGjb8ar2ee7ZkQn0FX+bk3vqm9EnEzOX3oA6L2w==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796760813; a=rsa-sha256;
	cv=none;
	b=f/Y7ELuhnyvRejrmqbZ932qPiHwszxPLDGG5EUwqIp/wI8171XZm5QvIWsEEXNkyqtBG3s
	OJaSjTvKwT+rsxXGtDoiU1Z8KHRt/qQqiKU/zZbOyVAAbhn05iUmGIuAyORkQsixRHnYtd
	e5tz7uvWgDYqwO7EgR+IWU23AMRI3TD/ylk6ODdxr902QoHB6B6fl6iCuk0K2F7z5yjrV2
	ZjS6HD1U5TUvSMrlpKSja2BTLFIe1lnF3KHrQe27Ior5Tx71mbzp1wb+1SQlXL0Cs7tW0K
	7763+7ClOhXgtnuX9CMIdUBqzV7AM9VqOQuBRE8VMggwZl3RKpTm4aE7h3/Yew==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 08 Dec 2026 21:13:04 +0100
Subject: [PATCH can-next v2 5/7] can: gs_usb: gs_make_candev(): sort
 evaluation of device features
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261208-gs_usb-cleanups-and-fixes-v2-5-6425fe68619b@pengutronix.de>
References: <20261208-gs_usb-cleanups-and-fixes-v2-0-6425fe68619b@pengutronix.de>
In-Reply-To: <20261208-gs_usb-cleanups-and-fixes-v2-0-6425fe68619b@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=4012; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=UDIHrqplzTfOudVZ7jRtUlo3EfLGAE6WYRhPCUcFwpw=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsiWSLltd92ynzfqwax/U7dsDeY37k5euo6xVO9DxNod6
 X/u2EvP6ihlYRDjYpAVU2RZ+uOEokCgQ2nvy4RJMHNYmUCGMHBxCsBElnsz/LN1XFX6WINxReKt
 mNhwi+fs3FG5m65+vbph6l3n8/1nVVoYGZ4kNn0sWtyhanqL1ZL7msYtpm6VSY/5jFxtb7xzZs4
 QZgYA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

To simplify maintenance and improve readability, sort the evaluation of the
device features by the value of each feature.

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 54 +++++++++++++++++++++++---------------------
 1 file changed, 28 insertions(+), 26 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index e995c789042c..276ca56f9221 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -1523,6 +1523,8 @@ static struct gs_can *gs_make_candev(unsigned int channel,
 
 	feature = le32_to_cpu(bt_const.feature);
 	dev->feature = FIELD_GET(GS_CAN_FEATURE_MASK, feature);
+
+	/* keep sorted by GS_CAN_FEATURE */
 	if (feature & GS_CAN_FEATURE_LISTEN_ONLY)
 		dev->can.ctrlmode_supported |= CAN_CTRLMODE_LISTENONLY;
 
@@ -1535,6 +1537,11 @@ static struct gs_can *gs_make_candev(unsigned int channel,
 	if (feature & GS_CAN_FEATURE_ONE_SHOT)
 		dev->can.ctrlmode_supported |= CAN_CTRLMODE_ONE_SHOT;
 
+	/* GS_CAN_FEATURE_IDENTIFY is only supported for sw_version > 1 */
+	if (!(le32_to_cpu(dconf->sw_version) > 1 &&
+	      feature & GS_CAN_FEATURE_IDENTIFY))
+		dev->feature &= ~GS_CAN_FEATURE_IDENTIFY;
+
 	if (feature & GS_CAN_FEATURE_FD) {
 		dev->can.ctrlmode_supported |= CAN_CTRLMODE_FD;
 		/* The data bit timing will be overwritten, if
@@ -1543,27 +1550,6 @@ static struct gs_can *gs_make_candev(unsigned int channel,
 		dev->can.fd.data_bittiming_const = &dev->bt_const;
 	}
 
-	if (feature & GS_CAN_FEATURE_TERMINATION) {
-		rc = gs_usb_get_termination(netdev, &dev->can.termination);
-		if (rc) {
-			dev->feature &= ~GS_CAN_FEATURE_TERMINATION;
-
-			dev_info(&intf->dev,
-				 "Disabling termination support for channel %d (%pe)\n",
-				 channel, ERR_PTR(rc));
-		} else {
-			dev->can.termination_const = gs_usb_termination_const;
-			dev->can.termination_const_cnt = ARRAY_SIZE(gs_usb_termination_const);
-			dev->can.do_set_termination = gs_usb_set_termination;
-		}
-	}
-
-	if (feature & GS_CAN_FEATURE_BERR_REPORTING)
-		dev->can.ctrlmode_supported |= CAN_CTRLMODE_BERR_REPORTING;
-
-	if (feature & GS_CAN_FEATURE_GET_STATE)
-		dev->can.do_get_berr_counter = gs_usb_can_get_berr_counter;
-
 	/* The CANtact Pro from LinkLayer Labs is based on the
 	 * LPC54616 µC, which is affected by the NXP LPC USB transfer
 	 * erratum. However, the current firmware (version 2) doesn't
@@ -1587,11 +1573,6 @@ static struct gs_can *gs_make_candev(unsigned int channel,
 		dev->feature |= GS_CAN_FEATURE_REQ_USB_QUIRK_LPC546XX |
 			GS_CAN_FEATURE_QUIRK_BREQ_CANTACT_PRO;
 
-	/* GS_CAN_FEATURE_IDENTIFY is only supported for sw_version > 1 */
-	if (!(le32_to_cpu(dconf->sw_version) > 1 &&
-	      feature & GS_CAN_FEATURE_IDENTIFY))
-		dev->feature &= ~GS_CAN_FEATURE_IDENTIFY;
-
 	/* fetch extended bit timing constants if device has feature
 	 * GS_CAN_FEATURE_FD and GS_CAN_FEATURE_BT_CONST_EXT
 	 */
@@ -1625,6 +1606,27 @@ static struct gs_can *gs_make_candev(unsigned int channel,
 		dev->can.fd.data_bittiming_const = &dev->data_bt_const;
 	}
 
+	if (feature & GS_CAN_FEATURE_TERMINATION) {
+		rc = gs_usb_get_termination(netdev, &dev->can.termination);
+		if (rc) {
+			dev->feature &= ~GS_CAN_FEATURE_TERMINATION;
+
+			dev_info(&intf->dev,
+				 "Disabling termination support for channel %d (%pe)\n",
+				 channel, ERR_PTR(rc));
+		} else {
+			dev->can.termination_const = gs_usb_termination_const;
+			dev->can.termination_const_cnt = ARRAY_SIZE(gs_usb_termination_const);
+			dev->can.do_set_termination = gs_usb_set_termination;
+		}
+	}
+
+	if (feature & GS_CAN_FEATURE_BERR_REPORTING)
+		dev->can.ctrlmode_supported |= CAN_CTRLMODE_BERR_REPORTING;
+
+	if (feature & GS_CAN_FEATURE_GET_STATE)
+		dev->can.do_get_berr_counter = gs_usb_can_get_berr_counter;
+
 	rc = can_rx_offload_add_manual(netdev, &dev->offload, GS_NAPI_WEIGHT);
 	if (rc)
 		goto out_free_candev;

-- 
2.53.0


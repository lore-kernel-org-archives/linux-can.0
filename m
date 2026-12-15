Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797335613;
	b=3z7Gm+QGQ3d8/d1M0+h5WqF2VhenXkCS6yLAT7IYjQW/PgjdDBGonWAx54ZkWckViE7Q
	 unc7RQMWiWLd8bpD8pBxPV+yOg3Ds7/0LCLaj5YcdmMUM9iYZaZLdemmjU1NzHjqOecTH
	 n4unO8Hjsr3cJoNbgEyerjod1sfG26Rsx597phzfifAbt7SbZRXNzX8S0/ESZiaKsKbK4
	 +i6y0K+uckPfNENWsCUNJlfoVFcYqaKV4MmL56BFKI5up7Yd4KUEPsFH+DR0bqALhToYq
	 MI71huqk2iSdp0amuVMT9q4/8qMj6KUiKJxFldXeAqWtJpay/BQjPx0VxsyqZ6QuRwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335613;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=jK7Kpr/bFXaVJXmgDR8O5Z5SgiGwgfHyjiforqpiZ7Y=;
	b=e548S6/+Qhwy4Dmc+RC8+h7hhoVbwK3ok6M0P27yRr5DvFcS9nHknkhMlYIr1uwaxcXP
	 YYgMx/0JJfZ8q6gLE1sTDOUxCnKl6BL66ZhTrlFwuMzvFpBU/DZbEErfE/l4Nbqxz1rZT
	 Wh9pMsiphXjW5HMUEyfTPaVfkjtOXuWjmbKkaEeffhuJYeUTGHWoape3XknL+yubpzvbU
	 rtAKn/RuGk0aPFN+SPQIEVhIg5Mbu9Vbh7nRanVDv0xev5pGOFOBM3ZPP4xtut6EoOj+9
	 U7mzXpzhcZY5oLlJWAHsRaUUi9oSn3Hv7sWUBN9WRD/9c8Z55J0ibPcNUFE2KmuIkqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=g7KUXrcl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36776606A685;
	Tue, 15 Dec 2026 11:53:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36776606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=g7KUXrcl
Received: from pengutronix.de (p20030102af17cb000aa232f5763dc5d2.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:aa2:32f5:763d:c5d2])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 8AC23205C99;
	Tue, 15 Dec 2026 12:53:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797335606;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jK7Kpr/bFXaVJXmgDR8O5Z5SgiGwgfHyjiforqpiZ7Y=;
	b=g7KUXrcl/KbvPxYIigK2lMuKs4avaTJeqs6VSwtNzLR2O/EjhYruO8TWPICecivZ5PNYc+
	fGTFFVaO0GZPOlz8BXQhk6GyfjcE5WlnVM08/NZAwY2R4G2xRcCo0gSrkPCnyTqKoOXT+U
	ku4EXwqrLXersSw03L8yMl76BG0rAt3KfArABK55MB5YKr85/1t56zNldmrgqN5un+/+Iy
	3+eq9cRAYDrjO/somX0BWR6ZKTR64KL3VY8GI2yr/9OqRKW9vkUP7Hsf6zVU1CMmh7dlr/
	YoRVdCJ5kKMr56cFGhDFZaPJqFr5vzad7YvDbWGog+DA1M3Vnia6L4ICIyQEIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797335606;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jK7Kpr/bFXaVJXmgDR8O5Z5SgiGwgfHyjiforqpiZ7Y=;
	b=YoWzJvT3z31jkHXSDTJN7oKgSEFzTs1Jxq4MduBfPZuH1fb4LPpeszcNoWzto+sybfZxAA
	oiOzxMxMM/oh5Nhb+NXFx5Px7eH2XZ8LWvxwXn2/ck+LPdDSIhEv47/Q7NdJCZ1UJxb/ja
	UA9gELXbPHA0DJUDGcpIh/+DfXgvnXMfhj46OoWcIjXtPKCb91QsRgP8fUWz95d+aLA7qK
	VPIv5v/Ff4MU9/j8rsl4w1yiuFgZ6KDLb9M5hm0ZAXUDCXInBGLAJ6VimLYW4RevNTa9r6
	MSfn+0csmu9/RhhItrriuz5i87BITxQRVIA6avRyqISXNDRqCJCqGkqtoXNDBQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797335606; a=rsa-sha256;
	cv=none;
	b=NDMx6MoRNNNG66BWBiK9sMcMdnbJUREeJRxrkxKyrGOWVmhquat5q7ZHL3NcliKMv6+fnY
	Wtf3gVLJGmXBS22IqpEiwdCrw68eKg8veNJIXwRo1lzq7fUCh4E/JBSg456GYkQF+xxH4k
	8NZ8l4GaI+6q1ODyzrefzSCowc8TQVfhhoz46eLj3Z5/ktWZMevBhwy2GAqVKATtxXu2F7
	cAMCegiBjPUsAolMfMcLscbtQBu69bQJsFg3HVZkSL55vBiYoOxkag/szCsv1NOLiVCsFU
	Hc6rkqHqSb6YB3PLAcm87d/6XltMf/Lg1kl+jIjVEGUhCn7W+/W1cHC9daprXw==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 13/15] can: gs_usb: gs_make_candev(): sort evaluation of device features
Date: Tue, 15 Dec 2026 12:49:44 +0100
Message-ID: <20261215115321.429216-14-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215115321.429216-1-mkl@pengutronix.de>
References: <20261215115321.429216-1-mkl@pengutronix.de>
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf8
Content-Transfer-Encoding: 8bit

To simplify maintenance and improve readability, sort the evaluation of the
device features by the value of each feature.

Link: https://patch.msgid.link/20261215-gs_usb-cleanups-and-fixes-v3-5-a090c9774d84@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 54 +++++++++++++++++++-----------------
 1 file changed, 28 insertions(+), 26 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 1bff119e0ec6..d7ddf84dc3bf 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -1515,6 +1515,8 @@ static struct gs_can *gs_make_candev(unsigned int channel,
 
 	feature = le32_to_cpu(bt_const.feature);
 	dev->feature = FIELD_GET(GS_CAN_FEATURE_MASK, feature);
+
+	/* keep sorted by GS_CAN_FEATURE */
 	if (feature & GS_CAN_FEATURE_LISTEN_ONLY)
 		dev->can.ctrlmode_supported |= CAN_CTRLMODE_LISTENONLY;
 
@@ -1527,6 +1529,11 @@ static struct gs_can *gs_make_candev(unsigned int channel,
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
@@ -1535,27 +1542,6 @@ static struct gs_can *gs_make_candev(unsigned int channel,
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
@@ -1579,11 +1565,6 @@ static struct gs_can *gs_make_candev(unsigned int channel,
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
@@ -1617,6 +1598,27 @@ static struct gs_can *gs_make_candev(unsigned int channel,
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


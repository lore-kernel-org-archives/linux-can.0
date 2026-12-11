Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797007268;
	b=C4B9aGtcBWgegOL0CUYZJGlLc5iyTbPhV94hwxLN6b5GXUt37f07ZnKrVwSeggB3KY5n
	 EEHykHrUS5OCjC/myzgdB1GvUD5JDN3CkRF/Xnb/09bFlIZiVOhjxXOv//w7FRcRsXLQq
	 js758WRKnHcHJrPP8+ussLE4fhTYYe5goUMdZNvKHh1/f2UgNU27eRASpGfDLIhnDbCYG
	 3TZbPrhBEpqHQXxSqDclRhX8jArB+L75k9ovgZhuyO6Z/KB74xI8ff4LaKmUDcbIWm1Jo
	 7AxAvXr0Rji0GeAXbdFPiZgmMEpj9XdSSOqYcOzU2AjG6EjdQApps4poV16aja6ifRQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007268;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=dfY/t94XyVS65NoaDjOo+dvuv7y5AK9Imo3NLYLhhmQ=;
	b=hoG0Zxe++/4NrNnPYUQkhnoKzaJbAE2gaiGzp1NkHmo3x00LD4RGmoAcgBrEeoziqx4I
	 Uru0teSGon0HqjTqHhWJVdiAF3Uz0e6kBSfkzaUEYiyLSfmEzBqEyp5upHNQHOkNHbBsc
	 5EzSADiVFXXQeLhhYyX4mfROWV5jAi2ptQZ7JPH+o/vxKiigy8nDGxvaYwIwVCVAPAEqI
	 aAKmP/gbH3FvTdpz0+dCaIKvBPlig5H8IiRMFU2XJQeJqM65vOCZSVtP7aUBCsV3jeI6Y
	 vWSlXciqz0MhZMkCUdz8eWO6F8n0QAygAaznBHdFL2YZTjuh/vkaJ4PGsc7uDtQzrGw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=U81IztYT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D367606A31D;
	Fri, 11 Dec 2026 16:41:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D367606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=U81IztYT
Received: from pengutronix.de (p20030102af17cb000705791b5e148598.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:705:791b:5e14:8598])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 4C63F20295A;
	Fri, 11 Dec 2026 17:41:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797007261;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dfY/t94XyVS65NoaDjOo+dvuv7y5AK9Imo3NLYLhhmQ=;
	b=U81IztYTwpi92yDg70b5+FjkNZ7znw/1L7lS6gUACs7kcRVSQFjSnXshpAjISUJjzeIW3x
	X96AlC9b2/73Ps4cF7YuMow1pNSfNiPoVJMTnIGM6Lf3GnOqrX2RJM8vuolKnWCQ+DWnkz
	kNJyaKliZEqHACMWvQ/+XQWahIp7UjkPSwNMhb5Ms3/JzsNm3g/gQwy+CEryluo4cV8USV
	N+6I0rl7BJaZ633bmNKY7oHKCRxnt40QFdMzKQfB32PWCbFMYtOk2/WBtOJxKls4U86G81
	0ZCDnF+DV4oSaOc+chkhIQoQZXqJLi71bKV3bJXFpJtj0s0UWQO6fcO4jmQpFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797007261;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=dfY/t94XyVS65NoaDjOo+dvuv7y5AK9Imo3NLYLhhmQ=;
	b=SjjFALxLVSBqAwtIGEYX0nL3Cr2rBf4J4gD1XlDYQSkJt5KfoZz/NJjfT52hYB1fOYe3Yn
	ZKFTAJI3BVWFPDnIahkCYjSy8SZFcVwcM6FonsanVgFg0UmJvoitALFXe/C7jxWh3VOVnl
	zwwT2L1EnjXOUnolse0Tq0J9nwRZYDPRwmXHpucTKBN21m+ZKUVVzlPX6quMsaV0Vgqtux
	QwYWzamufo6AhlS4QHUaS3IkQGZ8XWuZYjxzBJTwnJgHqRjPDXEQP8E19Chi8iY1rKl8+S
	ql1hUtV/l+JLTk4mHybg/9TFtp/SASiBR3UTxVsLz80stAFGDQqaHLvh07eDhg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797007261; a=rsa-sha256;
	cv=none;
	b=U3utO3GnuOIFCWBe/AXgJyqxXMxGlXQPR53ygcLZuObgbJPJJnwHKhUe4KoMt2zkq6y3Cs
	ofILC52bzW6RI5vhQbkGyJXWkSVYXX/FDQ4DUgNT9fNbGlqogBy1yQZMQOK9LYe6dsOpC4
	sutpR9iapQhY0QtDzo4WaXdjFSosbXP3v/4xlkITErhxO+xu8xDZ5ZJlxYE1sUhm5D1KiH
	qTHoBomlY1pb8slKaGsHKuIJ69+9eKcDRWNdu9bla25XfMWOz5INIJX7eeKd7nFymbwJjE
	4pr0WE82N1I69xCXIRxMa8ElSvaNXSEwzTc2NMBmk/vPTOfVFPVBTuNVN/uYvg==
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
Date: Fri, 11 Dec 2026 17:36:43 +0100
Message-ID: <20261211164003.4117333-14-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211164003.4117333-1-mkl@pengutronix.de>
References: <20261211164003.4117333-1-mkl@pengutronix.de>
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

Link: https://patch.msgid.link/20261208-gs_usb-cleanups-and-fixes-v2-5-6425fe68619b@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 54 +++++++++++++++++++-----------------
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


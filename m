Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797333480;
	b=oZzarijaDEHXyweECMSmoLQTDrDhnvULkbVFTq1gXqan0LT6osP+JhpUBeGeQc6OeOps
	 bsjmPPQCTQVt54fdAU0v3eiBJ9EH79Hh9qNpX/CspvSWaikM6+eHm2jUJ0POrysisseuZ
	 w6Ls4zBqv+a9/287YIRtmjHD89j9bb5rUWlhQFzVIGchyf01bqjBH9EkoCR4BV2EYcuvl
	 ENhH5i+GaYOG7Pryh2YAkSYYEGLr1kGGuISBAReBI2iIC0Fi0BdgPe0AyQn8b/luesmIk
	 Mt1HEUTLbuGBr0+0HNg5jt1R4Ch9b7aUG8CxEpgGGOuwao9DCpN5ZltguPbIMGLcxKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333480;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=MgSL4vF/G6v4deZ4T4wc4WIWyUGxsL5QD1y6doEFAs4=;
	b=F1sIX0iUgeLVpmHfRkH4ul+AN67i3nv8ZO6RHEpossbzL9aqvxH+UKQyxwY5spWkYmFG
	 c39gQH8cNLOe2ILeaC/jdY0NsnwdC6aakb+/RIb7uKKWHOoByrbJxgUyH8aCHHOiMUnnn
	 gDT3V1jCUbe4rNoIG9GZyCdhUDGz/IvpTC8OdVXykdSLq/b+27A24t/Or9kELGtvWwnjZ
	 Uoev8h6hjHdsEi0dl4LEv7X7PRcgqhksPAB/il8ciaeKro7nQg59beo8DpdTsEs6xhG9N
	 MLHuhFGctzGk9knEiBRygQI1wvZLJ+mKyZkg539A9nqi/AOTuZPYbLWVcYMxT9Tmu7w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=BZ5gTL7i;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78234606A689;
	Tue, 15 Dec 2026 11:17:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78234606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=BZ5gTL7i
Received: from pengutronix.de (p20030102af17cb000aa232f5763dc5d2.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:aa2:32f5:763d:c5d2])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 72D68205A9A;
	Tue, 15 Dec 2026 12:17:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797333476;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MgSL4vF/G6v4deZ4T4wc4WIWyUGxsL5QD1y6doEFAs4=;
	b=BZ5gTL7ivPfY3BG4Ng+GNvW7NMlh8jEF6fOGepAGfbv+ilFZCDr7EBbm+ZM4mbIGi/qwh8
	UHHL93llimKXeBeBqYk81Is5hDx6gpYEtR7bIGRiALqGaAaiuPmlj0jICaMwwx9OSDQ8YW
	IBpKPhtJHC4JzEq7RQHoC4TxYnkFAZ+kxOoVDkJKatabL9TwLlLLlUuDcm5mwS4r2DUjtm
	s1kq3FhhTiGuuZV/6zmHPyBV3poWTraIakqEcmwmIv5NaMkgI7hvSxJElyLN8x/xjyDJMj
	8gUARPIqtI8redvqkIv99nkG3N+ffxcEpOBeW8PEqRUHRxdkArUFxJ8JAeXMfQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797333476;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MgSL4vF/G6v4deZ4T4wc4WIWyUGxsL5QD1y6doEFAs4=;
	b=eaKpaGIPypZ5tHxQEyf5J5l/eGf49t2sFfYLV1uGzmD4Mo/DjFNOr9VvNzM3awH9DKED2E
	DNOZU8U3ZHxdJ79Wl4BeW2gVUeRe3ICiazidoELcLV7lbrJPwBtSQ+gIGI4ObdRZkCZBPq
	r5GIRmszLu6aITzckIBSPYYujxcANUxdxK+BtnTnZqk8OvDpfB23yfvMQt8QCC8pxv8dqp
	Op6SNGRJ115MwagYOVih61mPWmBu3XgXT33YpwagdVaKO60iEyOki9H24cTYCmNFZRV0sr
	lEPM5+UZW7LO2iVLJZ1eivPxMLAoVUlK3q5UTSktxP4E36sAdOmXhksuJIqJ+w==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797333476; a=rsa-sha256;
	cv=none;
	b=BYlZ5GhatIl0Fh0BoY1koDoO9KG78YsX3jR/iVGzCEyJnSSWpli0pN8Dd8r4AFf3RLINrs
	1VBKGA39Drj2e3qUEhBaVfmpiZsT4T9UFqmbUNhO91Nk+TlRPKYNzDYNuwA9TuCm/ZPSdq
	N1DEV91TCSLDW2hGg1iPKwh0JklmnSmHKLa8UdwKaDOGDIe3UN6DsV6ckR6rysud1MplRo
	bFcmer0j+pn4i9CH4WmOSqNjn9nfQPlFL3Q3F8bcgt+SYffuzkolG2LCcrfsogpHdwQYm1
	hXSB+ivoZ/xaeptFRYvtNLplywqmKnbOI9nUvrMqlgpU4z0G48Ubo0INz+Qa9g==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 15 Dec 2026 12:17:43 +0100
Subject: [PATCH can-next v3 5/7] can: gs_usb: gs_make_candev(): sort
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
Message-Id: <20261215-gs_usb-cleanups-and-fixes-v3-5-a090c9774d84@pengutronix.de>
References: <20261215-gs_usb-cleanups-and-fixes-v3-0-a090c9774d84@pengutronix.de>
In-Reply-To: <20261215-gs_usb-cleanups-and-fixes-v3-0-a090c9774d84@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=4012; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=Zbn+o64YrHaC214BVA+oRXYyhXueQFSfJJUkN6BdiVo=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYshWVLx/eerO+bEiXQdO2k2dtiqUfWmU6U35uycZLTyC7
 vqur08q6yhlYRDjYpAVU2RZ+uOEokCgQ2nvy4RJMHNYmUCGMHBxCsBEvDgZ/kf859c+2pLnrzHl
 Ssy0bcoHpOf5rC64Lsxv7ih1bU4070SG/76/zky96mPXmvL00M7MaTyW5/ZsnH73ph3fW4eEp7Y
 uEcwA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

To simplify maintenance and improve readability, sort the evaluation of the
device features by the value of each feature.

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 54 +++++++++++++++++++++++---------------------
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


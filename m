Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796765518;
	b=YWvjKvjguHcQ69Luk6y3HbeqS4iyxFCA+mPlJfKvG51zX1ANf0UtUo7z4sC6puGnlHeY
	 HXgm+F1PAgOCcrXel0oJ/pAmoqIBOVW9t74ZW7B4dh6P06BeQ6SVmQ+WuWUvd3LWXFrC6
	 Abi1frdQOmgz674EXwyqj5o4zQ1CfY6aBQu8T254fZPv7bQM2ai7U2ToCWnmsTl+2/FYc
	 FTCgwqq5fNfyzgkg9EQI0LHMn7GuV6WxQwMUL9Fk43oKg/o/pjCXI+eZwQUPM2f/woExh
	 UTOEEcotHZar5TxVYNmziGgnNTVHg6ogsKXIQbJ4CEr9k5LQbNsxZL0uWiMTapPTS5A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765518;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=KSf+mSlfP2eip4ro6FzM9OYC+hq1+R/Y7SsmbCOM0fI=;
	b=J7cKjYZQujrl2SoZmtnHXKnykgVAPb2P7kcSNaQpRC1tJC6b/mEwSZ3aNehg4Zxh8K/a
	 QH7cQ9LwaqLVVBqhiNffQrI1kTt8rwEfRKZl16yrf36o3PBaEeNSX/rHKH2HMTB4BM0LO
	 7RRqxKy3wiP0njyZPhtyKrbN/hGhBI5ep2/N7+FbcTx+DJFEoBOAo0OxwVc2zKBL5zj84
	 qi9Q2Szk+9AMoRVCpeUYHj5tMRoVGm7u+nYirqcN6RbluygxPMBVBcXt4eAADqiupQJhw
	 pTGyX70PV5W4t0JPg5mmN47KswJJLwkmX5qR2Q2s9YWgYeNi6Sdtxtn+we2sUnXfZVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=a51Rusgf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CD25606A32D;
	Tue,  8 Dec 2026 21:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CD25606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=a51Rusgf
Received: from pengutronix.de (p20030102af17cb00a0c5f6d9cd7f933d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:a0c5:f6d9:cd7f:933d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 4A2D120013F;
	Tue, 08 Dec 2026 22:31:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796765512;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KSf+mSlfP2eip4ro6FzM9OYC+hq1+R/Y7SsmbCOM0fI=;
	b=a51Rusgf4Lsop2VevPEXR8IZQjxpBYTB2AjlbCaFmBUYZ7bDVSmGALWH2n5WsREnuP/IbI
	DZqgkab6ONrEPdzXSjiX01ISd7kqKmDO1vSSm8APNMLxAvE7IzxevOfGMZrF5nEbkSXDYU
	+DLZdNcCmoeuGZmobL8l4QPs/1VLnAvePI2oTbqeQeUxtCbq9Wdkwk/DSpRBlELrf6wUSO
	cQr+XFc5wJe0kLdSNfn84tOYVfJpND13UU0nvsUM1aiFHrm/S42xJs8pZEKIUc2o0mSaOv
	qtRCnJtmv81fIlutk41ksoWvauyuw8fO2iExhvTA7nCpvHF9lrdnRDTLwFpCQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796765512;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KSf+mSlfP2eip4ro6FzM9OYC+hq1+R/Y7SsmbCOM0fI=;
	b=O02FBMOez21a5UM2rjIs3qJ2lUshtUq9kmIAwVbbsFepnvTlp2rlebYtw2oKEOeI9kYl0f
	HjZAlv2X55o7PILKYpeT736bSswu8UDptnDKZldVGEoaO7RzWM0oJc+ggUUZZYWsOW9zS+
	TKZSMgX65y6Ts70ZELfh3KQObdadAvSRZgiI9t6DaAps+RHxX2yK6srFOMhxOFjRZKOISk
	z9sQt1b1QA2vwP3JS/LjqSou+wlfAZS6mq2rl9U1Ku7Y6y7/vM+iQM3aH9CbOJMsXR3bTa
	6WJstV5D3JVxlHoSjz9onnTMgyIyQST3pptY5pz66uPLH6FqL+PXMusUayD5iQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796765512; a=rsa-sha256;
	cv=none;
	b=EOySVx9xU32NnSjKbqPYvn3Vl1IaIF6j+lM0JrNps6XjYoE3VlR/SdCNnREwJV6fvhHUBZ
	HipcGObJQ9GByMl1+hkA5LE7oMl19f+qjYH67XyYm4XtGYd/eYIgycpribTn39uCpieDMu
	C8apN0R6VufsTBGkVFXvKCiKhTy1EJ9xKBThgXlZagCsjSlEBet70XUoiJGEjh2EReOQy6
	rPQamd9SCcQrDvmxGn3y+sUCYvZDYJoA/+B4fybrb70+qtWhorUe9GY+0V3KrxcApNN4RB
	ZGMBl70zIMDMP5tgxliU76QbkvDUzGlLvueMgP00LZGehI3f8cymW9zOXDsm3w==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 08 Dec 2026 22:31:32 +0100
Subject: [PATCH can-next v2 2/7] can: gs_usb: gs_update_state(): convert
 CAN state handling to can_change_state()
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
Message-Id: <20261208-gs_usb-new-features-v2-2-11a4a1c62dc1@pengutronix.de>
References: <20261208-gs_usb-new-features-v2-0-11a4a1c62dc1@pengutronix.de>
In-Reply-To: <20261208-gs_usb-new-features-v2-0-11a4a1c62dc1@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>
Cc: linux-can@vger.kernel.org, linux-kernel@vger.kernel.org, 
 kernel@pengutronix.de, Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=7622; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=POdWxcTuhzv4uvfUYeZAg4r1y8oObWkVwC9tba7e3Xk=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsiWKLcoPHfyUlZnb3C5wX3ejpqLr39oCDPNNNV51+Vi+
 rJP5XxJRykLgxgXg6yYIsvSHycUBQIdSntfJkyCmcPKBDKEgYtTACYyMYjhF/PuGPEPXrsqJk7N
 sZ5rYhH2pb6kQCrXK/z10Ym6OsavVjL8z2Dnn+Sjx6S+/bxN/nb3Y94bHwRkMic9q92+/2bwQXs
 hZgA=
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

The gs_usb compatible firmware signals CAN state changes via CAN error
frames to the host. As the kernel tracks the state of the CAN device, the
driver has to parse the CAN state from these CAN error frames.

Since the driver has been written, the can_change_state() helper was
introduced to the kernel, in order to send more uniform CAN state error
frames to the user space. Convert the driver to make use of the
can_change_state() helper.

Implement gs_usb_state_get_by_hf() to figure TX and RX state by parsing the
received struct gs_host_frame.

If the CAN error counters are not 0, some firmware repeatedly send CAN
state error frames, even if the CAN state does not change. Implement
gs_usb_should_handle_can_error() to drop these, but keep other CAN error
frames.

Update gs_update_state() to make use of can_change_state(), clear all CAN
state information from the CAN frame (which will be send to user space) and
let can_change_state() populate it consistently from the previously parsed
CAN TX and RX state information.

Some firmware does automatically CAN bus off recovery, without signaling
this via CAN_ERR_RESTARTED. If the CAN state changes from Bus Off to Error
Active, Warning or Passive, treat this also as a restart of the CAN
controller.

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 149 ++++++++++++++++++++++++++++++++++++-------
 1 file changed, 125 insertions(+), 24 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 02a529f8b0f0..242de037f39e 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -508,29 +508,47 @@ static void gs_usb_timestamp_stop(struct gs_usb *parent)
 	cancel_delayed_work_sync(&parent->timestamp);
 }
 
-static void gs_update_state(struct gs_can *dev, const struct gs_host_frame *hf)
+static void gs_update_state(struct gs_can *dev, const struct gs_host_frame *hf,
+			    struct can_frame *cf, enum can_state tx_state,
+			    enum can_state rx_state)
 {
-	struct can_device_stats *can_stats = &dev->can.can_stats;
+	const enum can_state new_state = max(rx_state, tx_state);
 
-	if (hf->can_id & cpu_to_le32(CAN_ERR_RESTARTED)) {
-		dev->can.state = CAN_STATE_ERROR_ACTIVE;
-		can_stats->restarts++;
-	} else if (hf->can_id & cpu_to_le32(CAN_ERR_BUSOFF)) {
-		dev->can.state = CAN_STATE_BUS_OFF;
-		can_stats->bus_off++;
-	} else if (hf->can_id & cpu_to_le32(CAN_ERR_CRTL)) {
-		if ((hf->classic_can->data[1] & CAN_ERR_CRTL_TX_WARNING) ||
-		    (hf->classic_can->data[1] & CAN_ERR_CRTL_RX_WARNING)) {
-			dev->can.state = CAN_STATE_ERROR_WARNING;
-			can_stats->error_warning++;
-		} else if ((hf->classic_can->data[1] & CAN_ERR_CRTL_TX_PASSIVE) ||
-			   (hf->classic_can->data[1] & CAN_ERR_CRTL_RX_PASSIVE)) {
-			dev->can.state = CAN_STATE_ERROR_PASSIVE;
-			can_stats->error_passive++;
-		} else {
-			dev->can.state = CAN_STATE_ERROR_ACTIVE;
-		}
+	if (cf) {
+		canid_t can_id_mask = ~(CAN_ERR_BUSOFF | CAN_ERR_RESTARTED);
+
+		/* keep CAN_ERR_CRTL for RX/TX overflows */
+		if (!(hf->classic_can->data[1] &
+		      (CAN_ERR_CRTL_RX_OVERFLOW | CAN_ERR_CRTL_TX_OVERFLOW)))
+			can_id_mask &= ~CAN_ERR_CRTL;
+
+		cf->can_id = le32_to_cpu(hf->can_id) & can_id_mask;
+
+		/* clear CAN state information, will be set consistently by
+		 * can_change_state() below
+		 */
+		const u8 data_mask = ~(CAN_ERR_CRTL_RX_WARNING | CAN_ERR_CRTL_TX_WARNING |
+				       CAN_ERR_CRTL_RX_PASSIVE | CAN_ERR_CRTL_TX_PASSIVE |
+				       CAN_ERR_CRTL_ACTIVE);
+
+		memcpy(cf->data, hf->classic_can->data, CAN_ERR_DLC);
+		cf->data[1] &= data_mask;
 	}
+
+	if (new_state == dev->can.state)
+		return;
+
+	/* some firmware does automatic CAN bus off recovery, account for this */
+	if (hf->can_id & cpu_to_le32(CAN_ERR_RESTARTED) ||
+	    (dev->can.state == CAN_STATE_BUS_OFF && new_state < CAN_STATE_BUS_OFF)) {
+		dev->can.can_stats.restarts++;
+
+		/* some firmware doesn't set CAN_ERR_RESTARTED, fixup */
+		if (cf)
+			cf->can_id |= CAN_ERR_RESTARTED;
+	}
+
+	can_change_state(dev->can.dev, cf, tx_state, rx_state);
 }
 
 static u32 gs_usb_set_timestamp(struct gs_can *dev, struct sk_buff *skb,
@@ -749,6 +767,81 @@ gs_usb_get_gs_can(const struct gs_usb *parent,
 	return dev;
 }
 
+static void
+gs_usb_state_get_by_hf(const struct gs_can *dev, const struct gs_host_frame *hf,
+		       enum can_state *tx_state_p, enum can_state *rx_state_p)
+{
+	enum can_state tx_state, rx_state;
+
+	/* extract CAN state from frame */
+	if (hf->can_id & cpu_to_le32(CAN_ERR_CRTL | CAN_ERR_BUSOFF)) {
+		const u8 err_crtl = hf->classic_can->data[1];
+
+		if (hf->can_id & cpu_to_le32(CAN_ERR_BUSOFF)) {
+			tx_state = CAN_STATE_BUS_OFF;
+			rx_state = CAN_STATE_BUS_OFF;
+		} else {
+			if (err_crtl & CAN_ERR_CRTL_RX_PASSIVE)
+				rx_state = CAN_STATE_ERROR_PASSIVE;
+			else if (err_crtl & CAN_ERR_CRTL_RX_WARNING)
+				rx_state = CAN_STATE_ERROR_WARNING;
+			else
+				rx_state = CAN_STATE_ERROR_ACTIVE;
+
+			if (err_crtl & CAN_ERR_CRTL_TX_PASSIVE)
+				tx_state = CAN_STATE_ERROR_PASSIVE;
+			else if (err_crtl & CAN_ERR_CRTL_TX_WARNING)
+				tx_state = CAN_STATE_ERROR_WARNING;
+			else
+				tx_state = CAN_STATE_ERROR_ACTIVE;
+		}
+	} else {
+		tx_state = dev->can.state;
+		rx_state = dev->can.state;
+	}
+
+	*tx_state_p = tx_state;
+	*rx_state_p = rx_state;
+}
+
+static bool
+gs_usb_should_handle_can_error(const struct gs_can *dev, const struct gs_host_frame *hf,
+			       enum can_state *tx_state_p, enum can_state *rx_state_p)
+{
+	gs_usb_state_get_by_hf(dev, hf, tx_state_p, rx_state_p);
+
+	/* If the CAN error counters do not show a value of 0, some firmware versions repeatedly
+	 * send CAN status error frames, even if the CAN status does not change. Handle changes in
+	 * CAN status only.
+	 */
+	const enum can_state new_state = max(*tx_state_p, *rx_state_p);
+
+	if (new_state != dev->can.state)
+		return true;
+
+	/* handle controller restarts */
+	if (hf->can_id & cpu_to_le32(CAN_ERR_RESTARTED))
+		return true;
+
+	/* handle RX and TX overflow */
+	const u8 err_crtl = hf->classic_can->data[1];
+
+	if ((hf->can_id & cpu_to_le32(CAN_ERR_CRTL)) &&
+	    err_crtl & (CAN_ERR_CRTL_RX_OVERFLOW | CAN_ERR_CRTL_TX_OVERFLOW))
+		return true;
+
+	/* handle TX timeout */
+	if (hf->can_id & cpu_to_le32(CAN_ERR_TX_TIMEOUT))
+		return true;
+
+	/* handle CAN bus errors */
+	if (hf->can_id & cpu_to_le32(CAN_ERR_LOSTARB | CAN_ERR_PROT | CAN_ERR_TRX |
+				     CAN_ERR_ACK | CAN_ERR_BUSERROR))
+		return true;
+
+	return false;
+}
+
 static void gs_usb_receive_bulk_callback(struct urb *urb)
 {
 	struct gs_usb *parent = urb->context;
@@ -807,13 +900,21 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 				cfd->flags |= CANFD_ESI;
 
 			memcpy(cfd->data, hf->canfd->data, data_length);
+		} else if (hf->can_id & cpu_to_le32(CAN_ERR_FLAG)) {
+			enum can_state tx_state, rx_state;
+			struct can_frame *cf = NULL;
+
+			if (!gs_usb_should_handle_can_error(dev, hf, &tx_state, &rx_state))
+				goto check_overflow;
+
+			skb = alloc_can_err_skb(netdev, &cf);
+			gs_update_state(dev, hf, cf, tx_state, rx_state);
+
+			if (!skb)
+				goto check_overflow;
 		} else {
 			struct can_frame *cf;
 
-			/* ERROR frames tell us information about the controller */
-			if (hf->can_id & cpu_to_le32(CAN_ERR_FLAG))
-				gs_update_state(dev, hf);
-
 			skb = alloc_can_skb(netdev, &cf);
 			if (!skb) {
 				stats->rx_dropped++;

-- 
2.53.0


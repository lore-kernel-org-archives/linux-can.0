Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796997965;
	b=uVLuPLlg51IfPtz7h1RNnTwii9MADtXAu/RrNQsBp6K5S4sHFL8iEzDVpCHWfDdjuQJM
	 pZ8M/UZENdufh/0mXJ9/9XcmPHAKbCdZDzXEfYcqmfM0VPQXl9eIn6F4WpTLvqyoyDVSw
	 H0HheGCi2w+uiMBPizPuiQdmwW8Cc60xOm/MIbuRQ4XNva2lIBddEyow52Z9kY1ixk02K
	 KfE38MUefMVAzm8AYxaNNf7NyKC/fPHZQgNwdGi49cT2baUwph2EBkqX8fCtlb7IU/aic
	 H2N0Ip0A7KtqKoXOxAyx1/ET1MIKsNZ4s/+k+K6HIG0R/M3aWPiZdLz+vy0+TDIfYhA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997965;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ttSxlF7m0SHIXscuV4zBWgNJeNix3NMy2rpXzS17+gA=;
	b=VDNczS/rOTQIXrnhnRev9KrQ5LhFkdUebGUjMZ3I2A1uhexutBWHPqi332VEWr4AeFY0
	 IG+udgenoLqULri8APdgdesXR/PRelSoNCz/pRYXv5Tvek7gYEcyny7quHd0iV56D5rhP
	 Xl3u+1mH2KwMWSLix2DqtLjH0v64Ui6WQTszQI/AgMrOHl0/zwxzeHsSliJfr3GaU9Cp1
	 Xkx3JMNG7syTlfsssvwkKaO74+PYodW3+dJlYaKKSKyhSjhAoIeYvVk3WsG5EUHjVR65A
	 3o6UQIbRnV7drrhGHsFUQciUDFLlHESfCOwA+wsKrG2JwTQaKqfGUEsb98ykZwi0DUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="DdG3YP/T";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 304AF606A69C;
	Fri, 11 Dec 2026 14:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 304AF606A69C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=DdG3YP/T
Received: from pengutronix.de (p20030102af17cb000705791b5e148598.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:705:791b:5e14:8598])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 7F692202B21;
	Fri, 11 Dec 2026 15:06:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796997961;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ttSxlF7m0SHIXscuV4zBWgNJeNix3NMy2rpXzS17+gA=;
	b=DdG3YP/TlYmUIKPMRzWkBmFpAL/ZvxHabR/XqOjI8HaMq3boGT13Kt3SaB/aiLnLu9Q0jr
	TxZ2YgqcFNgT+N/iKtOM5PalTVJ6uR7cIFbUMoXNRymR2mCCRZDddWEiD0D6d4obS5+KkF
	t5/PCMz+bVfh+co8BUPo6ijIY80Z8Y6pXOv8bIgRTwkaYn4TyZiydlFuc+Zxkch8lRZyTS
	Xhfnh0u9svvH7C/AH1CephH7Mw2nYBeRz79DfafA1zUdpvFdpZSmvxRNpcNA3tXYhjq+S7
	h+GTAREn1dlfYg2zht/dgL+BlShnfC+gBqdUWA+0GFVVl/tLSqpr6OS+LWlhvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796997961;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ttSxlF7m0SHIXscuV4zBWgNJeNix3NMy2rpXzS17+gA=;
	b=Xlht3gFMlPxDnBSOiOUDNi8xzrr6UqOAeTqqJGQWrBqHUsQ7NlIh2Z9JnivQRV0mFHD192
	S+4uim/uDZ3R6zVC2TI6Tdi0mQbbqD1msEXJq7l01vDjn77OFhg9JE8aWhvFDxhUHp0W2M
	W1VZVjO9nohybGRU88VhoxSEy1FgI84qH7bi/lyhG8mmuRrUAt1nSQMltFWfrCDvvLK9zU
	w2EEWKg8wwhKnwS23XIUu2C4fSGvkMsnTW6PsdjnQ9iReVbjgO6EXPlTbbuk2OGoISvjSh
	KaTs74z9lqsVtp3A0W8MPcFwMiLi7dAvqt9d2pCUtRQ0wXlKTSxO1r9JcPg2eQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796997961; a=rsa-sha256;
	cv=none;
	b=CpPQbQtRiiKow4gonwfYMbq0gzfdYiYa9+PZsP9LsHntkDdK33hYqvW/UGMAUGDCnnrecz
	OkivGtJmCcaqDaq9EBWVK0ii/qvVTSrt6AtSRnH0IuUFGN+ABCPdo/KfOliPnLTm4auba3
	fB636309UkXpnQsvs5zmiem3EddYezPffR8OAAkHWUzPZk8VwfcxE7K9vyq2bsbsZCubss
	+VrkzagoPR/OM5mH1tpKAGPj5CEhfWn76tUHv/kob2MZcvcD8SELxGJp5rKtCvpcuVLQHY
	BsqLVZ0XJcx9gpoWj+W+BkmfZUbgtoz3Zm+beqgxFQfH2ZvV25Ps0E4P8gSRWA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Fri, 11 Dec 2026 15:05:49 +0100
Subject: [PATCH can-next v3 3/8] can: gs_usb: gs_update_state(): convert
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
Message-Id: <20261211-gs_usb-new-features-v3-3-7aa56a3ee16f@pengutronix.de>
References: <20261211-gs_usb-new-features-v3-0-7aa56a3ee16f@pengutronix.de>
In-Reply-To: <20261211-gs_usb-new-features-v3-0-7aa56a3ee16f@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>
Cc: linux-can@vger.kernel.org, linux-kernel@vger.kernel.org, 
 kernel@pengutronix.de, Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=7682; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=RME4iXBS4l843BBDSdvB/dJYTcUZl/QeB0Hf1VzubDI=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsiWYXY85SH/1X1x7Wz7WTJ/P006tyiUY2l1yueutZ8mv
 l+R/yX0ZkcpC4MYF4OsmCLL0h8nFAUCHUp7XyZMgpnDygQyhIGLUwAmcv4gw//AswmP5eMUpuha
 7Noc7HFnb0SbT1PLOeXEyEjGdUFt9+oZGX6eV1z76eXtroOlVzvt8let23SaydFb/N6sN6zez5K
 WuHACAA==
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
 drivers/net/can/usb/gs_usb.c | 150 ++++++++++++++++++++++++++++++++++++-------
 1 file changed, 126 insertions(+), 24 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index a5de7f804fe0..922149f6df03 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -508,29 +508,47 @@ static void gs_usb_timestamp_stop(struct gs_usb *parent)
 	cancel_delayed_work_sync(&parent->timestamp);
 }
 
-static void gs_update_state(struct gs_can *dev, const struct gs_host_frame *hf)
+static void gs_update_state(struct gs_can *dev, const struct gs_host_frame *hf,
+			    struct can_frame *cf, const enum can_state tx_state,
+			    const enum can_state rx_state)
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
@@ -752,6 +770,82 @@ gs_usb_get_gs_can(const struct gs_usb *parent,
 	return dev;
 }
 
+static void
+gs_usb_state_get_by_hf(const struct gs_can *dev, const struct gs_host_frame *hf,
+		       enum can_state *tx_state_p, enum can_state *rx_state_p)
+{
+	enum can_state tx_state, rx_state;
+
+	/* extract CAN state from frame */
+	if (!(hf->can_id & cpu_to_le32(CAN_ERR_CRTL | CAN_ERR_BUSOFF | CAN_ERR_RESTARTED))) {
+		*tx_state_p = dev->can.state;
+		*rx_state_p = dev->can.state;
+
+		return;
+	}
+
+	const u8 err_crtl = hf->classic_can->data[1];
+
+	if (hf->can_id & cpu_to_le32(CAN_ERR_RESTARTED)) {
+		tx_state = CAN_STATE_ERROR_ACTIVE;
+		rx_state = CAN_STATE_ERROR_ACTIVE;
+	} else if (hf->can_id & cpu_to_le32(CAN_ERR_BUSOFF)) {
+		tx_state = CAN_STATE_BUS_OFF;
+		rx_state = CAN_STATE_BUS_OFF;
+	} else {
+		if (err_crtl & CAN_ERR_CRTL_RX_PASSIVE)
+			rx_state = CAN_STATE_ERROR_PASSIVE;
+		else if (err_crtl & CAN_ERR_CRTL_RX_WARNING)
+			rx_state = CAN_STATE_ERROR_WARNING;
+		else
+			rx_state = CAN_STATE_ERROR_ACTIVE;
+
+		if (err_crtl & CAN_ERR_CRTL_TX_PASSIVE)
+			tx_state = CAN_STATE_ERROR_PASSIVE;
+		else if (err_crtl & CAN_ERR_CRTL_TX_WARNING)
+			tx_state = CAN_STATE_ERROR_WARNING;
+		else
+			tx_state = CAN_STATE_ERROR_ACTIVE;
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
@@ -810,13 +904,21 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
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


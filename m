Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796997967;
	b=bbwiCqdffJMvmiXq/QIGGAn0Q0oP+7WdLhcJapq1i9qJbxSZ5nS65dbCU856r39lIy5t
	 q74Dl+jnJ7x5HYtEHzYFPcOI1FJYxqo/mBNgxs/KwXeBmDrhNxxR/81YiZFfiq8OUI9uR
	 Q2yJY0197+WhxFxo5EMp9XWe1+nvRrfee4r6btA9XUvTYqe2Ht3ibdJD4+tC3MReBJQY8
	 2wjJTU88R6MnGzR9AVK/KVgEyXpE2rAHXjTrzcuhqaiRKAGQ0PmmxmlouD40nsTYI/CqU
	 eIlcVJrYI2+bdpDsTnqGigiQO6WBDz8rmUHtLc7AFU7hfdVljpjtmyYpNLzy2jsDh+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997967;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=VHIF7cMH2YwILEZZiWovmVcIh/GX1YnPR7Ss6C2ekyk=;
	b=ZX/dPdAkNP9OVFqhnHOwPOkHpNlXbp3CsvoamlGIcnAKEnR94cnsG79Euc4nIk2ZgqWi
	 HwZJE5myFIL0bD7vlZMFyPwC946j1Ls+7P6gT8C2REOi0SXDZolFnkXYmR4e9nWtFjNny
	 Wwm4UlLy1ql1uyG3DnJtHlH72h4Nct+5o45p2zd1PROIddwDS4aHHaaX6yryFfrMqPw00
	 RLNs2il00O61fG2dwErAuADNpn7u6M7EFl/EVLfYiwudLAPHWyRuI118ndA8YenDrOEey
	 zMHIht8a0/BuHlcpPMIDbjFA3O7MbDDuw+uZ46r+ANWdJa1QlJ0Xll+M4hMmUUEWbIw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=TdPUfAs0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9682B606A6A3;
	Fri, 11 Dec 2026 14:06:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9682B606A6A3
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=TdPUfAs0
Received: from pengutronix.de (p20030102af17cb000705791b5e148598.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:705:791b:5e14:8598])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 896CE205A9A;
	Fri, 11 Dec 2026 15:06:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796997962;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VHIF7cMH2YwILEZZiWovmVcIh/GX1YnPR7Ss6C2ekyk=;
	b=TdPUfAs08DIA9C6PaSzcQthKOfkaLEcplPlHiJZ73BdyKAgBRgGB4OYzjlc87AQD/C1Yvw
	CNudpYyyFzzf4g2TXaCDa3SWKx9ShnVYAPMHgW1SkWc1NNV35vXV9gWOPMI0VdMAY7DaWr
	HHhpF9dFJHCfWDFHMUwX9o7ohLMVCF/zvXUdHqMibt4MV2lsYFUWkeeWUT+tERTS4btvRP
	d48fO4j7QK1B3NY+lXqc7yzj0NnTwkwmlbWnz5Em5INGn8acZU6Hu3VTq8eqbs1gVcKALb
	DqZYdKqo5THPB9Wb+CT/5oFVJD+xXzlBiBEBl4cNQvKalmmM8nIyiKk8oLroWw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796997962;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VHIF7cMH2YwILEZZiWovmVcIh/GX1YnPR7Ss6C2ekyk=;
	b=LWH91PNV0IgQndbt3Z9NHcMQEHpRNgewqAZYo0QnLYbupvZdXKSBEXL+ky39AqSWKW8kwg
	3YPjp37Rqp/eZvI8wDI00GNKjdln9y3g4aHKd2Hv/ZYiaiwA9Ai5QwKT8pX0YTGfF8lRqI
	OIGmYFjLVxGArCWS4MR0DcgtrCkE5UwLZ6OtBHZLQIyZo/AyPLB/kc8wgjKmxpsZ9lmVTx
	OMOoxa/NBvwYDoksCFVR9ppvBx9H/45BEbLyXojqWMme0PEb8qvzEuvqMRyC+AVwExqA/Z
	M3j0Kt3rYH7yZ0FAgRtwBm+Dw2f8QAQyWU3XbuPFO2RTQzdnIx06Z+iaoEBwqw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796997962; a=rsa-sha256;
	cv=none;
	b=EQAbLvTWy+4T/3FOqeJz571DY7aYAjUTChI7xOq9yo31jZsk6Fq40adwXGeQCJebgmGF3c
	hT7wMTEuz6qJIvkhPlBF/QDBHWQVDv6VIMxNYe3/bOs9t22h1e1SpEjDZwLRN4KF0skqaK
	hCkDpfd91NPnSsStUZNyNZfT8N79jZQlbzuPM9ohnOaJoXQFJPqyPuAiWJjeewfQBLv/mU
	1G1U78Gwygygcbcg5sEKUg4OF+bekI+g3piV8AcIRj5FyJLRcJ54Qgk5cFTcxZ2NqiMRSy
	UnrkaWxI7nANLN+gu0XgKFDtBr30EnbFeSioGFULpCvcFPFzL7nI2Vmjm0iQvA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Fri, 11 Dec 2026 15:05:54 +0100
Subject: [PATCH can-next v3 8/8] can: gs_usb: implement CAN bus off
 recovery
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
Message-Id: <20261211-gs_usb-new-features-v3-8-7aa56a3ee16f@pengutronix.de>
References: <20261211-gs_usb-new-features-v3-0-7aa56a3ee16f@pengutronix.de>
In-Reply-To: <20261211-gs_usb-new-features-v3-0-7aa56a3ee16f@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>
Cc: linux-can@vger.kernel.org, linux-kernel@vger.kernel.org, 
 kernel@pengutronix.de, Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=5171; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=FqaBsTct9p2EyvjdSJc5l1S2Mt1l2wuT4/q7uiHHl/Q=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsiWYXZTZL0gzLbFvJgpJFLOaLI8z94Jbn6unpXBr7ZG+
 BlL1NztKGVhEONikBVTZFn644SiQKBDae/LhEkwc1iZQIYwcHEKwET8uBkZbnKu581pdWHece3y
 we/h/5educ808/CV57Yx+1S+3pINimf4p7TrnnZT45MPtlvXdr22mlJlbH5iEVut58WMl6n3rno
 GMgAA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

Traditionally gs_usb compatible CAN devices implement automatic CAN bus off
recovery. Either supported by the CAN IP core in hardware or in the device
firmware.

This turned out to be inflexible, the USB host and thus the user space has
no control over the CAN bus recovery of behaviour. The gs_usb has not
implemented the struct can_priv::do_set_mode that's used to restart the CAN
controller after a CAN bus off.

Recent candleLight firmware closes the gap by implementing the
GS_CAN_FEATURE_BUS_OFF_RECOVERY feature. If the host sets
GS_CAN_FEATURE_BUS_OFF_RECOVERY flag is set device disables automatic CAN
bus off recovery, a manual recovery can be started with the USB request
GS_USB_BREQ_BUS_OFF_RECOVERY.

Implement gs_usb_set_mode() to recover the device via the
GS_USB_BREQ_BUS_OFF_RECOVERY USB request.

Extend gs_make_candev(): if the device signals
GS_CAN_FEATURE_BUS_OFF_RECOVERY support, set the struct
can_priv::do_set_mode callback. In gs_can_open() activate
GS_CAN_FEATURE_BUS_OFF_RECOVERY if supported.

Update gs_update_state() to use the default can_bus_off() handler if the
device goes bus off.

Link: https://github.com/candle-usb/candleLight_fw/pull/317
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 47 +++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 44 insertions(+), 3 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 3e9209e3a3fc..9750feef9143 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -75,6 +75,7 @@ enum gs_usb_breq {
 	GS_USB_BREQ_GET_TDC_CONST = 17,
 	GS_USB_BREQ_SET_TDC,
 	GS_USB_BREQ_GET_TDC,
+	GS_USB_BREQ_BUS_OFF_RECOVERY = 32,
 };
 
 enum gs_can_mode {
@@ -178,6 +179,10 @@ struct gs_device_tdc {
 	__le32 mode;
 } __packed __aligned(4);
 
+struct gs_device_bus_off_recovery {
+	u32 unused;
+} __packed __aligned(4);
+
 #define GS_CAN_FEATURE_LISTEN_ONLY BIT(0)
 #define GS_CAN_FEATURE_LOOP_BACK BIT(1)
 #define GS_CAN_FEATURE_TRIPLE_SAMPLE BIT(2)
@@ -193,7 +198,8 @@ struct gs_device_tdc {
 #define GS_CAN_FEATURE_BERR_REPORTING BIT(12)
 #define GS_CAN_FEATURE_GET_STATE BIT(13)
 #define GS_CAN_FEATURE_TDC BIT(17)
-#define GS_CAN_FEATURE_MASK GENMASK(17, 0)
+#define GS_CAN_FEATURE_BUS_OFF_RECOVERY BIT(18)
+#define GS_CAN_FEATURE_MASK GENMASK(18, 0)
 
 /* internal quirks - keep in GS_CAN_FEATURE space for now */
 
@@ -569,8 +575,9 @@ static void gs_update_state(struct gs_can *dev, const struct gs_host_frame *hf,
 		return;
 
 	/* some firmware does automatic CAN bus off recovery, account for this */
-	if (hf->can_id & cpu_to_le32(CAN_ERR_RESTARTED) ||
-	    (dev->can.state == CAN_STATE_BUS_OFF && new_state < CAN_STATE_BUS_OFF)) {
+	if (!(dev->feature & GS_CAN_FEATURE_BUS_OFF_RECOVERY) &&
+	    (hf->can_id & cpu_to_le32(CAN_ERR_RESTARTED) ||
+	     (dev->can.state == CAN_STATE_BUS_OFF && new_state < CAN_STATE_BUS_OFF))) {
 		dev->can.can_stats.restarts++;
 
 		/* some firmware doesn't set CAN_ERR_RESTARTED, fixup */
@@ -579,6 +586,13 @@ static void gs_update_state(struct gs_can *dev, const struct gs_host_frame *hf,
 	}
 
 	can_change_state(dev->can.dev, cf, tx_state, rx_state);
+
+	/* If device supports explicit CAN bus off recovery by the host, use default CAN bus off
+	 * handler. Otherwise the device will recover itself.
+	 */
+	if (new_state == CAN_STATE_BUS_OFF &&
+	    dev->feature & GS_CAN_FEATURE_BUS_OFF_RECOVERY)
+		can_bus_off(dev->netdev);
 }
 
 static u32 gs_usb_set_timestamp(struct gs_can *dev, struct sk_buff *skb,
@@ -1373,6 +1387,9 @@ static int gs_can_open(struct net_device *netdev)
 	if (dev->feature & GS_CAN_FEATURE_TDC)
 		flags |= GS_CAN_FEATURE_TDC;
 
+	if (dev->feature & GS_CAN_FEATURE_BUS_OFF_RECOVERY)
+		flags |= GS_CAN_FEATURE_BUS_OFF_RECOVERY;
+
 	rc = gs_usb_set_bittiming(dev);
 	if (rc) {
 		netdev_err(netdev, "failed to set bittiming: %pe\n", ERR_PTR(rc));
@@ -1459,6 +1476,27 @@ static int gs_usb_get_state(const struct net_device *netdev,
 	return 0;
 }
 
+static int gs_usb_set_mode(struct net_device *netdev, enum can_mode mode)
+{
+	struct gs_can *dev = netdev_priv(netdev);
+
+	switch (mode) {
+	case CAN_MODE_START: {
+		struct gs_device_bus_off_recovery bus_off_recovery = { 0 };
+
+		return usb_control_msg_send(dev->udev, 0, GS_USB_BREQ_BUS_OFF_RECOVERY,
+					    USB_DIR_OUT | USB_TYPE_VENDOR | USB_RECIP_INTERFACE,
+					    dev->channel, 0,
+					    &bus_off_recovery, sizeof(bus_off_recovery),
+					    USB_CTRL_SET_TIMEOUT, GFP_KERNEL);
+	}
+	default:
+		return -EOPNOTSUPP;
+	}
+
+	return 0;
+}
+
 static int gs_usb_can_get_berr_counter(const struct net_device *netdev,
 				       struct can_berr_counter *bec)
 {
@@ -1867,6 +1905,9 @@ static struct gs_can *gs_make_candev(unsigned int channel,
 		dev->can.fd.do_get_auto_tdcv = gs_usb_get_auto_tdcv;
 	}
 
+	if (feature & GS_CAN_FEATURE_BUS_OFF_RECOVERY)
+		dev->can.do_set_mode = gs_usb_set_mode;
+
 	rc = can_rx_offload_add_manual(netdev, &dev->offload, GS_NAPI_WEIGHT);
 	if (rc)
 		goto out_free_candev;

-- 
2.53.0


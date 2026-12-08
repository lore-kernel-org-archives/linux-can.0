Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796765540;
	b=jbWLA0qFrXpqOnLMSJdtPhvRRkkn08T5h/8+iujP6GsJlOugQyCB0cM4I/UHZeieHVj4
	 h4AFt4U5YxYRV4ukPU44nqLC/lDQituFJYAtrouqNpZYOZNdZu9B39L7qEH5+Pt+hn1fa
	 RRp1lDjZT8tXFLXw4wUcqGH8DtA8Jfgxuud3EagJ/6D3iWq2cJi1blsdt+cvUBfN0XpZ6
	 lNey0YNaerY17wFz9Z53vNGAtU074LaRUw+lmHDkEGFMi1quceJ8DqxKImkiyALkycr1b
	 QDyTSN1dFYSUyIGLlwgMOGdOJaVfBVNb3/Dp5vUIibCQms1A3r85V8d0RU5PEpuhHQQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765540;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=RRgo8trsS+fK6+3G2iFbMWFMqHX6WT7xKDlARyJGojg=;
	b=n1V5p/16rCqcAr+2DNFFQk4nxpiJjl83gnAljNJ5hjegt/bXiKIqKWQPoEXmuBZgLKAm
	 iFY3xgFlpsVIUuJpaPJQDkwMSSeYkG3jnatxtbreWbVB9/VffyPB1ln7rvZK4bdrQa6IC
	 F9/XT6AyK4OU3F67CtclBE+cMZv5JBrNUpvbeU+4aszBwGjvdd4jHSMg9oPc7g5BwC6kC
	 q7m4uf4r3qdOV1OIt+quN/uqPFEGZqFmZa01FNLXIW7XvXtaE+0Fdx3W64jYeCeYBUHWz
	 SBXDWtnXVwywLOniikV85uhJXBcWhds4vlu4oPBG324KRHkAwPT+hoKOPJoa/ATh7+A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=L+SSNuOU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C77606A695;
	Tue,  8 Dec 2026 21:32:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73C77606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=L+SSNuOU
Received: from pengutronix.de (p20030102af17cb00a0c5f6d9cd7f933d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:a0c5:f6d9:cd7f:933d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id D71B0201AF4;
	Tue, 08 Dec 2026 22:32:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796765533;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RRgo8trsS+fK6+3G2iFbMWFMqHX6WT7xKDlARyJGojg=;
	b=L+SSNuOUQ8PbGe3DVHHLcRSsYD3/V8OharlTre+h4OpRA1g3Ip2VYa98xKUiRnl9rYmVmF
	V1/gOT2hg0470cQMcC/vlCyMQ8drcEfFliwE2M+Y7HVz4D3uMa+VcpNQqE/jI0oL10ALeg
	oRDiAb/NK5IEEqQfyARl19SIeLr1rY904xkz4PhSt3sDnGAhD28fE2iAsE0kSXkAkBXLR/
	lCrQHEsaCuqg+0ecyLCpP6JALgHWsmZQ2s0B2OGAS8khzg3nW+lFsZZmnQvXaL8u+h+Af0
	dCD9c5paUABGBADj514RdriooQPVeGZgCYIxwt2pVBV83Zdo49R+JnHf38D6cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796765533;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RRgo8trsS+fK6+3G2iFbMWFMqHX6WT7xKDlARyJGojg=;
	b=YOfFXUEovNMEqqLJ5GzFhKeF2Ty+fprjyfaqv0aSB1zopBNQ5LAfxLisk2DVWiOh9/fLtp
	YVYPo40OBjXjF1xBafzOgsdxHXC5UwBAbwjG/xfKCGwaiSQ4Q58egML8BrbylTlnW5+s7b
	tUEiwJ6dgjCa8YcMbQSsMR0/zWXpOsuxZYljP+64GCabTZx1A9ZwIEtqDIiioYVnIEey33
	7TuWSMvrPE3DYTOX3lVqaHRXUwVMErUiONgTi9HN+wmc9eqPkeeUg0sWzbnExeJ34HMx3H
	zVaSx6bi/DUcReJt7u5aYpHAr+jSUSAeu5equQi0lsYll9YLFJvOxGgn0bLLRA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796765533; a=rsa-sha256;
	cv=none;
	b=J8Q1lYj+6jCE+CJm500WdVeqPNHhRdneV1Wf/4f9D/999o7VDP4h9s0M9H5euBrQIbBGR1
	MikBSr2kKPA/sjjrv3EPITUgJAOjZ34wcFQQlvOvJJ6C6tzchx6J+vvMvhKKq7+pkiS+2n
	mYIy2w0VQzpUvqBnFDIGsWfVNjmFMzxgKtuNZy9rRFVVHxCGAQpRCn3ewHoP19Cr67TLip
	kLTXusZGRg9PSvWhkemTM6ooNEws29Bxte1ZrGiMfxir/v4wwKIbm9bIlHFnTG5EpGxdah
	iPExmsNSb56ERAMug/QRavBa0fUXWI/4RmU95S2b9EepayTb0q/vMJDLyqkx1A==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 08 Dec 2026 22:31:37 +0100
Subject: [PATCH can-next v2 7/7] can: gs_usb: implement CAN bus off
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
Message-Id: <20261208-gs_usb-new-features-v2-7-11a4a1c62dc1@pengutronix.de>
References: <20261208-gs_usb-new-features-v2-0-11a4a1c62dc1@pengutronix.de>
In-Reply-To: <20261208-gs_usb-new-features-v2-0-11a4a1c62dc1@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>
Cc: linux-can@vger.kernel.org, linux-kernel@vger.kernel.org, 
 kernel@pengutronix.de, Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=5171; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=+I+hyRcGoUYO7hk53xoB+wNrO9QKGEig9G/PpA5Qg24=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsiWKLfdW+3qHPHbKqfBbia/75+/a25q82yfJRKmfmMmP
 2fRmnvMHaUsDGJcDLJiiixLf5xQFAh0KO19mTAJZg4rE8gQBi5OAZjI9uUM/2s32CYY2Ny8L74y
 /utir1W6E8+9V+aeYMPZbpy0cOds0dkMf6VCtjx3nFW5RFf6Z/ldJ+fbl0P2OT7d720T+ayoz6S
 fhxcA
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
index de493ceac414..eabfc097c36f 100644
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
@@ -1370,6 +1384,9 @@ static int gs_can_open(struct net_device *netdev)
 	if (dev->feature & GS_CAN_FEATURE_TDC)
 		flags |= GS_CAN_FEATURE_TDC;
 
+	if (dev->feature & GS_CAN_FEATURE_BUS_OFF_RECOVERY)
+		flags |= GS_CAN_FEATURE_BUS_OFF_RECOVERY;
+
 	rc = gs_usb_set_bittiming(dev);
 	if (rc) {
 		netdev_err(netdev, "failed to set bittiming: %pe\n", ERR_PTR(rc));
@@ -1456,6 +1473,27 @@ static int gs_usb_get_state(const struct net_device *netdev,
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
@@ -1864,6 +1902,9 @@ static struct gs_can *gs_make_candev(unsigned int channel,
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


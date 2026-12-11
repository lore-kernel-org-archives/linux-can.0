Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796997966;
	b=StbTCJhiK2/+1SOqa43goyYtjYc9gxf/fwurDnsmujXvvSmJN5btE8BKTNjYj0zHhur3
	 RBA5qJKuJEDWh3+XawMCuNNExUqF4wLYtjXlu8GrV3OgUK8B058pCt5X6u6rTKWPqPQpS
	 G2oAdJ/lIgTTWC4bCt212E6oYtJ/ueHwys6dXf57IHjYM+Jr8Tg1DpfY7oV7pLZdWZq7J
	 oKrvrYx7RD8Y30n70TWGYcBvetRSvHGL5K3vkKSSeT+L2j0BfjMkd/jF2Xhb8YcEmwyoQ
	 u5S9O/RSW98xikcjXHo4Jy59xfgLGwk+Qn7Ts3Fhg9jsJhfmjXvPp1qIPGa1s3r7nrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997966;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=k/edusrNXRb7lQp0hTqJCDAISev5tN4kkN0cF+6fLs0=;
	b=vUyO0z2iqskOy+lSanKptpQd89yfM1uwjWT7vbQJNb/seoN00ZBR8qyd55QgbgmEfYco
	 tlBlh6yz/sYiLT6UzgLa5TjefezwH95uymzOreSteToEzu2HI/ZmlzdsaIL9H+wsGL/Xa
	 mPkVeMlSJCUf54/0jxTSca4j0eJUKTrRbgK2rFY3KxFnWsjKghFM0JbZKR7J22+mNCOkf
	 S0Ch9uS/308/cbcMqLJcMKSwnYy1PC3PA6p8UGJu9wvRmU3TnCUXxmgPpfL52wmJFW6cT
	 vSkYNqO2//oTeTSOlRAU9jBRO+vc3eWTsv+2Im7ZWhzCnwzsltq3IpDmZfh9IFijOuw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Sl9lvyX8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE37A606A33A;
	Fri, 11 Dec 2026 14:06:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE37A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Sl9lvyX8
Received: from pengutronix.de (p20030102af17cb000705791b5e148598.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:705:791b:5e14:8598])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 5EB3D205A95;
	Fri, 11 Dec 2026 15:06:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796997962;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=k/edusrNXRb7lQp0hTqJCDAISev5tN4kkN0cF+6fLs0=;
	b=Sl9lvyX8w4xX5isBzUz5RSXCGGleQCVVKTAzY0MnnKx59o0yx0swZGsl6b16Qo0vTTKja8
	TZHVnSeW9RF4DblXgK+e1QqI1NDlYI2irM/rLR+0wsMZLr3O7+oIxg6YohWCHp/TBSqojL
	FYjqWSt+ximH/cZxK8WaEgHvUWy7ZTRUddN6wmkhy41Nz9dS8zso90BsbRd2SPJwX6qkKl
	xjNQv77kOqjLqn4q4JKSdNjIKdTrpzrF1E/sKA3K1Qwk2Y4LoqBhtXrAmplIy75fRxZshA
	9hL1xhEzzHWFeN2YoJtGsBMTHtU9uQIO7IPvcAiGVnXe8BO7ipSxPZHtp7PTyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796997962;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=k/edusrNXRb7lQp0hTqJCDAISev5tN4kkN0cF+6fLs0=;
	b=PkQmAtX2BmSd+g1nPdSEjXgqkA1WEj1jBxK5TaqrA2oUVTUIQ5DO8s30BU7b6tueuLVW+D
	voQKEyAcBr4uPFpzHcouX5teAnBvdFGsl4/tQAOSdVAyv7eW7EDTNammBjPUQ+9mTX2Hd1
	lI2FFR8lrATVDFSTdBPi91ImwqWbNSF5Ojfl3ygbBOJg2mo4bU+GRtCe7rZU1bI+EQG0G4
	UQyyCcILMgJfkGIXJ4+9AbNKkds1+CVbcQEgijY+TWO1RvvA1s4B54mfb6p2+13twSZMHy
	5UZxd8+aL3BQtpOxiFkLNJ/Zvoh6GzEnKHVum38gs2G6ODBWowhrx9gruNqetA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796997962; a=rsa-sha256;
	cv=none;
	b=JD+SD4hTR+/dNYTPlEe5A4NDTS9D0DB7ncAYECKwKsUJaljckv/ayyKUHLORSfsEWGPthM
	lvyZ4aiX8N/6Ja66xVzoAqFq1IrCqqV/hYlsoTvpQUgvA4+uDwUTSoDKgCNb4WauAFMng+
	KJDS+MQA+TCVZp6RWLBhWrHlTnaZBhD9UWBkgPVuqbvHN8S5+0B7nNvFzSELQ7HOvSiEyT
	F2lplm6q9085Huat+QzVo8avd3IkNmLWynRnqS1jprqhPNO/fD1kZ3q2kIIFPNx4dV7b3L
	F+xJIe3rSkkyzpDJDaN+kw/fTeBlPxDRKop5inNtPQO11+zBsIbSSpMQ/uu4xw==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Fri, 11 Dec 2026 15:05:53 +0100
Subject: [PATCH can-next v3 7/8] can: gs_usb: implement Transceiver Delay
 Compensation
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
Message-Id: <20261211-gs_usb-new-features-v3-7-7aa56a3ee16f@pengutronix.de>
References: <20261211-gs_usb-new-features-v3-0-7aa56a3ee16f@pengutronix.de>
In-Reply-To: <20261211-gs_usb-new-features-v3-0-7aa56a3ee16f@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>
Cc: linux-can@vger.kernel.org, linux-kernel@vger.kernel.org, 
 kernel@pengutronix.de, Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=6739; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=9b24TjAoRWWZdp+hxRSv942VurmiOtwz2eb11rRz30A=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsiWYXYNt1lnfW36qi+PFxpIPdOuFapjPCX4M4Bt5s6ij
 75xH7n+dpSyMIhxMciKKbIs/XFCUSDQobT3ZcIkmDmsTCBDGLg4BWAiC48y/M+xD2qy8dEPD+S+
 2C75oajqE9+kV3nCjFm9DV7u3zu5rBgZvhmEHmrVmr2cOaci+V6Ez1zpjJdLPFZs3ikc+uq0uL0
 4HwA=
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

For CAN-FD with data bitrate of more than 1...2 mbit/s, a transceiver delay
compensation (TDC) must be configured. Recent candleLight firmware added
support to control TDC via USB.

Extend gs_make_candev(): if the device signals TDC support with
GS_CAN_FEATURE_TDC, get struct gs_device_tdc_const from the device with the
USB request GS_USB_BREQ_GET_TDC_CONST and pass it to CAN device layer.

In gs_can_open() configure the TDC with USB request GS_USB_BREQ_SET_TDC and
activate TDC by setting flags GS_CAN_FEATURE_TDC.

Add the gs_usb_get_auto_tdcv() function that reads the current TDCV value
from the device (USB request GS_USB_BREQ_GET_TDC) and pass it to the CAN
device layer.

Link: https://github.com/candle-usb/candleLight_fw/pull/318
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 114 ++++++++++++++++++++++++++++++++++++++++++-
 1 file changed, 113 insertions(+), 1 deletion(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 11a7fb12dd5f..3e9209e3a3fc 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -72,6 +72,9 @@ enum gs_usb_breq {
 	GS_USB_BREQ_SET_TERMINATION,
 	GS_USB_BREQ_GET_TERMINATION,
 	GS_USB_BREQ_GET_STATE,
+	GS_USB_BREQ_GET_TDC_CONST = 17,
+	GS_USB_BREQ_SET_TDC,
+	GS_USB_BREQ_GET_TDC,
 };
 
 enum gs_can_mode {
@@ -154,6 +157,27 @@ struct gs_device_termination_state {
 	__le32 state;
 } __packed;
 
+#define GS_CAN_TDC_MODE_OFF BIT(0)
+#define GS_CAN_TDC_MODE_AUTO BIT(1)
+#define GS_CAN_TDC_MODE_MANUAL BIT(2)
+
+struct gs_device_tdc_const {
+	__le32 tdcv_min;
+	__le32 tdcv_max;
+	__le32 tdco_min;
+	__le32 tdco_max;
+	__le32 tdcf_min;
+	__le32 tdcf_max;
+	__le32 mode;
+} __packed __aligned(4);
+
+struct gs_device_tdc {
+	__le32 tdcv;
+	__le32 tdco;
+	__le32 tdcf;
+	__le32 mode;
+} __packed __aligned(4);
+
 #define GS_CAN_FEATURE_LISTEN_ONLY BIT(0)
 #define GS_CAN_FEATURE_LOOP_BACK BIT(1)
 #define GS_CAN_FEATURE_TRIPLE_SAMPLE BIT(2)
@@ -168,7 +192,8 @@ struct gs_device_termination_state {
 #define GS_CAN_FEATURE_TERMINATION BIT(11)
 #define GS_CAN_FEATURE_BERR_REPORTING BIT(12)
 #define GS_CAN_FEATURE_GET_STATE BIT(13)
-#define GS_CAN_FEATURE_MASK GENMASK(13, 0)
+#define GS_CAN_FEATURE_TDC BIT(17)
+#define GS_CAN_FEATURE_MASK GENMASK(17, 0)
 
 /* internal quirks - keep in GS_CAN_FEATURE space for now */
 
@@ -295,6 +320,7 @@ struct gs_can {
 	struct usb_device *udev;
 
 	struct can_bittiming_const bt_const, data_bt_const;
+	struct can_tdc_const tdc_const;
 	unsigned int channel;	/* channel number */
 
 	u32 feature;
@@ -1210,6 +1236,30 @@ static netdev_tx_t gs_can_start_xmit(struct sk_buff *skb,
 	return NETDEV_TX_OK;
 }
 
+static int gs_usb_set_tdc(const struct gs_can *dev)
+{
+	const struct can_tdc *tdc = &dev->can.fd.tdc;
+	struct gs_device_tdc device_tdc = {
+		.tdcv = cpu_to_le32(tdc->tdcv),
+		.tdco = cpu_to_le32(tdc->tdco),
+		.tdcf = cpu_to_le32(tdc->tdcf),
+	};
+
+	const u32 ctrlmode = dev->can.ctrlmode;
+
+	if (ctrlmode & CAN_CTRLMODE_TDC_AUTO)
+		device_tdc.mode = cpu_to_le32(GS_CAN_TDC_MODE_AUTO);
+	else if (ctrlmode & CAN_CTRLMODE_TDC_MANUAL)
+		device_tdc.mode = cpu_to_le32(GS_CAN_TDC_MODE_MANUAL);
+	else
+		device_tdc.mode = cpu_to_le32(GS_CAN_TDC_MODE_OFF);
+
+	return usb_control_msg_send(dev->udev, 0, GS_USB_BREQ_SET_TDC,
+				    USB_DIR_OUT | USB_TYPE_VENDOR | USB_RECIP_INTERFACE,
+				    dev->channel, 0, &device_tdc, sizeof(device_tdc),
+				    USB_CTRL_SET_TIMEOUT, GFP_KERNEL);
+}
+
 static int gs_can_open(struct net_device *netdev)
 {
 	struct gs_can *dev = netdev_priv(netdev);
@@ -1320,6 +1370,9 @@ static int gs_can_open(struct net_device *netdev)
 	if (dev->feature & GS_CAN_FEATURE_HW_TIMESTAMP)
 		flags |= GS_CAN_FEATURE_HW_TIMESTAMP;
 
+	if (dev->feature & GS_CAN_FEATURE_TDC)
+		flags |= GS_CAN_FEATURE_TDC;
+
 	rc = gs_usb_set_bittiming(dev);
 	if (rc) {
 		netdev_err(netdev, "failed to set bittiming: %pe\n", ERR_PTR(rc));
@@ -1334,6 +1387,14 @@ static int gs_can_open(struct net_device *netdev)
 		}
 	}
 
+	if (dev->feature & GS_CAN_FEATURE_TDC) {
+		rc = gs_usb_set_tdc(dev);
+		if (rc) {
+			netdev_err(netdev, "failed to set TDC: %pe\n", ERR_PTR(rc));
+			goto out_usb_kill_anchored_urbs;
+		}
+	}
+
 	/* finally start device */
 	dm.flags = cpu_to_le32(flags);
 	WRITE_ONCE(dev->can.state, CAN_STATE_ERROR_ACTIVE);
@@ -1581,6 +1642,25 @@ static const u16 gs_usb_termination_const[] = {
 	GS_USB_TERMINATION_ENABLED
 };
 
+static int gs_usb_get_auto_tdcv(const struct net_device *netdev, u32 *tdcv)
+{
+	struct gs_can *dev = netdev_priv(netdev);
+	struct gs_device_tdc tdc;
+	int rc;
+
+	rc = usb_control_msg_recv(dev->udev, 0, GS_USB_BREQ_GET_TDC,
+				  USB_DIR_IN | USB_TYPE_VENDOR | USB_RECIP_INTERFACE,
+				  dev->channel, 0,
+				  &tdc, sizeof(tdc), USB_CTRL_GET_TIMEOUT,
+				  GFP_KERNEL);
+	if (rc)
+		return rc;
+
+	*tdcv = le32_to_cpu(tdc.tdcv);
+
+	return 0;
+}
+
 static struct gs_can *gs_make_candev(unsigned int channel,
 				     struct usb_interface *intf,
 				     struct gs_device_config *dconf)
@@ -1755,6 +1835,38 @@ static struct gs_can *gs_make_candev(unsigned int channel,
 	if (feature & GS_CAN_FEATURE_GET_STATE)
 		dev->can.do_get_berr_counter = gs_usb_can_get_berr_counter;
 
+	if (feature & GS_CAN_FEATURE_TDC) {
+		struct gs_device_tdc_const tdc_const;
+
+		rc = usb_control_msg_recv(interface_to_usbdev(intf), 0,
+					  GS_USB_BREQ_GET_TDC_CONST,
+					  USB_DIR_IN | USB_TYPE_VENDOR | USB_RECIP_INTERFACE,
+					  channel, 0, &tdc_const,
+					  sizeof(tdc_const),
+					  1000, GFP_KERNEL);
+		if (rc) {
+			dev_err(&intf->dev,
+				"Couldn't get TDC const for channel %d (%pe)\n",
+				channel, ERR_PTR(rc));
+			goto out_free_candev;
+		}
+
+		dev->tdc_const.tdcv_min = le32_to_cpu(tdc_const.tdcv_min);
+		dev->tdc_const.tdcv_max = le32_to_cpu(tdc_const.tdcv_max);
+		dev->tdc_const.tdco_min = le32_to_cpu(tdc_const.tdco_min);
+		dev->tdc_const.tdco_max = le32_to_cpu(tdc_const.tdco_max);
+		dev->tdc_const.tdcf_min = le32_to_cpu(tdc_const.tdcf_min);
+		dev->tdc_const.tdcf_max = le32_to_cpu(tdc_const.tdcf_max);
+
+		if (tdc_const.mode & cpu_to_le32(GS_CAN_TDC_MODE_MANUAL))
+			dev->can.ctrlmode_supported |= CAN_CTRLMODE_TDC_MANUAL;
+		if (tdc_const.mode & cpu_to_le32(GS_CAN_TDC_MODE_AUTO))
+			dev->can.ctrlmode_supported |= CAN_CTRLMODE_TDC_AUTO;
+
+		dev->can.fd.tdc_const = &dev->tdc_const;
+		dev->can.fd.do_get_auto_tdcv = gs_usb_get_auto_tdcv;
+	}
+
 	rc = can_rx_offload_add_manual(netdev, &dev->offload, GS_NAPI_WEIGHT);
 	if (rc)
 		goto out_free_candev;

-- 
2.53.0


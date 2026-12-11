Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797007254;
	b=c/uWRRNhOpXLEpxcJ+NQx8Y9BjxLzvAFpE64FzdyskrW+VZR5GLQbZJl9oP2N4LGFixV
	 VY9HE/nUbM8/98HWQIaCifErVVdhlw9RtFkrU+dXugQoBzFd6pJH28ltUa4olbZrtQ9Tw
	 +tB/HAHD/8lc73UvrglRd6gDRdnoQTWJjB3E7TP4mOaw3ZRnom2Hm3nUBBfd7GUpdhjv0
	 FNDXWeVfSKHtPun5sZ9sEuYPOVF+NYkEMF7gcUZ5B2lbgjLnJ9yf/x1KyM/1FdSKpDL4C
	 XrVoqERe5rkgYVXJs3TytzJZRmBsL5jjKCHruGc8IxFnjFMHq5xPnWjxu/zmcEDS3Cw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007254;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=u+C+lENSJG9b8Za27YTGms1RouzC5cjl2SYGV55azVI=;
	b=0cns2DUZUz9xyxcyNcQ7pOOSMUQ7LrX42nvCxs87qhlrxuKTaGyw5lw8fFUTCGMtBYip
	 gTfnFsX7BrofLTuqV2/kxcLHMq+IKSyHC5Fivk8K/9D21vFL4SuhDqOQK5mV97uYAbcfR
	 9DCMf/OPhcMxuhAVsS8cfOaduPRxbkNUThRUedFX0qemCgG72PIBLkfZVX8ydetylfK/b
	 rSdhpWml1d6vvmIY5pktpCsV+w2ZWXbXs7n5+xePcnZp+hvlsjQJvCgPPHV/1RNEHVcLb
	 BoTBcGn4y5VmuLQvf9nV+fe1SoqyknANB82YK2UrIX9aimYIHP/AAa6k35oQvupyJFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=NUJ0zsl2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07944606A31A;
	Fri, 11 Dec 2026 16:40:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07944606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=NUJ0zsl2
Received: from pengutronix.de (p20030102af17cb000705791b5e148598.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:705:791b:5e14:8598])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 45E24200B4A;
	Fri, 11 Dec 2026 17:40:48 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797007248;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=u+C+lENSJG9b8Za27YTGms1RouzC5cjl2SYGV55azVI=;
	b=NUJ0zsl2PYh1Ih+99TH5dee/ub+lU7rQKT0+ssCHLG/eOgmtvKOKeLDS+Bng4gGIRpYK5S
	2iDTi+uQtXVYh9CKI7rAokJJTNc8EDAIEE9f6jerKAr3TRlznrioaCZiCfwFFTCkBEDIYh
	HEHBduDNBd+krjaotHP8itDqJwlEJ6w8oNSSGo+Ozd+v4NS8noZll5RpJaY3pfGU2H/BVP
	FfTJtHQwI+npAP95/qNrbtQ1p/NTl+FzYO3oH538DeavetFQPqaNK3TwM4KBJ2Rqw3Wj3B
	/zU3XF6e5e9EIGOyK6cGoPfg3lpnhr8QMJE0MnRoEZK4oJ2dvsUd56VC0305dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797007248;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=u+C+lENSJG9b8Za27YTGms1RouzC5cjl2SYGV55azVI=;
	b=QBqVmsuvL4nfbffSMO8QdQ5L8/j8rQPRnX6W6/ocdxFxu/XllTpzCL9xw8NJFpkaM1c2Wx
	T3c0qSzvkgpvyWj/hS9QXYwCQNysGfdNvjfKgxT56/3vP8lJvUPtTq2vIoybOPx6j5I+yf
	POt7g/mizAjIIqFtRXEBwS77JwlhxNGwlE7oj3KqW209Qybnz91XVlnx1Hpo6DIS/4ew7i
	jscRLhvsNA5Sm4s/UcCqms8Hc6ofrpFQNo2VGMe38Dq8DbnW6VJmr+spCQiIyHrHtkxAga
	sKrrlKtqcYONWZFNYxrC3eq2vEbCCS4UaXonnZvnzyOwchjNuKAHfys5sSgsDw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797007248; a=rsa-sha256;
	cv=none;
	b=adLpRNVUbAsTwQOZw2BId4syc0lef9kAu36OzEn2OlNpe6T5qAJuLh91y7o6hMPrhTVD87
	9v723vKHsmbR/hOPxE4SQY2CO8oYMN4vv1jKxWn84t+yZ/TT8MOIEvq9S4bIuRzKWJ5cKR
	F2kuUzRbsH8GOc1sqP0vhgLuW4m1TxrmXVkVCyZ1WfBk1wL9PMTkwv059t4ir/VQkUnd/p
	225W0niBYuShIU90cToHKIu/Yt7nRmPpYmoOc2nVzJjcWqphddUsIlFom9u4FilEc34+Lm
	yeBrm/Ko6crgVlpiI5FtAlooZJhwp19Oyv0HDkxEv+cr8RsQxMZH/7bbbHwX3w==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 10/15] can: gs_usb: replace all GS_CAN_MODE_* by GS_CAN_FEATURE_*
Date: Fri, 11 Dec 2026 17:36:40 +0100
Message-ID: <20261211164003.4117333-11-mkl@pengutronix.de>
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
Content-Transfer-Encoding: 8bit

The values for the defines GS_CAN_MODE_* and GS_CAN_FEATURE_* are
intentionally identical.

The device signals its capabilities with GS_CAN_FEATURE_* in struct
gs_device_bt_const::feature and the driver activates them with
GS_CAN_MODE_* in struct gs_device_mode::flags.

Standardize on GS_CAN_FEATURE_* to eliminate redundant macro definitions
and align the driver with the candlelight firmware implementation (commit
cdadf34281c7 ("gs_usb: replace all GS_CAN_MODE_xxx by GS_CAN_FEATURE_xxx").

Link: https://github.com/candle-usb/candleLight_fw/commit/cdadf34281c777740229b152ce928ca9a819d727
Link: https://patch.msgid.link/20261208-gs_usb-cleanups-and-fixes-v2-2-6425fe68619b@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 29 +++++++----------------------
 1 file changed, 7 insertions(+), 22 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index fb0cbf5e6bf8..683738a7b874 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -127,21 +127,6 @@ struct gs_device_config {
 	__le32 hw_version;
 } __packed;
 
-#define GS_CAN_MODE_LISTEN_ONLY BIT(0)
-#define GS_CAN_MODE_LOOP_BACK BIT(1)
-#define GS_CAN_MODE_TRIPLE_SAMPLE BIT(2)
-#define GS_CAN_MODE_ONE_SHOT BIT(3)
-#define GS_CAN_MODE_HW_TIMESTAMP BIT(4)
-/* GS_CAN_FEATURE_IDENTIFY BIT(5) */
-/* GS_CAN_FEATURE_USER_ID BIT(6) */
-#define GS_CAN_MODE_PAD_PKTS_TO_MAX_PKT_SIZE BIT(7)
-#define GS_CAN_MODE_FD BIT(8)
-/* GS_CAN_FEATURE_REQ_USB_QUIRK_LPC546XX BIT(9) */
-/* GS_CAN_FEATURE_BT_CONST_EXT BIT(10) */
-/* GS_CAN_FEATURE_TERMINATION BIT(11) */
-#define GS_CAN_MODE_BERR_REPORTING BIT(12)
-/* GS_CAN_FEATURE_GET_STATE BIT(13) */
-
 struct gs_device_mode {
 	__le32 mode;
 	__le32 flags;
@@ -1183,26 +1168,26 @@ static int gs_can_open(struct net_device *netdev)
 
 	/* flags */
 	if (ctrlmode & CAN_CTRLMODE_LOOPBACK)
-		flags |= GS_CAN_MODE_LOOP_BACK;
+		flags |= GS_CAN_FEATURE_LOOP_BACK;
 
 	if (ctrlmode & CAN_CTRLMODE_LISTENONLY)
-		flags |= GS_CAN_MODE_LISTEN_ONLY;
+		flags |= GS_CAN_FEATURE_LISTEN_ONLY;
 
 	if (ctrlmode & CAN_CTRLMODE_3_SAMPLES)
-		flags |= GS_CAN_MODE_TRIPLE_SAMPLE;
+		flags |= GS_CAN_FEATURE_TRIPLE_SAMPLE;
 
 	if (ctrlmode & CAN_CTRLMODE_ONE_SHOT)
-		flags |= GS_CAN_MODE_ONE_SHOT;
+		flags |= GS_CAN_FEATURE_ONE_SHOT;
 
 	if (ctrlmode & CAN_CTRLMODE_BERR_REPORTING)
-		flags |= GS_CAN_MODE_BERR_REPORTING;
+		flags |= GS_CAN_FEATURE_BERR_REPORTING;
 
 	if (ctrlmode & CAN_CTRLMODE_FD)
-		flags |= GS_CAN_MODE_FD;
+		flags |= GS_CAN_FEATURE_FD;
 
 	/* if hardware supports timestamps, enable it */
 	if (dev->feature & GS_CAN_FEATURE_HW_TIMESTAMP)
-		flags |= GS_CAN_MODE_HW_TIMESTAMP;
+		flags |= GS_CAN_FEATURE_HW_TIMESTAMP;
 
 	rc = gs_usb_set_bittiming(dev);
 	if (rc) {
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797333478;
	b=QPk1GjpD32VVsfz2wGNwdK/ojbmU0heba6+GHyi8aztjFxXCfLicDLz5r4v+Zi0SwmCv
	 JWr1UwkN1HgfMXwFFk5hk1OQRo6ryK4U3IunYSGXZ9Os2lRL1xP41hhvL/jOXjZO18w4/
	 iMtw7cXwJoU3Jla6QUIOIWGNOa+se2GZNBZOif35MuKfz113P07Uq5Z3sPjVMZl0N3C29
	 L+pwTIgWDLtetxq3QRPIxQ6e5uTLh8D/jlGVE2O+nq9+5J7A3nZ696/55t63Y+ko07pT+
	 UG/awlx31EsFEb18d46ZPFhYIDHGIfZttutrXh083sh3RpNGpw3KZFPx7b5xWEfKeEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333478;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=p6J0x/40X6F3S4xOSGF2Ko15kIBYEQ0sYinKDcMMHP8=;
	b=F1CAxKjHrpli05Xp7PEN1QUjZxk5oaEMTdOTTAX36fZJDRK3CsbBtelLTtbGwYeCPmG3
	 IE9yCwIh9N0pvctkx9dIbdntTP247tGfc6s+0RhhsY1XTyRg9ppdRDesGTElkuZV4Aq3e
	 WecisjkQggIwX0E8js6CdIEJr6LxZUcXbIdMUgHa+Jl7H1P2mWqa6Yi2M9h8VszxVM60O
	 xcWcL/vatRWHYUKINuaTnFudJ8kQOTCibrK+mQu4pM38bt18pbGoAMyRmuTIiCgCBegK/
	 NSbAnfuOCHE+koKpRwRbatqu/GWnIAs1Tn1OMpkgbIWyc+cRcARHUmyO2u2re1giySQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Lb07tCFx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FED5606A321;
	Tue, 15 Dec 2026 11:17:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FED5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Lb07tCFx
Received: from pengutronix.de (p20030102af17cb000aa232f5763dc5d2.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:aa2:32f5:763d:c5d2])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id E73A4201F7C;
	Tue, 15 Dec 2026 12:17:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797333476;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=p6J0x/40X6F3S4xOSGF2Ko15kIBYEQ0sYinKDcMMHP8=;
	b=Lb07tCFxSekiNEZW+pL5yK5unBPQ8tdCfwYq4JzoqQEmeGNP3prrQEQYD8xMm+K9a3MLF8
	I6PH/ftTV/J+VU1fSzHKzg0pMr8tyek8Jq4tuWEaZIcZ5h+DWIcHcV8twoAJ1QD7W/YadI
	f0gmsuBQIRBnDssVBkfPlituDcl+H9ye7fRqb15Nfr0tT2uPVjsXp+cIvbku8xN0rev7ss
	iqbj2R7kx1vTRletFaEo3wpRRdBAegVmJHFxNAP+EdNR6R5YLgzg+tdr5zBRTW5FCSKkKX
	UmfEEeZA4758qL97hkmgjkYD4lm+ZRjHBMB7HDEff5AS6tfjIfHVJwo1OIxmyw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797333476;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=p6J0x/40X6F3S4xOSGF2Ko15kIBYEQ0sYinKDcMMHP8=;
	b=DfidnRIPxKD7JLsGfeeGNPJqPkrkb0IGLEGwTOxXJkYUZMevslAqWyCkt+r2fWVejsHvkK
	tQpPVB3TvSBgIfruQe7thGE2CgCgRN59WsUKScFH0U0NQr2In63d0kmKtOLwJmSddcdi5W
	ztSQLE2cmUdckN1giWDBYv9IeDubPrQ/mgIFQO02bDOAWiNG+C1OifoOtSuqsIwyHBigd3
	C/DUjzXO8jXgiZ8GpaCcoBqx29baGXiYWvXsL4zVh1EuOe2JfO7VgxXfcX7cC8hbLLXlV2
	UW4vP63/RbcjHHUz7X1UttbeLhuefI00zyMMkbuRqYFwo19eXQ0YcTN73ctHqQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797333476; a=rsa-sha256;
	cv=none;
	b=VyFCDw+8F++Y38S9gt8UM9cpX5cQDmNzwsp7U5KDd6GMHdOYBg8R95k/32ZsudWV++UHKa
	po+5BON/tr0gQAGCKs5//GktLklwvKS6MuawxbOnXIJSUowN3EbdcaePgk+AcuLsmNbpsj
	wT1gii0/eR4sn44YK1hAdAYA7Su6IzuWlQveSyS8ez5Qwex8Ms9r4nA+gxUd+MD3EWeIK7
	+IlJXHePB5Z7kzTQ6SF+oGp1Za2t5RXLaT9bOm2dbqlqcH8lM7joazbEWdHF7048HYGFR2
	bUB3KsaNf6TVKxKYZ8rGtzIjPY7w3lIplq76a0Eze5ccGOTlZNt53bHptAs6tw==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 15 Dec 2026 12:17:40 +0100
Subject: [PATCH can-next v3 2/7] can: gs_usb: replace all GS_CAN_MODE_* by
 GS_CAN_FEATURE_*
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
Message-Id: <20261215-gs_usb-cleanups-and-fixes-v3-2-a090c9774d84@pengutronix.de>
References: <20261215-gs_usb-cleanups-and-fixes-v3-0-a090c9774d84@pengutronix.de>
In-Reply-To: <20261215-gs_usb-cleanups-and-fixes-v3-0-a090c9774d84@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=2779; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=xC9B/P7SgG8uFAVo1+b0YpQFIrQFZxhtHb4JlSXmaBM=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYshWVLxzwUntSPkv05MXGBJ0lkz6KcU6d8usEw3nt+wqf
 n+iU960saOUhUGMi0FWTJFl6Y8TigKBDqW9LxMmwcxhZQIZwsDFKQATudLCyLBq9pn/ujN3RVTY
 Jbufn+gexvhu50HWN32Prmf67rUVXyfB8D/+xp94Qbd99gZX9qfHsomfvjavou7MzPrt3xPO3mi
 zZ2IEAA==
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

The values for the defines GS_CAN_MODE_* and GS_CAN_FEATURE_* are
intentionally identical.

The device signals its capabilities with GS_CAN_FEATURE_* in struct
gs_device_bt_const::feature and the driver activates them with
GS_CAN_MODE_* in struct gs_device_mode::flags.

Standardize on GS_CAN_FEATURE_* to eliminate redundant macro definitions
and align the driver with the candlelight firmware implementation (commit
cdadf34281c7 ("gs_usb: replace all GS_CAN_MODE_xxx by GS_CAN_FEATURE_xxx").

Link: https://github.com/candle-usb/candleLight_fw/commit/cdadf34281c777740229b152ce928ca9a819d727
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 29 +++++++----------------------
 1 file changed, 7 insertions(+), 22 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 26d8ae3410f4..1afd7da18b4a 100644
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
@@ -1175,26 +1160,26 @@ static int gs_can_open(struct net_device *netdev)
 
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


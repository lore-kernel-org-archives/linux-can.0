Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797335610;
	b=dT2jgQjEVXVBoqat80S/fcolg7Gl5CC68yEezc+aT5m2wRDJY96RDjnw19kvePDa4Wcs
	 QPLSefrQOzMIceM8nQuGigKl6ntrDLmMQzXNZlc47UsVl0CpgwO6ZkF56BZ1gOhs09dx5
	 1qET5iIxSXIiHQ0kkz7YyrbW5MgIJzdq1TWhM7dSrKpY30Z9D/FW82yweHYpCsp5b6cof
	 mf74tFznbtpWBYg2LZu5/u3hjCbUfSnO/XNKvrejNVEHIOCm+CwnysWA6fEjznfiMe4Js
	 lUSHZKI/vNsv7C3/ocOPP48vyLhoZDW8FBJe2lwQhAerao/WUvxGLwvitHqNGZoFHig==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335610;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rI3UXJR1JoDtWAQrj5XGKHy7o6uNeG6CoChuh/pwSyA=;
	b=mBBkxlbKgcZXNRe0+2pb22E8b6ZM8tB6cTwupGqlp2+U7qxhIBbIqAKLfoE8tmYSc+RC
	 F2EAg2tz5khhQsY2PVi7yZoAdqg0hkiGIz2sRO0H2FqaNg+i6fOp//Md/K6Pz0CEUt2s5
	 L7+9QxkSh8thKuHdxl3PZYLODCUMOWklLL7Pp3ubilCoDaZpL7LywLKoE+BYBBfEATTxz
	 x4KYHHnH5EYbk3gDlwqAAYUDEgqZh/2zyefu/fb8zQl1J6A1b94kP4/PuOVayGZLERtRb
	 n0LC3rduv68UiiAwT467u/2ujKHXw5/dT+3+Zsj3HlMZTH4pvgvA0JRMRo9l3M2ZeTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="ZoWj/CK1";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC6BD606A695;
	Tue, 15 Dec 2026 11:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC6BD606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ZoWj/CK1
Received: from pengutronix.de (p20030102af17cb000aa232f5763dc5d2.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:aa2:32f5:763d:c5d2])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id E4CCD205C79;
	Tue, 15 Dec 2026 12:53:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797335606;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rI3UXJR1JoDtWAQrj5XGKHy7o6uNeG6CoChuh/pwSyA=;
	b=ZoWj/CK1/EnQn8dO8gf6VvZioMi1CWb5NEPfVYhyn9D3eZ/xu0oMiHvQGrrTFWUXZlwnng
	aXN7QEZpOP/pjIGFvI8a7PcVTTyADILDAaxTDbGOupUS647orm6U4pNLky2uo9TkAZUf7s
	yYl8yoStmc9/E0vTf7Q9nLDyRTavL36bf5HPzH2qKod5ICkRi09vHqcI3iMov6dhF8HaLb
	NW5LIasJfHQbV5HKgR83lghyYGskjgRW+D/o4fSAntZCnQ1bgsOyJHXSjjxKpCl5I02Sc6
	ngR+NHckrb3JZyyZtKb6EZ7qXwmQA657+f4f5uNqtZHFioFPVAFYofV6Btoq6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797335606;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=rI3UXJR1JoDtWAQrj5XGKHy7o6uNeG6CoChuh/pwSyA=;
	b=SBlUT5DthS16UoYNbmwO2d5RJL6iEjKmkJFGNSG7wep/G5moxDsAhoeGlbSgnJGQb3ZxJ5
	r85sxBVQxiWWO+JPacQMM7JiiIE0umxGA/Os/VistNNVDBEikoQ4htGW5vYhhgvngij4gY
	jc6YVDHgxdBL0Mwap9TOPfQNdd+D1n5Rij5pJjZIzjZkp7U1tNdnkkH+ITo1cYZB0jf4b4
	psiXtHUb2fwbTIeUz5+Kg5MLEBsLimxsQWmCQE0aNS57y4IlZaYe0AX39ns+9kYWjcBR+q
	T75u3+mgd1SA0YRenbBwQZG3JPLmU6KkdIX8T5Eh3R4Xp6Jd3vkzDasMuvVf3A==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797335606; a=rsa-sha256;
	cv=none;
	b=OcgFeUTE1YpNjfA3nwDhkCIqdx4oCa8iuNEvsHq8c3IDkjzHBUYTbUK31isox9lgy2aFV0
	CMgoJLNUER0XMdQvF+6JDliv2PBBEw9JcRyluyVoBSKFagXePJoVhIdAIEeD8WFLffP8uU
	2P0yyQEKOx/g7aJ8S731sUB6FI0GeFlg6VE7doWwAXUg0nvIZa4oCqlD1W6bbL0xHQUNdJ
	ROTkGDJniLW3z1WXo1Gxx3OImQrkJUj/On+NuFYzua8bcXiKxLpwBh1C+QReMMrIGeaGm1
	DdizjdFGRtL9hgLmAfx8jdUqgFQAPmFiv1pcFW1vAa1C2kMxSBO8PEs6wku76A==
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
Date: Tue, 15 Dec 2026 12:49:41 +0100
Message-ID: <20261215115321.429216-11-mkl@pengutronix.de>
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
Link: https://patch.msgid.link/20261215-gs_usb-cleanups-and-fixes-v3-2-a090c9774d84@pengutronix.de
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


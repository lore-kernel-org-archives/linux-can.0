Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796760810;
	b=JwHcyPscBW+it59DsgwZaJoR3XqQ8SIqevsJ/59r0F7GDE0dXP1S054Zg0k7SNxbW6Op
	 XI3yb7Awhld4n2VuN3UcrmclSxqKrPaxN6+FQPIzh/+H+wW+Qexm6S8Qzmzcg6CuGiA1w
	 g8sqt7nMvsrN+TSk/fh6LGBur3HP46bFmnRp3nT7Xwh2PJ83qkg/FXKq4oZF8Gqk+73tj
	 OVDTsl23MIuUbgfE1C8RKn3gL4Uqcvbb7pYxUwvDbJBYmpc94mJ6PFZ1yKREus45PWpyZ
	 Rh9DiKcgu8faWZUCA29HlUxdVlyY0a/gAQH/LLdqhK4FDmQ2pgo37+nm88g9T1T5c1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760810;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=aIKrAxNFqd8guksjySKUjDTbV1QKmrUdfhrQQJ6cdHQ=;
	b=twyas7dC44+229rbguuDfj/xepz50fnKTWTHxHCox8JHppFq8Vvq0LIzampYt2uoPrxK
	 Oye+JK1y2gTlri9UA5oi/BV3l5W5DfuKLa+AgLWTO3VuoPqGiVSfQyagWs5PBJEOCOoSm
	 YzOc7ABfrkWj3q71JdJTvehNONswfJTVK9yRfLFuESbdTQs+DcNvXq0kZhiOawwDFNt/k
	 fWF3SKRcgr9taMtwut1wu69fTa2X2dqHRwd65GaVFzxGwRemwKG5lJVsyijiwmeUO4GA8
	 JIEYaHo3DrRxb+5DzNiQiomAvAuWk0ygUNB76CnHV8B0ZE6GECIHBa+umjDjwQMLy2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=QucEW9dM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D0F8606A32D;
	Tue,  8 Dec 2026 20:13:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D0F8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=QucEW9dM
Received: from pengutronix.de (p20030102af17cb00a0c5f6d9cd7f933d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:a0c5:f6d9:cd7f:933d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 76319201B5A;
	Tue, 08 Dec 2026 21:13:24 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796760804;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aIKrAxNFqd8guksjySKUjDTbV1QKmrUdfhrQQJ6cdHQ=;
	b=QucEW9dMpi8NhOjbLMYEeIs9mSVeFTr943euRkL39r/gq+fqZ6Ql+7orbUOim4c5PxEzWA
	B1epL6FlkcX2kt8DsaTkiMo0K26NLYWzQE6Vuwpc5c/nTc2DHLrzyC59kZWrfA7d3ADECm
	ArfHg8tHDIsrBNFmtosBWW4gMqEZePQeEt9bYB71XWcxcXM5CGEBasd50ndoYMTJEwyC9E
	oIUf4juL6lE7mpNnZUCPR5RYlY5Q4rNJkIaTVZa6gpssBiYwOdRqjyvRQylXw6enc08w5J
	xvOvZjw6dSs+2uNXv7b3MbNUIF1zqgBifNOp8MuxO5ctCPKu4hwla7SOvv4RJw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796760804;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=aIKrAxNFqd8guksjySKUjDTbV1QKmrUdfhrQQJ6cdHQ=;
	b=KjeB5Qgl3JCXFYAL1cqstLY3V5MHlMCi8bnafm/gRgr2Gds3gIbHe/NnMJxQxJmQgP7uZD
	f4in5XBY2DhZswQFQP2insXnC6z4/+ikB9stTIJzJlIb+onu8YdH/dFouBaJP4ldovGER5
	d74x0oOfnaA7uzv8fpgtPB0pidUYg3SMMI2K7eFh71qYDw9E2JMQHm+DkjkLHZErHhMQWl
	GjCqZ0Y0MUd0ik7X5EGWOo2R+WlwUApIDhQ4LM4KMCF+BW3E95wg5FKmIj4PyymspVN2AE
	x1dKUV2VqOKe4S7/XMhAt4JGuMaYcYH4Q0bEw1h//6L18G5pd7IRdGcQseWQlQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796760804; a=rsa-sha256;
	cv=none;
	b=LL52Z4yKyk2dQ+1Z/VQILYULMfBEHOFWSlxQOCopaPIQSvowV0p5ibnVA0jnGf8nrLLkhp
	MP5c/3jAV+vpIvxyJubE2KEcgs+P299w1FibmzWV0HLXC3R9EzP6HtdlSMGXODWFHb10WA
	SU7beQwAsZgcekZcua7i8smlWVsiU7kuseBZPBvlppuAETk4bjsqtyZITSEF3ffSH0eE1z
	bTUIWxDSXq7RAEuNCAkC2g1B26OP4kgIAIaPGnOfpt24+3lWBM/ASoaa86VdqbfhZgI79D
	yeAz5R/c7UbgQbQty2QHb40AXm5IVIcfoGRRctO7C7swpg2x531bAyFwxbcBQA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 08 Dec 2026 21:13:01 +0100
Subject: [PATCH can-next v2 2/7] can: gs_usb: replace all GS_CAN_MODE_* by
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
Message-Id: <20261208-gs_usb-cleanups-and-fixes-v2-2-6425fe68619b@pengutronix.de>
References: <20261208-gs_usb-cleanups-and-fixes-v2-0-6425fe68619b@pengutronix.de>
In-Reply-To: <20261208-gs_usb-cleanups-and-fixes-v2-0-6425fe68619b@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=2779; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=Nxe4ndsZTq2reuRBSB41Y4PVeht0zwe9RKjhIAqCVFA=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsiWSLlx2MH3lMTlqYv1d6dufKEo2W5uu8L3zqLUu6axP
 879eHdzTkcpC4MYF4OsmCLL0h8nFAUCHUp7XyZMgpnDygQyhIGLUwAm8uk6I0NTVnTEzxmbmCO6
 lLlZNE/WTFqgbDn3ffcmpX/cBYWvp+5i+F/ct1qmfaGTmX7K0l+nw0/2cRXtljTw/bfOxf5WjkC
 ENCcA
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


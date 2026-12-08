Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796689352;
	b=ytPbM/fBkoWBf7HTzGcbQscCz4A629bSTsxiYkt9argM1OHICYwNQQc2bFX5UkCxFDoD
	 l+NUTsiPHEKq/pAq28dD4YaScG6bFAZ3R3WSYVu1zoEbcXTQEV4o3I1KJuKE5ZLmWtzbw
	 F86JItru7rJsK2VevLzYMWc2eBdAqnShXefGWFa1U0V5npqcvBxeA+HmW3R2EjXYn0Kys
	 1/Ja1MMK6LRYHbEEUWgPwgRae++IN3QwQstW61Qb+vyqkPZz4n3wU4uzrsZ32T9pXo9Vn
	 m+yMxNymO//Zno7D3+RqMw+cbQ1ue0PwwLhrFze5zPB1SjuWAqk3Cku3JtVin1HmK1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796689352;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=PDuMgbRj9m3quQOfD/sO4/GWzrFEtjN8Ilwv4OmRP9c=;
	b=dfGEJmGj2gMR6yWIA0aZ+sgXv2FPi6r2z739no0hPidA3hGNGb4HMtHVv8UA74+P86+8
	 oDK53FR0uCnEAWhaqigoY5a4e/V37xqVtfUrEQiQLlXeHkjB++DbOhlejw2qNAklW959I
	 BMyMUfJg25eRdVw4AluUwCxUmxfn4n4VfXkRZ0ZAhrtXpo2VM2VEzZUoCMsO3q975Er5J
	 YP2g0rFFK7IGkYEeVn6X+Na/OVAG6a76aUVe15a0FRYFo2MBLuLam/q6ek19U/hxc19hD
	 dko8FDdaXkcgaNIOuxwgQzSossKogAOFSWpntueNxtN9vugDaTCU/TZl3YiEiUsV34w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=dC0YZ4Yl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2F68606A31D
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 00:22:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2F68606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=dC0YZ4Yl
Received: from pengutronix.de (p20030102af17cb006654b2507a136b36.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:6654:b250:7a13:6b36])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id BBF9F205BD1;
	Tue, 08 Dec 2026 01:22:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796689345;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PDuMgbRj9m3quQOfD/sO4/GWzrFEtjN8Ilwv4OmRP9c=;
	b=dC0YZ4Ylj7LtI19nM7OPA5/tysh5otyIi4Gg+dLaH5Sjhyp2N9iB79UIT+wurbs4+Mg3Jl
	qtuEeM5dTFWoqQphq1RI5KVET1L9vU9chsAnv/MPXROhSciWsyRnAG3oIBlsEo8d9OLX+T
	VYuY20OCAm67SctTSyaKF1bUx3HYdfKvK+WtSad/zy4ALz+jdj0uPactEZDNIBGw+aNUkX
	XsBGAgDXUoIbr4aas+K/BHJDjjh4HiMwvjeNQB+AGlXKHulY00mnP9ewGGjApaB9O8tzY0
	pO7n4VE3F4SV6/YbkEVpIBrZmBxJ/S9LZ6ExF0G1INRWJK1oruoKLRIYZnJ/aw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796689345;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=PDuMgbRj9m3quQOfD/sO4/GWzrFEtjN8Ilwv4OmRP9c=;
	b=bpKninu0Qpfl7TcCoP8tDEPZae0Kl+0qBdVvOMoqFuBC+6Cy1V5tV0d0so2TVRlR4Ae/X6
	ZIEP3QK5Yfr6ZXytVnkXPBSb4ufS/oDlXXQZV1zvdaWB0LdY9dEDog8gyUm1O8MTdIS56Y
	Zg7FH5yes3iMTKHGr9xm4ykJBUHr307kv7ubr6npmASd3SfsVKFOS9NoEUlZj+vAwVt9ph
	OUIGrvw3AiA69FXBdG0jEhH7wpyTGAsWhh+U9s/sf+8ZWPCkOPRx9robrPXkaxM5YFknoa
	3fujBq3QroML3Wc5sNVFrINeZzt3vBzY4nZOchE/0XsnV9EckP/SOJH7n5YsEQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796689345; a=rsa-sha256;
	cv=none;
	b=Rm3Xt/UdVq16nE82vdvgIb5AZza6PdwOsDVWnYKELELx/ezyRWcoMTkO/8U/9zWFtfxEvi
	/VHAxOgC8WYhObYmubmTs1tvXgXN/RW1b7ryBkJ55ge9I27CHS5DFsFMY4uCZgF2Rf03oR
	nmQWVU+6owAAUfEkaWriLm2nmyTbb0iDydP4CShvJXid7rZsW94g3zbFSFn/SodQ7TRvmh
	R3MdFLZ/xg+0huMOmFtdMy0iV65TLHhqh6QVRjyKUmAL9A5D9IJv2cFQzVvcoKuADVCbU5
	AHsVLwOO90JFfcaVPRQSbCOQLpi127qyHkbS6gMmk7JYv+8XPZQxDVu7bNCamg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 08 Dec 2026 01:21:55 +0100
Subject: [PATCH can-next v2 7/8] can: gs_usb:
 gs_usb_host_frame_header_valid(): drop invalid CAN error frames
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
Message-Id: <20261208-b4-gs_usb-fixes-part2-v2-7-8ea2abd349a5@pengutronix.de>
References: <20261208-b4-gs_usb-fixes-part2-v2-0-8ea2abd349a5@pengutronix.de>
In-Reply-To: <20261208-b4-gs_usb-fixes-part2-v2-0-8ea2abd349a5@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=4098; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=xfeRpJyuYPiP5TIefYgfFhYNrXqjq/uRpfjL9CIIH2w=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsgW911RfZPz5v557q5rly/M8tbh0JrLsEbY2p3tV0R83
 JwFWSaTOkpZGMS4GGTFFFmW/jihKBDoUNr7MmESzBxWJpAhDFycAjAR60+MDMsNP2e3eR/wjX8S
 8yCN/+haaXZXsemOiWoPLSc9E6ueuYHhf3Vocv+n3RyH34vFcVueVu6cprsu9M+z+QsK65YvsS6
 T4gcA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

By specification of the gs_usb USB protocol, CAN error frames are CAN-CC
frames, have a length of CAN_ERR_DLC (= 8) bytes and the RTR flag is not
set. Frames not conforming this spec are dropped. Deployed gs_usb
firmware (candleLight, CANtact Pro, cannectivity, the original Geschwister
Schneider firmware) send spec conforming error frames.

The user space expects the frames to have this length, and the function
gs_update_state() accesses the data from the CAN error frames.

In gs_usb_host_frame_header_valid(), ensure that CAN error frames have a
length of CAN_ERR_DLC bytes, ensure that the RTR flag is not sent and
ensure that the CAN-FD flag is not set. If this is not the case, output an
error message and resubmit the URB.

With this check in place, remove the data_length check in
gs_update_state().

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261004-gs_usb-cleanups-and-fixes-v1-0-7b4b06244a77@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 48 +++++++++++++++++++++++++++++++++++++++-----
 1 file changed, 43 insertions(+), 5 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 54130a0b5f5a..4b14c6fcb5d6 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -524,8 +524,7 @@ static void gs_usb_timestamp_stop(struct gs_usb *parent)
 	cancel_delayed_work_sync(&parent->timestamp);
 }
 
-static void gs_update_state(struct gs_can *dev, const struct gs_host_frame *hf,
-			    unsigned int data_length)
+static void gs_update_state(struct gs_can *dev, const struct gs_host_frame *hf)
 {
 	struct can_device_stats *can_stats = &dev->can.can_stats;
 
@@ -535,7 +534,7 @@ static void gs_update_state(struct gs_can *dev, const struct gs_host_frame *hf,
 	} else if (hf->can_id & cpu_to_le32(CAN_ERR_BUSOFF)) {
 		dev->can.state = CAN_STATE_BUS_OFF;
 		can_stats->bus_off++;
-	} else if (hf->can_id & cpu_to_le32(CAN_ERR_CRTL) && data_length > 1) {
+	} else if (hf->can_id & cpu_to_le32(CAN_ERR_CRTL)) {
 		if ((hf->classic_can->data[1] & CAN_ERR_CRTL_TX_WARNING) ||
 		    (hf->classic_can->data[1] & CAN_ERR_CRTL_RX_WARNING)) {
 			dev->can.state = CAN_STATE_ERROR_WARNING;
@@ -666,6 +665,8 @@ static bool gs_usb_host_frame_header_valid(const struct gs_can *dev,
 					   const struct gs_host_frame_header *header)
 {
 	struct net_device *netdev = dev->netdev;
+	struct net_device_stats *stats = &netdev->stats;
+	bool valid = true;
 
 	if (header->echo_id >= GS_MAX_TX_URBS &&
 	    header->echo_id < GS_HOST_FRAME_ECHO_ID_RX) {
@@ -677,7 +678,44 @@ static bool gs_usb_host_frame_header_valid(const struct gs_can *dev,
 		return false;
 	}
 
-	return true;
+	if (!(header->echo_id == GS_HOST_FRAME_ECHO_ID_RX))
+		return true;
+
+	/* checks for RX'ed (non-echo) CAN frames */
+
+	if (header->can_id & cpu_to_le32(CAN_ERR_FLAG)) {
+		if (header->can_id & cpu_to_le32(CAN_RTR_FLAG)) {
+			if (net_ratelimit())
+				netdev_err(netdev,
+					   "invalid RTR flag in CAN error frame\n");
+
+			valid = false;
+		}
+
+		if (header->can_dlc != CAN_ERR_DLC) {
+			stats->rx_length_errors++;
+
+			if (net_ratelimit())
+				netdev_err(netdev,
+					   "invalid DLC in CAN error frame (can_dlc=%u, expected_can_dlc=%u)\n",
+					   header->can_dlc, CAN_ERR_DLC);
+
+			valid = false;
+		}
+
+		if (header->flags & GS_CAN_FLAG_FD) {
+			if (net_ratelimit())
+				netdev_err(netdev,
+					   "invalid CAN-FD flag in CAN error frame\n");
+
+			valid = false;
+		}
+	}
+
+	if (!valid)
+		stats->rx_errors++;
+
+	return valid;
 }
 
 static struct gs_can *
@@ -776,7 +814,7 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
 		} else {
 			/* ERROR frames tell us information about the controller */
 			if (hf->can_id & cpu_to_le32(CAN_ERR_FLAG))
-				gs_update_state(dev, hf, data_length);
+				gs_update_state(dev, hf);
 
 			skb = alloc_can_skb(netdev, &cf);
 			if (!skb) {

-- 
2.53.0


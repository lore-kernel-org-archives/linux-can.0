Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796681685;
	b=Gdw0U8OOGZsvBhQFg8nYrHvzHQdbjIX9jaWJE4MsdSp88QXr13wgzisHBxro4EModZs9
	 NAzvBp2hKVylxolT6+Ad420CKQJUuJn+SIewPYTMTFmSAp/kPyOCMhLTIpPrD2XZoe1K1
	 QDPscykkjN4Z5EgwN4kx9z4xkp7aU6QvwYnEOdsUQUCtXoFudwZLSI7y61ShKLsYTl78L
	 vwtTe6TOVAhYerNTopjQ1Eb0HwiBwWa3qriypGOkt1J8ISTmqurv37Qeb3r/gqDbiQPIH
	 jLh//caVpyWElp2LMXjcQ0ZcQhGEdpCTVnEU6CeEVmeeiDh/xadpGSVYzvIvZdyOUBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796681685;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ZjGf3RAWz4XP1nW57pCKqXmyQv4nLK03WfEprSwgATg=;
	b=tBHMOuqj24obezVbUJIqFng7PB29nIkgkGT6x/RqQaGku+cFF5hkyIq8c2helK0bDmfy
	 CZFjIAPufmrkYvcIPklGa1sBvM/cAS4ftMiTgg2T5lumh791W0bXf4Pun6fPO3MgcwIuF
	 XJuvbCm6Q3/n5LQpUgDLh2IjDRCuNLO6chJRzaZnN86Lrf6NVTYo1u8UrHwGg8S17HtC0
	 EiPRy7OWr4RqsJEG3pvG1GzkzonQyf5TqX6pAQFaod7jN4HQOXUVCy4Fv788lR3IQF1SH
	 FVPHj/7vqiVzQaF8gNaRIVor9o1OhhsYgf8w4kyLH2PbWGMZB+8XF/bnFwzFwwCgGfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=f2qZhHOH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74F7B606A32F
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 22:14:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74F7B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=f2qZhHOH
Received: from pengutronix.de (p20030102af17cb006654b2507a136b36.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:6654:b250:7a13:6b36])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 7C625205BD6;
	Mon, 07 Dec 2026 23:14:38 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796681678;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZjGf3RAWz4XP1nW57pCKqXmyQv4nLK03WfEprSwgATg=;
	b=f2qZhHOHp8dDGXCG23+IYqLgg2dF8DJcSeN19b2B1p/pT9Am62WkaX8lxgIhQkSj/DCCwp
	eE7AYgy0wGuFcdWrOErR3q0yFz+qlJuom8HVh0eXKbo9xkxoSJv6rMHa9KCTBEL74zDvm/
	EJQxl5ZXzNNoY2UCke8r/OiInNxt+8ZMqepDZGS0A3dbMOeAp/8ic0lY1p0+855NYJttyW
	AoRKCnB7InWcgK/Tlmt2N9WxXIhr8l3pEIsdliNDo8t4JdcfEcbWX+CvqxvHF+gS+ubPAP
	cwQz4Wh/BjkmeR64Kt0Y90xBLOdJHulxEVvtmNfddvSqNeSC35lQE6svVFTq8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796681678;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZjGf3RAWz4XP1nW57pCKqXmyQv4nLK03WfEprSwgATg=;
	b=QL8GaVKD5/3jO6C7G4dWgGP/P2du1I8N3OCTMCH6rdaAALJepBEzXM413lSho+nAvWzNQR
	95hRHSCTs8auea33pBfh90ZsVFPWZUXP2TOkxwjNDITFiZ6VRvhNvGg7gSwDmqR34GBA7I
	tEt+gzVchrvsVtXLfNfTwLenbTaK1OP8/ubgwyfzpa7jg6/mimaUlq+OX/JF6JKFYu7wdO
	eamWxgi8nGVVo7xv2pNp3DMTxH8ehYP6a8UllZfX7zOgMdwsSO8QRBxHBdGyyZdUkolMWI
	j8c2nBFToXv2GnZmMaap1sBkvuNdcEUTkU2FTzSuS4g0/kdQRPaE3ocWvuTDzg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796681678; a=rsa-sha256;
	cv=none;
	b=DMenzZEsviRQsjD2z2xmake5b2hChxZ/MYV+SsgEZMZCjhPC4BqaIK3ZcTV2swRkgXYOzE
	bI+ngi0x4oGBvSDDOd7ftkA4jdsvM3ViOv8yP+/BGoskbeW2HQdR2FMijoaTFe2XvG/nm5
	FbsJmoGK8sBC9bUlGctmZ8LfO4BTEUbT9h0iXxHlx7oDamaCGJEuIntXA4Kg1hSwJ0kyf3
	JFOyOX1/ujWBHSLFQQ3pKtqWFt0nq/kvI8D90AgGTNnALMPAGkQhpgJJNQeC0hga4zUje1
	SptkcERMqMRXA4w00glj9G4/xFxWIeenh3peZLnPQAmOvgJJdlbLQbQVDTJVCg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 07 Dec 2026 23:14:01 +0100
Subject: [PATCH can-next 6/7] can: gs_usb:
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
Message-Id: <20261207-b4-gs_usb-fixes-part2-v1-6-d416d3ab50d2@pengutronix.de>
References: <20261207-b4-gs_usb-fixes-part2-v1-0-d416d3ab50d2@pengutronix.de>
In-Reply-To: <20261207-b4-gs_usb-fixes-part2-v1-0-d416d3ab50d2@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=3353; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=vpspRTRjz78jg4qKEfm9A3WWen5V85inyQRS4aylFVQ=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsgW199YfXJD0zLxxo8LYq19tr/YMFtJ5U/ka+dp3PlKK
 q7ZybeXdJSyMIhxMciKKbIs/XFCUSDQobT3ZcIkmDmsTCBDGLg4BWAiO4wYGV58OFnCezfkw/27
 oe9U8yZdKGK6VbzoSPq9BdXz/E8s173K8FegSJJ7SuDP0m9n9h/YHiiqemxWvfOimLq8vLSmaSe
 enWcBAA==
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
 drivers/net/can/usb/gs_usb.c | 43 +++++++++++++++++++++++++++++++++++++++++--
 1 file changed, 41 insertions(+), 2 deletions(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 2b382341eb49..fe8f1586f7bc 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -535,7 +535,7 @@ static void gs_update_state(struct gs_can *dev, const struct gs_host_frame *hf,
 	} else if (hf->can_id & cpu_to_le32(CAN_ERR_BUSOFF)) {
 		dev->can.state = CAN_STATE_BUS_OFF;
 		can_stats->bus_off++;
-	} else if (hf->can_id & cpu_to_le32(CAN_ERR_CRTL) && data_length > 1) {
+	} else if (hf->can_id & cpu_to_le32(CAN_ERR_CRTL)) {
 		if ((hf->classic_can->data[1] & CAN_ERR_CRTL_TX_WARNING) ||
 		    (hf->classic_can->data[1] & CAN_ERR_CRTL_RX_WARNING)) {
 			dev->can.state = CAN_STATE_ERROR_WARNING;
@@ -666,6 +666,8 @@ static bool gs_usb_host_frame_header_valid(const struct gs_can *dev,
 					   const struct gs_host_frame_header *header)
 {
 	struct net_device *netdev = dev->netdev;
+	struct net_device_stats *stats = &netdev->stats;
+	bool valid = true;
 
 	if (header->echo_id >= GS_MAX_TX_URBS &&
 	    header->echo_id < GS_HOST_FRAME_ECHO_ID_RX) {
@@ -677,7 +679,44 @@ static bool gs_usb_host_frame_header_valid(const struct gs_can *dev,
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
+					   "invalid DLC in CAN error frame (can_dlc=%u, exptect_can_dlc=%u)\n",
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

-- 
2.53.0


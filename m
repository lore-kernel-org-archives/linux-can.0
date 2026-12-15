Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797316372;
	b=FZ7e7g5ZozmZ/lyO2m00InNTXsxBaVXdX5o6zaT0X9lGkdZ4xrvJhKP+YhyYhgdAduuT
	 fp0+xookEhl7uIuYKonti3VblrwZcvTF/7bn5VmTh4stqoeQlGqLUQ2nVTx2uV6vAwM2j
	 G20WuKTgvEay4H1GlFp5nHiqloIjscG1eRBcSNOqo3PYQ0MFILNYopLIdil7vYnr1hQoR
	 SjMEPGePs1KFmlvxSIjo3ulBfknr4QMZQxSxIZk7uBPcvotlue/MQhZwqzngrlf/greDg
	 Oth4MQteOsByt3fKywd4+Drxw4aBvI/sxmX0eik6xwHAkrVtVJ3xvnBAJj/YjVUdVlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316372;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ssneDPPzarPB5vHTUXyFRIlni4U/+ncfBjjB4sSI//E=;
	b=uPBb4/oNjw+pC7oLQJnE7f40RimqvBteUcKQxKSQO5HRpa6ROT9Gjb2tuT4uUiIntGn8
	 D637rB3hM81XbKO2yE1pH6BuLStyFo0SB6KQ2NgTIL0Qs9T6YbuXfoS1zL7oIunUEcfDc
	 MX+E3Dx315lpKSlFtsCpD6TPHzqlHI4CM+FKQ1TMJfWBDutO438lrNJDaktCp+Yzamhp2
	 Qq/kc7D4NiqAQymi9rL17LxIq+5A6dnRePBW/B8u0mbjxd8xjAZbXznXBoXYdK04iS9Bj
	 96mV9fnhEkbmu4xslBbVq2h2+7qR0B+ebzBNZaTLUiRaGjulyxiHCF1h9q3WXgHtE6g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=biQYrD3a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5466606A324
	for <linux-can@vger.kernel.org>; Tue, 15 Dec 2026 06:32:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5466606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=biQYrD3a
Received: from pengutronix.de (p20030102af17cb000aa232f5763dc5d2.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:aa2:32f5:763d:c5d2])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 45B81205C73;
	Tue, 15 Dec 2026 07:32:47 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797316367;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ssneDPPzarPB5vHTUXyFRIlni4U/+ncfBjjB4sSI//E=;
	b=biQYrD3aiqIj4hvNH7l+lfaxNzgFYpbGqgGE4lkUJ6zOCUq+HSbwzWcoBNzNSuySS6khVO
	YCqvYFSlZJvr9Jofl4b5dN9QMbydSn9nWa1F2qh3ZfYxcgL8hv0YgMZhAAkXCemzV8TF9y
	DANVNUu7G/JZpFLpRXFAxrN08QusfDIOqqLWH1MWrS08XlSg6Ayn7oRGZtvEoJQ81WEyon
	qKtTb4XG0vFzKOtc7m1P0b4f7KXzzg0JOROxTJ36FWM9Mdw026CYUSVlPW/5YcfLPTeuy+
	kOf4mvZ93plKSHv2O4pf3BEsRcejJIEdXfWSWPplGQ8Uwf8DW4RgPGoOn9cGcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797316367;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ssneDPPzarPB5vHTUXyFRIlni4U/+ncfBjjB4sSI//E=;
	b=G8yGZ0tRYl9o4IpPEFGpJ23qldDqD0wpSAPnTYAz+Pw5DhF5milQI8YL4reCwM+P/VcnFk
	PaBXTQcTpJu7BHPmjVOH8hvXuWZUn3rs16crbxhnJmRWNSe8lU0n1aQm6C++zKbtxhqeJJ
	9JOiDZHrizOJQ3ANKczQZMaDiDga/0nEwWbFGmxKNO7AAatiO7MIpqeqzCssrAgR8r3+ak
	TIn8I4Scu7fH40AMg1wefDagX+61VBAO6oElx+9m5y5moE93e7pwnV0+O7SCGp0lcMP7cN
	Wv1HaCVZiAURbvTmcmtew0QGKYJSbwoD2hL+Q6cn5ZrkrSQoyMo0OiSOscouRQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797316367; a=rsa-sha256;
	cv=none;
	b=Bru0mHZHm6Ty3u7W/RGNP4jmpjkyACjIBI0ybRBXMzWQCWvW5jwvwNcoxxiS5vbxKrBdSu
	IOHcsmPa68oLpvMjOB/1oXW/oZNVaKiXee1V7BtcQBJUSdrZ5xzFVPPyUHQOGe3RyHOlB+
	4FCO0JaKAdquZ7whrJOmalHBB7zk5ScknsR/BZExdREXsV8zn8GDzdUBhUWQhEpnkVPUHV
	Rbe5jJWyai5gQodSwPSg25FLOVwxtcgw/6OZQ4T5uU1EHSvQ1whX32eFmj5KC1wIrpSZsD
	40GHBv3Hkw4cRd3efMstFKhD8FbAUPBWHP0dfKKXjOH/B0hAcdDt6Yyt9FpjMw==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 15 Dec 2026 07:32:38 +0100
Subject: [PATCH can-next v5 8/8] can: gs_usb:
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
Message-Id: <20261215-b4-gs_usb-fixes-part2-v5-8-17f566434baa@pengutronix.de>
References: <20261215-b4-gs_usb-fixes-part2-v5-0-17f566434baa@pengutronix.de>
In-Reply-To: <20261215-b4-gs_usb-fixes-part2-v5-0-17f566434baa@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=1767; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=fA7/OabVmAnav1NyQWqtrpdlfE7ry2NCQBrbVIzq9w0=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYshWuM91I223feKej2ZCQfrnJ3x2Wte2p22ZwN9rOxluG
 uzoSTuZ0VHKwiDGxSArpsiy9McJRYFAh9LelwmTYOawMoEMYeDiFICJHN3J8Js9Wvrf2ha7Kcq/
 7jP5PLf70eg9J87W+lyc26TSe2U1168zMnT0e3POj579REpLSVQqtHvDwv956zJvzKze3jifS5L
 BlwUA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

By specification of the gs_usb USB protocol, CAN error frames are CAN-CC
frames, have a length of CAN_ERR_DLC (= 8) bytes and the RTR flag is not
set. Frames not conforming with type CAN-CC and RTR flag part of the spec
are dropped. For compatibility reasons don't enforce the length.

The deployed gs_usb firmware (candleLight, CANtact Pro, cannectivity, the
original Geschwister Schneider firmware) send spec conforming error frames.

In gs_usb_host_frame_header_valid(), ensure that CAN error frames have both
the RTR and CAN-FD flag is not set. If this is not the case, output an
error message and resubmit the URB.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261004-gs_usb-cleanups-and-fixes-v1-0-7b4b06244a77@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 7dc75bb52bea..8e8dbd1c0977 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -697,6 +697,22 @@ static bool gs_usb_host_frame_header_valid(const struct gs_can *dev,
 				   header->can_dlc, CAN_MAX_RAW_DLC);
 
 		valid = false;
+	} else if (header->can_id & cpu_to_le32(CAN_ERR_FLAG)) {
+		if (header->can_id & cpu_to_le32(CAN_RTR_FLAG)) {
+			if (net_ratelimit())
+				netdev_err(netdev,
+					   "invalid RTR flag in CAN error frame\n");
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
 	}
 
 	if (!valid)

-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797335611;
	b=WlBuNN1eYY9blEEeAGj1E0J935ke/bhm46vdsvIm593ZrumUY+rhFgzBHIJXld3dY+uQ
	 vmIsgJDYgZyQY4QYqfxfhMiPaqvAvBqz3AM9gA2jk12hOdr1lHCM0n7ihpMitzj0d0V9C
	 DNL+gYXjVs++BsbrInEXWk7eHdpBe8maW8YloPGbYB39++zZnMPHQjg0nZOWmQm5psjf7
	 y8XREaY3XPZp2cjg7UkXv5oU+fqNXi0O6/rir53xqy6XhFPbNBfnnqpTR3ieBQwEACKWL
	 isM56GAqkkSPuerSBFjqnfA74LS8L0J37XL8a1a8ofyv0PB0iQFRbzO6uWf8fEign2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335611;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TbJLpwufvHrNLGWqKmOKaoSPIyJDGnv4xCQLctfxMzQ=;
	b=drhr1IPfIWQe3c0Y2kFRN/QXZ2Sb2Q6MXywz3md3ltRHQLFoeUFGICYHbXkhMw7qlT1W
	 xCvEnteOFd6AHrUZsZX9fwqW9WGsaNyUKhsXf2lS2fUveGFwOIN//kjyYOV5P/2Q1tqoD
	 sUjgQthFOd2xzKhZODAlb3PrLrpUqO0dMgXKapsGVht5Pd4tg/A/LZx85bvMb99oRv4sU
	 7OhFaPejVo/5OZrJhLX6I1Khx5zlnpEOZIPnF2AnqWxUJkX+C0tUkCADwtwOizJ6ZJTEZ
	 C6bV2dlMKZX5/FJmAgBe8x9Ly41LdgV9k5TV8lXMwI9m+C8WDj2Y4i4PpZKKHFkw+TA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=OR+PDAJw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD0C3606A690;
	Tue, 15 Dec 2026 11:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD0C3606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=OR+PDAJw
Received: from pengutronix.de (p20030102af17cb000aa232f5763dc5d2.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:aa2:32f5:763d:c5d2])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 7C55C205C74;
	Tue, 15 Dec 2026 12:53:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797335605;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TbJLpwufvHrNLGWqKmOKaoSPIyJDGnv4xCQLctfxMzQ=;
	b=OR+PDAJwgY2m53Mc96DztlR6aSS4IebtKAtO1lPCq79sF9X3DOKf7+cEjQOSVB5jDzK9Jo
	FyeZCgD1WN6nvxWBkZOKPH9jbNXKNTk6LsYLowORacEHowlokcfLCv3VpF8TcQ4ncWybZm
	vaPPpbGwbbw1e3IAOdFkm9hCbsJsVR+vwfZM2Vsc/Oz/Rs9+UL73zCAP5/g6Smw/Yu2o/R
	Io5Cc2ztHNjPW/d4sPXLw7luPTt4viHVHVF37yEeplhjmEdZhG98iA99WMdWfDT2z0f+GI
	2CMZRmf0zAUQ428BF3goY9H+0jV3ZKSV4Eo8ilcPITaQVSQutx8F7JGZYX8Y0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797335605;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=TbJLpwufvHrNLGWqKmOKaoSPIyJDGnv4xCQLctfxMzQ=;
	b=SUDRqSvVBy4B2QXrAniLGGGSnHlBB5AKHpesGqXJQeodT3IPbbQImLkLf+Fn74cxB4lnRY
	xYVmHlg6s4B5dlq/NY9JpcHv6w480Rba3eS4rnbvAoeseii97HFcLqKhiew8Hovj+jEPhJ
	afA8rSvzz+VG1USljf4CXnpujEWf24Y4UDfnMrznhtG3uRurNmHYN5leL4OxwTyY4oDJoH
	g50JRpLOd+ICczI8KAUKpgeLxmyXJJe/WlTobzYHdwLFKgqdV53rBcvGLVSIzp2MpJIXju
	pXzxvsu29e+qv6lfJLzFVeZkjoqW2g5EcT2zqAhM/mPOD4FZIbXBRs6WGzlBTg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797335605; a=rsa-sha256;
	cv=none;
	b=CMPTKITe/KEyQs7dp1nr+0PF0wcDCfqjRFNSPuycsFxQivwmUwc840V/yxrQEt/lWdViNn
	3ZdGYjVWLhliYTxRR0kObGXWgv6gAZC5xYH6SFk+UjIMnTuBfSoGXCqcSvOZwliqU4qHia
	P8hnz7cDO+Goo4SjEp7s0ardLssxun89PVzWzYqOEBHcUcHaqrc6O+hxsNr+t5Xy+7A+tj
	IesjCWQBdvBaXgrgn/CPXkRF4hcRDNw6cgIQbNPHdEnLr968gwPacFsg6HVSBQpnSKGxef
	S4A84dBRW6U/IBDj1m7ssAnxg0mebRrxIEdNAmx3XyR0JrGdApLzpgysz2vN3Q==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH net-next 08/15] can: gs_usb: gs_usb_host_frame_header_valid(): drop invalid CAN error frames
Date: Tue, 15 Dec 2026 12:49:39 +0100
Message-ID: <20261215115321.429216-9-mkl@pengutronix.de>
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
Link: https://patch.msgid.link/20261215-b4-gs_usb-fixes-part2-v5-8-17f566434baa@pengutronix.de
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


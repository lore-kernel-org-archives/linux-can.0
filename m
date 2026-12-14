Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797286034;
	b=rXedqKnkusK+5oNyMF6ZRzW25NMODNiY2Kmoklai3AhLXArbqW3yhYk5B5fIRuIVcRdu
	 ruz2rmYz878jV980qamPefGQZTTl1ek5/OPsEdROLo6FHDPIsJk3jDc13rtOwbN0H0aj9
	 lSGSBwddrIR3guPNdUckSazuEiFbpg4HuuZA+hePZtvt7fW+uBi7qRD5ypl3BidRLkk+e
	 Oi45DYqTkFS79rMORpZskqAnJMhbHb5TugmbkwKiZS4MHmhdt3Z6aHlNSGWWd4zdz3yI5
	 txg4ggljvYJtA6Jdd8MqeGPpy0HjXr+m6WQZ/GO3sHK2UvwJmridMoUPU3h8MAEyA+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797286034;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=IUg+W5+k2oZQCNEy4VH8/ANEGzUlE4ot/FJ4jKs0g1o=;
	b=rL/lgs/EQSVmvjscrQnkfSpSRdUkEImRWBUwZ3StxrbRc+MiedQX3l6EmtcXMbsnDmut
	 KaEE94/qXqOmL0HdLHHiWab+qoZYVaxKVJRLvW9xBeM0MsObDKY5ZRbMXIohvoEIazP+d
	 BCu6zwJlznjg6ENEzb87rCHL3ruXMaLfxmTCBlKlrdTvW9v8R7aRq6sEI6pSt3Q50aXAQ
	 lXFTVQ7YsqPO+Hdw6u3V6rG+5mLYEsc04Mo3nkoIWocfVD3bw71osPOgFe5yu93RNysqW
	 ++dCilSMA2QjGqmHvFmWF3Qi3hOdMHuFoEyUYXvRTy7NyZaf3hgINwSyupl3PyIaMVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=BYkcD80M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCEAC606A31F
	for <linux-can@vger.kernel.org>; Mon, 14 Dec 2026 22:07:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCEAC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=BYkcD80M
Received: from pengutronix.de (p20030102af17cb009ed108b7efa8616a.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9ed1:8b7:efa8:616a])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 5AF65200591;
	Mon, 14 Dec 2026 23:07:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797286032;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IUg+W5+k2oZQCNEy4VH8/ANEGzUlE4ot/FJ4jKs0g1o=;
	b=BYkcD80MZGx3oi8loXFUWMYcPBEUmC/V9USCybLcgN3pnMfGYNRwRK+gg7jGBgg2aXdmpV
	gbDz4JWVNRHegSlXkS/yCSGWm9GQCN+ZkjX1oAQqTXvyH8jDqOOT/9sdX5BmuauhIq2uJ8
	TWH2DZTLM4+aDkD91h9osJiySTXd5eNSXwArXz7saIvjbYfYulUd+p0uYzXW/3TYiopszA
	ymiyVdUcvdxsfhhcYTp8y9ZHxU5ghVsAKZsr/5PBtf7O2H6uVWIkNsrZy9Bg0/QbvEpdzy
	EWS81OC3soNNvh8A0mugn7kcr7Ws8GTvtqY5qp62q/JVA81rlYiMRRBkReCLPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797286032;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=IUg+W5+k2oZQCNEy4VH8/ANEGzUlE4ot/FJ4jKs0g1o=;
	b=cZtIXFhb187DbdK4vLfLlbCIGmO753IHJlUjtSP/62BBGxkzndHywu0KGRHE9q8WFU4h8G
	kX37VKTB9ykUHdfq+a6cFMLGrHQx00F+Fn0p4SZ6dS2jqiVTKskpibIVtKVQLblHW0kWA/
	0zTyKbsPqY2JHD1eUKZMS2aj6gPgt1ndKoepMVOD30fIwjvpMpnWp1rKn4N6MMNihVHdV2
	9XYsY5k7V1EIKMGy8R4h7s15MXmV//jCXc3FykQyyx7wQy2wpgb1ab/klJvAsMXV/jkgWj
	brFYg01cuPPp7+eazJkVUyi4CX6SB0DlNY3v4cd5W/DnfrSjkVg8cC+nY5Eo1Q==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797286032; a=rsa-sha256;
	cv=none;
	b=gXhWmxi22NHhBJATN9f+wdLapmSf7mSs/4wjsJshmLbqhMXVg7EhddPp2dmiUzY6NIvxQK
	ptZs2I3LeeCJ9MfzoyZNC5GfxbC4Svxx1PA89FqVCSi2XbdxCLQ2pMtcTvaGYVwKmRaaTt
	fbWFmWCED8ojBGjCwEEznWOl3OcOBv21QfjmTv7n01MmF9SoxGtol6bqJ9WGGUkIFK/2cO
	2yPV8iX/AHGXlXjhlMmmf4h0SLeluGhZEPuIDwWQ2+d7y7OKSwrnTA3Q3cnL05+utPWLKU
	gIcfhdaekaz3X87YDeyQceiWUFbkLE7Rk5a9FfbIgADTGHAo7+sgcNWw0x9+fA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 14 Dec 2026 23:06:29 +0100
Subject: [PATCH can-next v4 8/8] can: gs_usb:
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
Message-Id: <20261214-b4-gs_usb-fixes-part2-v4-8-df155ed6db9b@pengutronix.de>
References: <20261214-b4-gs_usb-fixes-part2-v4-0-df155ed6db9b@pengutronix.de>
In-Reply-To: <20261214-b4-gs_usb-fixes-part2-v4-0-df155ed6db9b@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>, Sashiko <sashiko-bot@kernel.org>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=1767; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=ka519y66U4jWnhkJyAC89eAiOJhgklOvuAbJdEI3bvQ=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYshWyMipcmH+P/nHp4kr5irtaFg2M/RHWrZ0ltd8aVubw
 EpLJpHrHaUsDGJcDLJiiixLf5xQFAh0KO19mTAJZg4rE8gQBi5OAZiIgwQjwxurDkH1uJn/Opk8
 pG0SdweeCLu49Vl8ruqvsGrJBclsixn+5yXwLbtZ0iBSdn2X5Qk19see19VX36k4Y1129Z3vLs1
 SBgA=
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
index 8ae5e110bfdb..6c7b5aa5d819 100644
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


Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796762135;
	b=Old7qSWavAqELmZ1GMrthCKmPuomXrk7ik3yJWMr5vyJTcqCUIM+p9uzeYeC5pHIn6b0
	 GoTLohN3mGYfhigb4GJXZgKzXlF5/NaPIAndUkkkBokupZoqPxIVjJqC629WTiJMmoKwp
	 Oz/jzeCIN4Pd5VclJBktyFupznEl6Gv+pnKC6tKXioNcEQaGcRdFbT8OPNm20guinXWq8
	 YTEcTKANdSdCQU09eN7SHiAkLrZErPjZN2cYPSmEDg2S440cx48Nm6CSCTEatQoOUExL5
	 Qj3tOm9U4JqOT4RstWDY1+fYLMe60zeV+eU/SIc6HiEES9QsKXfI5Zx0b4ZPlDyOzmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762135;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+kms24XYJRhdu3cXtoHt1fAQ4tn3XSV3Zwgxo6CLE7Q=;
	b=nEUtoWVh8nsQyH9o9+9+dtxWepogx+X8AsTw1FWk/looUM8R9QuGN1X6Pl4E68+GBdR/
	 c1OHNsNB1O6IIMUw8MQKbrKYduYNHkRu4yggqtITM4Q+hduFG2Y6Uz6lyc3XmkP+GvVZD
	 1bd/lIyCSOvcyOpDSWmXC4uF13tREf3mnp4scpOqE0rwPGvYA3gEbFvWpnARU/Cn2uuAN
	 EswVX+aNDi5TJD/hMShDUjHEZtVI2TyKv/AO3TSuopeKdinhleXyqHaoIhQdrGAYVJndy
	 OGTdwzeJCNVDCWC7mkRGD0lEv68LSjaU8HdlxGorUA+syVF/b4KHN55WQF7VlGeLSTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=KIzSgLRu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 799EF606A334;
	Tue,  8 Dec 2026 20:35:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 799EF606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=KIzSgLRu
Received: from pengutronix.de (p20030102af17cb00a0c5f6d9cd7f933d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:a0c5:f6d9:cd7f:933d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 9E749201923;
	Tue, 08 Dec 2026 21:35:28 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762128;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+kms24XYJRhdu3cXtoHt1fAQ4tn3XSV3Zwgxo6CLE7Q=;
	b=KIzSgLRu0LRtfeAskk2+bYINmvP+ciBHoDIOZwPuv4sXJN1c464LtVH1I9Q/aUit1LU7A/
	6SryExKK46xfDXpaElABdxXKPAenNcRJd5p/tAcPsydpSbtK1qVJj5nBY03L02rDSItFVf
	A1kJP3Uz0f1V+PZZbVMZPIj5apH3FmjOvbs23IdoztDgh/wdkOGyCr1nI7ytccCR/s6pHO
	ynXgd8061zfAQT/JmtAFfDa8dCRcpsRRW0RQyO6s/QNUKrksi6EUPHALbdEXzkr85fozqk
	/djswf4eDdVvFJemAz9RiwqYE3SEjX1vW3QDeJxoHV+Px3ZUE/LQb/ANk3ZF5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762128;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+kms24XYJRhdu3cXtoHt1fAQ4tn3XSV3Zwgxo6CLE7Q=;
	b=Mz0fObU4RAM6Ccmd7IscnhBw3zv0tHE39tYIj4nPzRBZOC76A2K/Y6KemqCkPrewSdwE0m
	PuoH/VdoS4lhkDrGGBz0LE4oMpY4+Ms3PgrzrYs0j42OXClPP7IXLHK9SE4GuPiAmcydOa
	1f+cAM0VbTFG1Aac4AhrXMxg//xCqhBWJZgrq0WrlogRzsSwdMUSOCeHkPy7IMxynsEeaW
	2GwGcKEEgVbI2sT4le7KeD0oj2p9sI6MHwNHzIzqqohZvUR8PGIaG6isQFBblxuBnqsgvZ
	q3Hn7Xb4tp+rcNm/8SR3qiej7htw/aAJFt+tgtkRbw13wybJpO9NVLNdf7BCIA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796762128; a=rsa-sha256;
	cv=none;
	b=D4IPyXtmdQHgatGB4CdTDJ4NHtlVTGaKdBKAF8L7qSeDVEWlAcql26pEs6byCes5zr94wQ
	POmTtm9X56lZ2UeYQhQo31H+f/+b1WQWPxQZnuj9O1tMopwp4G+YnfiX++aEH4qJT+Mwqu
	kp8bKXk9CY6Iv6l884Eg8Rp+Kr70oOXxIGYFVmFU2ATlb5lRrA9S3wWc14On1hId0XL5o8
	kI3CHjmNWebGMh22ZDnge09Bk8ZVAD8J++DncraMBCfCzNQvbbUcfXQoGc3ntxuDTpn0xo
	5qcP1VIFn+BoO/jp/0Ej1Whv/zGQ7vGAQaGpqGwf2F4RdE0HSiw67deFqXvEvA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 33/33] can: isotp: introduce CAN_ISOTP_MIN_TX_DL
Date: Tue,  8 Dec 2026 21:30:40 +0100
Message-ID: <20261208203310.3507667-34-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208203310.3507667-1-mkl@pengutronix.de>
References: <20261208203310.3507667-1-mkl@pengutronix.de>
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

From: Oliver Hartkopp <socketcan@hartkopp.net>

The minimum TX_DL value is 8 and the CAN_MAX_DLEN is also 8.
To not mix the intention and context of the defines introduce a separate
CAN_ISOTP_MIN_TX_DL definition to perform TX_DL related checks.

Use CAN_ISOTP_MIN_TX_DL where a TX_DL or LL_DL value is checked and keep
CAN_MAX_DLEN for the checks of the CAN_DL of a CAN frame.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
Link: https://patch.msgid.link/20261208-getsockopt-memcg-isotp-v8-24-9048c0f3919d@hartkopp.net
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 include/uapi/linux/can/isotp.h | 6 +++++-
 net/can/isotp.c                | 6 +++---
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/include/uapi/linux/can/isotp.h b/include/uapi/linux/can/isotp.h
index 8b1cf7cc68ca..a4a325f0053e 100644
--- a/include/uapi/linux/can/isotp.h
+++ b/include/uapi/linux/can/isotp.h
@@ -159,10 +159,14 @@ struct can_isotp_ll_options {
  * rejected with -EINVAL.
  */
 
+/* minimum TX_DL value (link layer data length of a Classical CAN frame) */
+
+#define CAN_ISOTP_MIN_TX_DL		CAN_MAX_DLEN
+
 /* link layer default values => make use of Classical CAN frames */
 
 #define CAN_ISOTP_DEFAULT_LL_MTU	CAN_MTU
-#define CAN_ISOTP_DEFAULT_LL_TX_DL	CAN_MAX_DLEN
+#define CAN_ISOTP_DEFAULT_LL_TX_DL	CAN_ISOTP_MIN_TX_DL
 #define CAN_ISOTP_DEFAULT_LL_TX_FLAGS	0
 
 /*
diff --git a/net/can/isotp.c b/net/can/isotp.c
index 0dddc39f3ac2..4032f83bf36a 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -631,8 +631,8 @@ static void isotp_rcv_ff(struct sock *sk, struct canfd_frame *cf, int ae)
 	}
 
 	/* the PDU must not fit into a SF (FF_DLmin) */
-	if (so->rx.ll_dl == CAN_MAX_DLEN)
-		sf_max = CAN_MAX_DLEN - SF_PCI_SZ4 - ae;
+	if (so->rx.ll_dl == CAN_ISOTP_MIN_TX_DL)
+		sf_max = CAN_ISOTP_MIN_TX_DL - SF_PCI_SZ4 - ae;
 	else
 		sf_max = so->rx.ll_dl - SF_PCI_SZ8 - ae;
 
@@ -1261,7 +1261,7 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 	}
 
 	/* take care of a potential SF_DL ESC offset for TX_DL > 8 */
-	off = (so->tx.ll_dl > CAN_MAX_DLEN) ? 1 : 0;
+	off = (so->tx.ll_dl > CAN_ISOTP_MIN_TX_DL) ? 1 : 0;
 
 	/* does the given data fit into a single frame for SF_BROADCAST? */
 	if ((isotp_bc_flags(so) == CAN_ISOTP_SF_BROADCAST) &&
-- 
2.53.0


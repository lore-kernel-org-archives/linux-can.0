Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796895144;
	b=HIvoThwBVfA+JP2g0ty8p8cWCoudXw8l1b8NIZBUfa/idGkYNukopfYsIWROdcCui+rZ
	 zylh+s2fzlFpD5vkgXzY+Wsa8jBxAAPldhjvV5pAfzS4antleUkTgIOzgnzuC3uWdXOvo
	 Y1qu+a0JFXVPhQke5TFSZsQ+GRZua3MYgJFpFOHvDRd0GoVGzxNN4eudEcJ3Puzxz2q++
	 i7o1LBa9Uh2xZOBxQtcLd5RSPMa8s9qesqiufl+9wDabsX6n1B7MhiWjSvQxRI4QZpKxb
	 QhRYaynnL5TWEjclWOKc8rfgESEDt+5ptyo1soahpUVDzJdVjEQGd8SMO8xyJ/cVChQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895144;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+kms24XYJRhdu3cXtoHt1fAQ4tn3XSV3Zwgxo6CLE7Q=;
	b=DJteHEsZYTWPvZ+3kuzNQK0SFDGt+00WbZxN0P+Kbfz2dO04Q/uOc/yYYayUbSlLZDNR
	 lJVn+kDcKtgvRpW1ETnbjFiB07QsM7Lfirs1AzC96yU6ulmCDW9reLmBTtksxmyU6gQyJ
	 LJ40EiBCdgjhuHFaRE+ntqiWhDMZDIeiqXaOJq/CdFHr7+8LXI+r4sh73v7Q0z/8q3Bsv
	 4dZxVUPLpYhSHBa1q3w3jwbLACZoOoKEymCSNpqMrpBUf2LS67dcf5DlqVqmP39F6iNbT
	 OS4RRu7dRiguTxqnfe3+t97l5e0FvKDAr0HIIRc5hXGoPiEGEQaJS0fKBetc/wpGi0w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=OB5z9MK8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3084E606A69B;
	Thu, 10 Dec 2026 09:32:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3084E606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=OB5z9MK8
Received: from pengutronix.de (p20030102af17cb009256b99205af552d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9256:b992:5af:552d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 2B42B205C9B;
	Thu, 10 Dec 2026 10:32:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895140;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+kms24XYJRhdu3cXtoHt1fAQ4tn3XSV3Zwgxo6CLE7Q=;
	b=OB5z9MK8iSnebJcRu2HYyNTymhKdpHLV2EYIE6Uyl4dv094XsHHzQF38rYY5LfqADblxHr
	QT4/Jj+Hu5pAtZLICU3Zj/8LZ96nqaPOundL3HQIoANfro40iRi3miDn7nTVhWvy9jhwZi
	L3pUuhDMgg4pmm1kNR6+zxnFuQNChUYKohyV6Q4OXrFAYnSBHkTj1A3X/HyZzRcDeX3ars
	a/bbWiCCVBJSr6rACpydD9IPYf/elq8DFbLl2TVeQdFKNbA8naMLa0b11ad24ddsNZ5RoN
	+N7PEJ5QUlqKOFPGUdaWVuBHd0piHyAsY0iBpRg9MsYSNhvGkeS2poXLIpvy5w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895140;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+kms24XYJRhdu3cXtoHt1fAQ4tn3XSV3Zwgxo6CLE7Q=;
	b=B5AfRVGniXLCy0kFGdtat0kxYtZ3xV6L2I734NfxfLYUDASREN44D4zPMnwDMuPwWJHxYn
	Q9++jvJnmFGe7SCRs7a2oBXNbnbOef7Or5vO36dOmvK+unyPQQT7YL7lEyJZNeCUiTYxpz
	pCvqksgo3ZtWHP0S91uYNSH6jzQ3MeZg1UJPh8gkNDAKLiYfseVc2h5LldORxXlHtYAIt6
	f7LWC7KzgL24KK1DWOXRo7yF5l+ox+FTqp/vzFS5dILRybGaTdJ85Cd9yFw6QkPoGqU6W2
	aEYe6Sf+8RYnjCmwbIs8+XtVek1MbYEpWoRQj00hnfj2uzzffPMhvuZ5xZ3xRQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796895140; a=rsa-sha256;
	cv=none;
	b=XQ0ZqpfE4zAxtCPGx4m7b7HEiRCs/Dd/pQ1xGCtGONkIrsWSi1Ta4QCZMR7GcP2EV1W2C4
	EiVCmajW/m5LKZvTmYFn01XBAMVJw9s5ZGkih7PmvVAmRTct8JPtxh3DprbAJToZKv3fxQ
	3lq4HPoi0STv8dN55Ioduj0kZz1ZZeSUb+y+0Y7lo4BJBJECTpxs4MiZWAgCyKP8JJwX60
	bc8O3PTIS8UUG4QuMNulDta5zz+XP1l+SKe2yk6Gt0rncxUGrhsHcV/XrPJZhgaIHMIqEn
	sg9dLDkKYURUaifWl/1hs2TpCvdw0o3RDDC9H5S+rx7AnTKlD4tVrq4eNaaM/w==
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
Date: Thu, 10 Dec 2026 10:28:05 +0100
Message-ID: <20261210093211.3771009-34-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210093211.3771009-1-mkl@pengutronix.de>
References: <20261210093211.3771009-1-mkl@pengutronix.de>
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


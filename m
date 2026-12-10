Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796895142;
	b=nCKDlkt/lqfmo3f1YxYB2jVralOED8qZ/fRhzWQFmOwKfdGzOjfjDYhnVPlthztPqxxw
	 dDopEBGqGNNqAh6to0rwQ7qCg1hK39albBGyMUfuCsqcYH2oZNJigQWfjz2sGBVUOIdZ+
	 CAwuA6aZk89DMFEQUvgh/FMCQPgqNuj/+enNqUFfyQ+NVC5FgazUd0ufIRQIL6RtvbNzD
	 Ne9avgIfFWN7mwDkVeGhVmr6Q+i0mZGLsJ3fjXnpiLnRoVMhKYb0u6X1Iw5lkL/Q0yW6K
	 gx+TGBOxnTrL5DkIpLwQCZHmShymZVETiQigqyOU3BYG5X/24aKMh3/iOi1Xw9iiUvw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895142;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8V+R8nOwm0X34f+nanwy9vnERqgUassNHWXABvVLKaU=;
	b=M324mgxynLF6fjbeD6Fgphic6x78EsgHevNqneY8v3ZO+PhlA/NZNNPbNfnCvpy0OX9o
	 lQcaSIbu3joGcMN7WeFcBHzG6tR1Lq9ffqbqzzSc+RtzJrkcPu1yWzmTRaIkkMqeYn25G
	 JBv85TNJFr3Dn66I35A0gAqsF+ksc3DlMK50ls0UYG/O4yU7mVXGMmnusxe8sOQENBO2B
	 yPiKdnKhEAyGaAG6SKBEpoSv3EEodPK7KbmmCNNFfaiTwjCqpsVtoTgwJ/XmZIW9iS6ad
	 rFTiIyFyEuTnz8NSzrAb6oNMWsXc59qVyYbE6+d7Iy1QGsxu6WsL6NML9ZRnhi18Vrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=IQ8RlkPm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F6ED60A260F;
	Thu, 10 Dec 2026 09:32:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F6ED60A260F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=IQ8RlkPm
Received: from pengutronix.de (p20030102af17cb009256b99205af552d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9256:b992:5af:552d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 5EEC5200207;
	Thu, 10 Dec 2026 10:32:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895138;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8V+R8nOwm0X34f+nanwy9vnERqgUassNHWXABvVLKaU=;
	b=IQ8RlkPm4cBjdSkTAZvcxvx7Fswf6zv0ygv/CdbX02EP+J1bhATO71OirX8LtqSZDudKbC
	q06/11XjGLNYzxzLolmipB4jPwLQ7Hnl/1Hg3LfhSFBbb8mcgmim7udoYXJ7pUnjHRxC0J
	jmjVIj5IMMcPurphxotm3G8sjBySF5amZWOTJr0KfWBvQc380L2dNhNY6WtrkV9LklvbCB
	wHtvZKfsRZe5d/0UCqP9qzMKf/ce304620rHW3K+MpM7wlUM3Bpc0nzju9kJR67ygfRsry
	NxSqbThNBQHG5JBoFRWSechPX1QjUYDssktAdn3SM0WmWpmbnwiB+aeThLz75Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895138;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=8V+R8nOwm0X34f+nanwy9vnERqgUassNHWXABvVLKaU=;
	b=DbasjgjD8nvWX0JLKrFklinyLAVii4jx9KXXUASv9IF70kwTy1q+nFBc/QqhXdk34nAj57
	GhfjpDYwfAUIXOhi6261BjYz1ug5TxZ4y8yl9YV4z3ywPnVmChgDbBPy/LFUqCvsrLSdUT
	glMVWTZN9RK2B8KHlypFMQEVQ61FGG4BZ1SyHfjtYPNYXK7yx9SIuV5FRMFft07kagxzfj
	v5zDDL9Qv1YSpwl6VixhJtfbs9oFjwMSg10LkXoA8qQ3FkftAKZgR+2w9eq6X1QrD8HZYJ
	ESi+OftG6/wiuyuAMq4e8nkwagtgaP+ELMIvaVLBJfUOdF8gU+WoR2aQv6BwZw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796895138; a=rsa-sha256;
	cv=none;
	b=X6T3EW/garWFVRxlAnb7rK8JJV5zofyrxFIe51ExpBh5pYGHk7F/NFcCN9KK9f1ln1DxOC
	Yg5CtdkZUa1e7HsHOYXDfXwzx41b+l9CH1Glx52gOaFgD2Zb89Io3AwDbHUtpA7KxeFJNU
	89tDaXteCM4LrWss6Gmk+22niUQt8guCgxA+tQD+x6LFAvO/ROBbTxLq7ZZ++shCCcQmmF
	2565iUBglRVIXJoXcGrB1F8hLaiTrMs4fBdMshRgv4l6LaxrQQGdwLNmoEFIQD0/UPf3Qp
	ReVTp7zYRD2zecMFp+xk9TVXqnDe7Dw4M6XRPfCRA2QJKF5daAU/slgK32UJ4w==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 24/33] can: isotp: check the minimum FF_DL
Date: Thu, 10 Dec 2026 10:27:56 +0100
Message-ID: <20261210093211.3771009-25-mkl@pengutronix.de>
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

ISO 15765-2 requires FF_DL >= FF_DLmin: a PDU that fits into a SF must
not be segmented.

The rx check in isotp_rcv_ff() added a SF_DL escape offset for LL_DL > 8
on the wrong side and only rejected FF_DL < LL_DL - ae - off - ff_pci_sz.
So it did not even ensure that a CF is needed. It accepted FFs whose
FF_DL fits into the FF itself (e.g. FF_DL 6 for LL_DL 8, FF_DL 61 and 62
for LL_DL 64), where the receiver sent a FC and waited for a CF that is
never sent. And it accepted FFs whose FF_DL fits into a SF (e.g. FF_DL 7
for LL_DL 8), which a compliant sender never sends.

Check the FF_DL against the maximum SF_DL of the sender LL_DL like
isotp_sendmsg() does on the tx path, so that both kinds of FFs are
ignored. As only FF_DL is on the left side the check does not wrap
around for FF_DL values close to 2^32.

As only FFs that do not comply with ISO 15765-2 are affected and the
copied FF data stays within the receive buffer, there is no Fixes tag.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
Link: https://patch.msgid.link/20261208-getsockopt-memcg-isotp-v8-15-9048c0f3919d@hartkopp.net
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 net/can/isotp.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 8431a9604a91..3acbb806ebc5 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -598,8 +598,8 @@ static int isotp_rcv_sf(struct sock *sk, struct canfd_frame *cf, int pcilen,
 static int isotp_rcv_ff(struct sock *sk, struct canfd_frame *cf, int ae)
 {
 	struct isotp_sock *so = isotp_sk(sk);
+	unsigned int sf_max;
 	int i;
-	int off;
 	int ff_pci_sz;
 
 	hrtimer_cancel(&so->rxtimer);
@@ -632,10 +632,13 @@ static int isotp_rcv_ff(struct sock *sk, struct canfd_frame *cf, int ae)
 			return 1;
 	}
 
-	/* take care of a potential SF_DL ESC offset for TX_DL > 8 */
-	off = (so->rx.ll_dl > CAN_MAX_DLEN) ? 1 : 0;
+	/* the PDU must not fit into a SF (FF_DLmin) */
+	if (so->rx.ll_dl == CAN_MAX_DLEN)
+		sf_max = CAN_MAX_DLEN - SF_PCI_SZ4 - ae;
+	else
+		sf_max = so->rx.ll_dl - SF_PCI_SZ8 - ae;
 
-	if (so->rx.len + ae + off + ff_pci_sz < so->rx.ll_dl)
+	if (so->rx.len <= sf_max)
 		return 1;
 
 	/* PDU size > default => try max_pdu_size
-- 
2.53.0


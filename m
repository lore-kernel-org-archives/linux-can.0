Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796762096;
	b=Vr3cC9RB6z4Rhagws78kasR+WF4nNbgbn5AAmpVEo7gU+vwvYlRrfGYU89bCdhMWkx0F
	 J1G1kGj7lkY65en1oFdh4c+c8p+pOJZzQ2Tgy7lGqEeQBRLTEOfWB1DeQkbhxIegQKBkh
	 nx6yDAb76eGfe28E6bR2X1r3vpoAVGsDQ7HoRMp/XWE15YQMLr1hFd86+I86gUd0IYf16
	 5p8VQFgclPolWeqAo+GifAqYk3+Xl9PvetoVB1UFccAj9BEKgCjk587CHSXXqcbrTAZ1W
	 Ivzd+S6r7h0ckeXxR82xx/NPU+gBJ/ss6xUy/r7OPgdb8mwywjQ/zVccs+0QQ33JWlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762096;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lQhSErtlugGNBuRO6w+hMTQoN3QjMqVj9NKGcZIOWG0=;
	b=ZXjE4Z+r+TcjzKYQ6RymRwXGbn1ORxJau9jF1m37rsZ8VIt3v345MXRE5MEfrEeipOYe
	 3mxjHKdOE7MFY8Y8iJfIXgGkbv2D9twmMmv1uxKHep9lIX8DK2DlyzwDTCEHKryWKJcYT
	 aP32FQS5GUdO8PNu666YGOt0H1Un/vjS9fshJeMo7Vm5Xa3Wag3yuX6k8pgHNZ08bq6/x
	 pRS7yRZc8S1xQP14pVK95RNplV9AHM4k6s+dARu2oB9nx5htV4A8nIVmeFtgHiWE3Ohys
	 xlqqYrCmUzPDRWoHm2DLakDOZBs5m2qIDUvgwHTo9M353GmxQgSrHz+dg/1WCVafr1Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Zv1s8sEK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73C7C606A68D;
	Tue,  8 Dec 2026 20:34:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73C7C606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Zv1s8sEK
Received: from pengutronix.de (p20030102af17cb00a0c5f6d9cd7f933d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:a0c5:f6d9:cd7f:933d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 88EFA200207;
	Tue, 08 Dec 2026 21:34:49 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762089;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lQhSErtlugGNBuRO6w+hMTQoN3QjMqVj9NKGcZIOWG0=;
	b=Zv1s8sEKMF/Y1FZM4v4Wz251DZwhv7IyiNYUYHWSWCI4Z3Pn6jUc7CGNRzoFFzr138XCHH
	x48YHOmJhOdf6MUJwGlreqbFfrN0TLN4lLKIu4UmJqB5LIAl448THnPuOLdPdBwEZpS+UY
	UD3TD+3jVoTT/aU2VPDLXHMHdjmOcKCXdM/JzKXoQcLFjqdbyJ5m6cmXvQjPYahuW1esD9
	BthufFa+dsyQZSLnqrenc1R88zd7k/dUmM5XdLWjYv/Pd1zlpFaT9+zy8Q2ouDNzRO/JMm
	P04JWPHlMbq1ppnkyhuqA9JAMD1gxz+qSHN4WQ6PEohuvbHVnPMjO+/LxntFhA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762089;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=lQhSErtlugGNBuRO6w+hMTQoN3QjMqVj9NKGcZIOWG0=;
	b=f//0g5ACdoVwjz0efQ9/rkpu+C7SJiJvM+tspr9pN7V561cAfH73CbeRv/yym2mBM3AT6U
	12GKUAxsUUzrvL0OmSEzbVnh9YfNNtqxRXNYtCpzCgt5MJDuh6MODP8xKufja3/ksn5IiZ
	fTsKpuEL+Hhg2Hyxj4/UgU/xgARvsxOmyfWqscoHSHJQ0ToPLZo07YVyrzl10dVKVfklLM
	ty7pNiEmpWEwK00Cbd31HTBCcAXO4JtWbaB5bqiKHTeHJ8sK/vF242B7WPupUW1KqkGQMU
	eZZ9vm2sLpdlsBxHFvZm004ZAupEm/FwFcUoIyYwF7IoY+L6bUriMV0i9NrpqQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796762089; a=rsa-sha256;
	cv=none;
	b=PUtU+eFsQEQg+GG6iZiRx0wMhCYgIqVlOwsQAw1ILfMFTKyIpaDed5NHYxBzyWUe5FKyG+
	TD+FIsxljb32GTPTvy+fwHNFPMVSvgCESLZ5kI/A3AwTMKON/aQO8GEa+Bth8EWAzJE6f+
	AgoSKwDyPNk5zmUt9j7mBcCIw9GeyVGYi+CDb/vWJ8w/6okMkLVVXOqOf9VpTSNXffnk+5
	dDZCWGKOF3JdCOVQEd8x4sMTGMxAGYUAjkCnksvpNwmuJyLLc3f/68lNC1Z8a0qRKqCM9Q
	lCRojJi65ZL4VG3VckGnzvcxYf/GMnCjesDowYx223mugdzePhgOF0L5aq04yg==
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
Date: Tue,  8 Dec 2026 21:30:31 +0100
Message-ID: <20261208203310.3507667-25-mkl@pengutronix.de>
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
Fixes: e057dd3fc20f ("can: add ISO 15765-2:2016 transport protocol")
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


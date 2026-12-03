Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.165
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796298966;
	b=q4Xadm5yoMCgQyGLGpH/awmh8fBWQZoTJvmTAvI0EyqTaN6eYv0tcEjuwaxL+yQhaP0q
	 tAFwV3unDnLneM3FTxwFHcSNWhXI7krBM5teGcG4+AqrIAIA96WA8GkU3OaV8yKPxRDsS
	 zrTb9FunXKg6Qf3rGM70eCwSQOFsYqWSufzYaZphgnySjGl4vML+A2e9Cr2XzN9BNfHJf
	 FkTPJIPtTCs/ZQ2XuwfmA1nqM761UuS5QuVPYb5736sQjlhrFgx997zCDzQ+TQCaYPucM
	 HVWr/mjigh2kuQrJjHvSCTV+vT/LMLspdkfItLUgVi3s7+JygU2mIn081TDfjcO+6pw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796298966;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=a03B68cgi2KgV4R0wm87bZtZIICt969uAFdW2pVADuc=;
	b=syliEn2Nu8yRL5n2Eq66Bya+WJLf3LMD35jBE3BKZyuutcxlL0gHGfjlPq/DB6Y/xaNL
	 NbWHIq74iOoY5elKcJTKzmaq+XrviKvgx0TzY3oUZ9pfp05xwu6Gss2oZaplILc1h6mUU
	 AMuM/RvJdgKvsHA2s0vlQ5W4KKaHPg9l9upDqQVFnhJCnTXvnzkpIQpinqRSXED5j0nPT
	 61a7pVwLy6P42fIVZEJn5nk4dD/EHKOk2Niybxu5dtYrwAbuJGYS/eum26/EAyoP6Pvhh
	 L8U7fffg2QSDmR/VCc9VxiSFYJCbPb46A29BzTv14bDRQHkEtdk7S2ddaqTKTeoid9w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=EKJKxtxP;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=pubtaruB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.165
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [81.169.146.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67975606A333
	for <linux-can@vger.kernel.org>; Thu,  3 Dec 2026 11:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67975606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=EKJKxtxP;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=pubtaruB
ARC-Seal: i=1; a=rsa-sha256; t=1796298957; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=EaeNdl/hCDXS/sX6JZsJj6dUBr3oSWJosKeEbEOVFW/2a/oybEEl5/dUO0qwyzWQCS
    Hmw7DZLg7fQNbaOzXN/03tsJEaM1heVe+C+umGgNmDkX65fq5bJhkvBHY/T+9Vt5sLnN
    T4izG2367SaMITHOhsaTPVSKCRSqXQ/iXOGDATe9jLtMvuacQ7gpJjWD5qIcP1xCrrQo
    YoPncBbyOjBip7fsnjEsAWD4/EYWloDOFsB2xWlGOCiGJwScE3xsBjBVw0rauFIpRV68
    yC0DCgwOlHGyELr10GjhaUPZ6pl3tWtn3Obj4Pj5ljvRcH3rUL9GA2VLttyyWnJbRIpU
    huYA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298957;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=a03B68cgi2KgV4R0wm87bZtZIICt969uAFdW2pVADuc=;
    b=nNMtFdGq4o9Z32F7GF6W/kNwtihNpq8pVlfMswyQjFvZDe/zaAhxkIyFsSK8xgGBMh
    DJVna3wh9yLahWJ5twaGOqmF5oAJNNegZFlRu2sYFjG7SnhMQv9BbgYqj6j7nT0n91pU
    rxZQverRyM4C57CA4KErlyfktG1wj1KrRKMe/CLJU5sDAA72QtnYI/NtYjiCvZfBy8My
    jIGrPX9NGHeClvaT8RqUsimp75jO/uITzHhz5kU+L1Cvsw8zFlltPU9YXpya1vQCuErY
    WSt3qzDqu/rayJ4+C0HTZJlk5TPqZycg0Jwd3xDUGiplklyf7g0f6/r/6NByHWjISPEA
    WzfA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796298957;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=a03B68cgi2KgV4R0wm87bZtZIICt969uAFdW2pVADuc=;
    b=EKJKxtxPmnSgwRYoZryb3mC9qHMVJRMRGTWcMHO7suLTzURPmszMc446iD1Jt8+Txh
    pd0Rz46jOI8BEZOtlnmrQCm3aneECa+NVYQj9USPMPA9/vRMvHiUIXUTvDhHxsjfa22H
    dEEy2QhtBMry9IGkl+jjthlcNVYeyewEnCagUx7+bVaMhfsO4ybfArK5BDq0Y0SmVml2
    /MFHVmtksRrGroh4bk8X9tXuvnu+uOehE1wx/VDwOL6oFcyLrAS7+Jgw5APiCobP1+Zk
    t/5HlVQ/0L6op9wxn/dtRjZI3pUzetbbPP0xlWe3RxRSZ2OOCvsU9T5XnVZFmao6meVZ
    ukJA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796298957;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=a03B68cgi2KgV4R0wm87bZtZIICt969uAFdW2pVADuc=;
    b=pubtaruBst0Aw+IfWF7aAyTZHLYvgdQGBwGmp4rMWrgAq8wfe4ah3XuKmyJNONIq5n
    3R1hfMvdBv7nBSygWmDg==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B3BtvSQt
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Thu, 3 Dec 2026 12:55:57 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Thu, 03 Dec 2026 12:55:54 +0100
Subject: [PATCH can-next v5 04/24] can: isotp: do not send FC.OVFLW in
 listen mode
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
Message-Id: <20261203-getsockopt-memcg-isotp-v5-4-bbe89b3d3b71@hartkopp.net>
References: <20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net>
In-Reply-To: <20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796298956; l=2229;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=oUcX2pT2VzmPTRWV2RRkYVOQnmm24PLB+ccnl2zawJ4=;
 b=+JM9GS4k+xyXWoNzC+vthwGJwVWVGnnFJ+J0w/OSjZ+rSnAbdf3uglrLP9kBriAydbaRhBEQB
 dEsjmXmK84lCw5a5+g0RUYxDhBHItjre6wryCnx5jlxl8RTw2ewA4MV
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

isotp_rcv_ff() sends a FC with overflow status when the FF_DL exceeds
the receive buffer before CAN_ISOTP_LISTEN_MODE is checked. So a socket
in listen mode, which is intended to monitor the ISO-TP traffic
passively, sends a FC.OVFLW on the bus when a received FF exceeds its
receive buffer (max_pdu_size). This aborts the transfer between other
nodes using the same CAN IDs.

Move the listen mode check from the callers into isotp_send_fc() before
any state changes to cover all FC frames.

Fixes: e057dd3fc20f ("can: add ISO 15765-2:2016 transport protocol")
Cc: stable@vger.kernel.org
Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 3b83507a8c21..650d93e84c8e 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -292,10 +292,14 @@ static int isotp_send_fc(struct sock *sk, int ae, u8 flowstatus)
 	struct can_skb_ext *csx;
 	struct canfd_frame *ncf;
 	struct isotp_sock *so = isotp_sk(sk);
 	int can_send_ret;
 
+	/* no creation of flow control frames in listen mode */
+	if (so->opt.flags & CAN_ISOTP_LISTEN_MODE)
+		return 0;
+
 	nskb = alloc_skb(so->ll.mtu, gfp_any());
 	if (!nskb)
 		return 1;
 
 	csx = can_skb_ext_add(nskb);
@@ -641,14 +645,10 @@ static int isotp_rcv_ff(struct sock *sk, struct canfd_frame *cf, int ae)
 
 	/* start rx timeout, isotp_send_fc() restarts it */
 	hrtimer_start(&so->rxtimer, ktime_set(ISOTP_FC_TIMEOUT, 0),
 		      HRTIMER_MODE_REL_SOFT);
 
-	/* no creation of flow control frames */
-	if (so->opt.flags & CAN_ISOTP_LISTEN_MODE)
-		return 0;
-
 	/* send our first FC frame */
 	isotp_send_fc(sk, ae, ISOTP_FC_CTS);
 	return 0;
 }
 
@@ -742,14 +742,10 @@ static int isotp_rcv_cf(struct sock *sk, struct canfd_frame *cf, int ae,
 
 	/* perform blocksize handling, if enabled */
 	if (!so->rxfc.bs || ++so->rx.bs < so->rxfc.bs)
 		return 0;
 
-	/* no creation of flow control frames */
-	if (so->opt.flags & CAN_ISOTP_LISTEN_MODE)
-		return 0;
-
 	/* we reached the specified blocksize so->rxfc.bs */
 	isotp_send_fc(sk, ae, ISOTP_FC_CTS);
 	return 0;
 }
 

-- 
2.53.0


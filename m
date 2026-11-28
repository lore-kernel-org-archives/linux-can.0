Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795888154;
	b=pFYkKcuk/jnCRrjjcdgtyLm2vM/36pPKJRH1BuTD3SHnBELmPQheASqGCaUhx1KYigMH
	 lUzfJV5Yfo+l04JW0qKV+tlKs7keOxzxns4wt2l7YSL+mGe/A8kvsYKS3wpCju4TiKD6L
	 yie2r9rg2jLg2HGJE4okUUvAAiH2u96h1zfzDR+xmtLh/DPCHp19n87v+un/+5T/Dgd+8
	 T8G9dW4FcyT6NM+VQi06bprqcO55Q3guIes+GCW28DJcBdAxm147dIH6SMB+2tBleI7dz
	 ZbMLxAStuDeq+xflU9pHdgnBlvSZq2UXkDqeq4VcGZ2asx7EURA1EUS/0jx1jpSrHzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795888154;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=qMAM9QfQ1T0oRzEVIjN+0vL5PkEdu+Ai38PTuFinB18=;
	b=nRnE3PML6rrvcdTnyft2vziEWEfcvstXMsjcWKyEZ3s2TGYPsV+AInNjFIs4xZI6fAjl
	 UtE0ZZqCstPYIUiHo1FGSpcPzEooqCUGktqpa4mkkhZe4Qwhw3H429MDaHHVBcnnBppLW
	 5jpqP6fgP4AWp5bh5Yds7NXXtEZBGXC3Sb/VfHTp2nPEXNjEggzQz5J1HwvWfRCcJWQQv
	 mX+ulET+HTECn8l9AtobdF5Hk74btBSErk9P5po1HllcQsXlxaT/PCCXDZj6jIJwDXASB
	 C42WsULU64x9mIFDgUtpnUFO5cJNUTRqe5QTEEZVf0Gt0t3tseoIuehbruzSfUgdEVA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=TEKe830g;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=82PcXbii;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.171
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D027606A327
	for <linux-can@vger.kernel.org>; Sat, 28 Nov 2026 17:49:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D027606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=TEKe830g;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=82PcXbii
ARC-Seal: i=1; a=rsa-sha256; t=1795888145; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=g0NAPGilFBOZxiGe6L9Vn9Un6Vj5pn9Sv4VP9EC9Byj35NW7JLyt5g6SgIy0fD6KyP
    DOdBTKp4jyLyXUMcDMCxwkFyM0vDtYzT/6Tm4l+bwHQkprbLzGLJ7VGc3oGD1k0uaWjH
    TIRbRv4ZPT3BWHfJB9EnN3wiB1JCYPrYfKi6nI91E1wN0cK8F/RZK5+6KMueygAWO82g
    96lr43EHKh3EM4qq6hPhc/avIyV/BxQMKreCmSuIs0Y31exFTiTI0ArwUnD6kNKmLBZM
    gz4FDgTfD66nCAt5hhPWQenT0CW/qbBwXerwktvOKuRcbxo1+GjC58a7hF23kwnWiYzb
    CqEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888145;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=qMAM9QfQ1T0oRzEVIjN+0vL5PkEdu+Ai38PTuFinB18=;
    b=Z9m78eEBsaqdZclQqhRgqdxIW1PZTbvgs69yfzbB3PQqmNNMy44UYaq39xOYxpIOkW
    B5GRJOtpRhV733URPNQXYVgvY5BipQ8Zmn1vYjgv9cUl5wGW4TtG5eQW5EXzTc7T8I1k
    q2FvVFJ/aYF/IOFJUGx5+h+BEXeHsBtKfYVg8VaY2eE++JMOiPyeHGwFmNl4myjbgFW1
    ws5VjbcANBbc4OsQgwutWShVXnKqNu/9VNPgmx4dnzZvXtPpD1x0MEVLQW6WL1sPE6C5
    VdHti7a1z5VC7aCBvgai1QuuhRt2jnR+2oY2zXO1jDU52YPDLgbcMFcRNVOFdGT/w9K7
    WVyA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888145;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=qMAM9QfQ1T0oRzEVIjN+0vL5PkEdu+Ai38PTuFinB18=;
    b=TEKe830gJxWPlg4R558snoJHqziwkQOqVsUiCTzVGFQjqYH7NI8/pJKpjeHUyLa1h4
    mTjzVvbj5zhDRUq0Xg1Tzo07310l4yGG6miw5pTIex78n4GHFWOmD5Wf1+k2itmyYm6r
    zCSnFCpwvYUbo6UdTwMv1zT3FYWcvohezN+BS/P8/bWalcbBxDSAi+VyXa37IW7Ba7UG
    QZpUHsflHyO3FwRJBwyz3BnPfirlTeTjnNuM+yYoTt438siRsfzKAig8FAjpbgy5sh6N
    8lhhvUJ9CPmDCEy0/E2dvSl0/p6t+XCPV8ocZG7o3zRdiaVRL1FuiSOUOrAxvssN8ss6
    OMZQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1795888145;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=qMAM9QfQ1T0oRzEVIjN+0vL5PkEdu+Ai38PTuFinB18=;
    b=82PcXbiik5tC0GAfagXYUVSr3yBQSOMtJW8TdgLov6r+f0BxPJV/snZbVdbBVDVVGv
    PfVgf8almuuvybA3SqAA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2ASHn51VR
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 28 Nov 2026 18:49:05 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Sat, 28 Nov 2026 18:49:14 +0100
Subject: [PATCH can-next v2 22/22] can: isotp: introduce
 CAN_ISOTP_MIN_TX_DL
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
Message-Id: <20261128-getsockopt-memcg-isotp-v2-22-034ba95e17a4@hartkopp.net>
References: <20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net>
In-Reply-To: <20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795888142; l=2705;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=xtfoGxKSGZSGG0PfxJhct3gM+ToKv7T0KhiRuDIjAaM=;
 b=LnNM9jIc03ZDop1WhpNXT6mnJMCbX36ejASeid7/fdXRA9EjVSB2ZPzu/J5kE73/xdgJUDpZw
 BjSTNd3sJTdC31YXbVCkWNUO7Jh+ddPzkfHm+nDP9i9MIJl8fnskORF
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

The minimum TX_DL value is 8 and the CAN_MAX_DLEN is also 8.
To not mix the intention and context of the defines introduce a separate
CAN_ISOTP_MIN_TX_DL definition to perform TX_DL related checks.

Use CAN_ISOTP_MIN_TX_DL where a TX_DL or LL_DL value is checked and keep
CAN_MAX_DLEN for the checks of the CAN_DL of a CAN frame.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 include/uapi/linux/can/isotp.h | 6 +++++-
 net/can/isotp.c                | 6 +++---
 2 files changed, 8 insertions(+), 4 deletions(-)

diff --git a/include/uapi/linux/can/isotp.h b/include/uapi/linux/can/isotp.h
index eb8b5298f7a5..73d0dcaecc16 100644
--- a/include/uapi/linux/can/isotp.h
+++ b/include/uapi/linux/can/isotp.h
@@ -161,14 +161,18 @@ struct can_isotp_ll_options {
  * these default settings can be changed via sockopts.
  * For that reason the STmin value is intentionally _not_ checked for
  * consistency and copied directly into the flow control (FC) frame.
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
  * The CAN_ISOTP_DEFAULT_FRAME_TXTIME has become a non-zero value as
  * it only makes sense for isotp implementation tests to run without
diff --git a/net/can/isotp.c b/net/can/isotp.c
index 2a74a1ccb1a6..330832e7357c 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -610,12 +610,12 @@ static void isotp_rcv_ff(struct sock *sk, struct canfd_frame *cf, int ae)
 		if (so->rx.len <= MAX_12BIT_PDU_SIZE)
 			return;
 	}
 
 	/* the PDU must not fit into a SF (FF_DLmin) */
-	if (so->rx.ll_dl == CAN_MAX_DLEN)
-		sf_max = CAN_MAX_DLEN - SF_PCI_SZ4 - ae;
+	if (so->rx.ll_dl == CAN_ISOTP_MIN_TX_DL)
+		sf_max = CAN_ISOTP_MIN_TX_DL - SF_PCI_SZ4 - ae;
 	else
 		sf_max = so->rx.ll_dl - SF_PCI_SZ8 - ae;
 
 	if (so->rx.len <= sf_max)
 		return;
@@ -1219,11 +1219,11 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 		err = -EINVAL;
 		goto err_out_drop;
 	}
 
 	/* take care of a potential SF_DL ESC offset for TX_DL > 8 */
-	off = (so->tx.ll_dl > CAN_MAX_DLEN) ? 1 : 0;
+	off = (so->tx.ll_dl > CAN_ISOTP_MIN_TX_DL) ? 1 : 0;
 
 	/* does the given data fit into a single frame for SF_BROADCAST? */
 	if ((isotp_bc_flags(so) == CAN_ISOTP_SF_BROADCAST) &&
 	    (size > so->tx.ll_dl - SF_PCI_SZ4 - ae - off)) {
 		err = -EINVAL;

-- 
2.53.0


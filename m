Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796644948;
	b=j0d8y5fdLYaRVBINncaqOfdcAhKoN3Qhpjf2GFEvJYY731T/dp1MG8HVUL7N6IX2sZiJ
	 oSGIryBUtWWaOghKH7zq3DW2y/9Ppfhhqa0yPXMlYuOO2LpMZlvkLaQOUD34DNJKpTAI3
	 Y9LGwV066zf8LMZ0Hgxox/Hee4w/KfRPCpGNspfGYZifT9Eb1ElfdjvyyGr5R+gUdfufP
	 gZR4w/xqiEsHURFxfOEhDHzALhuKUlgHgKB2MDkVG+Th+3F0ailGQDkLEptL52muJUYlJ
	 lXurdiIS3ydklEhg856upgyJKQQP4o1DQQ6+TakYwGNYqX/93IBDEAKRrWZVIu8a6xw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644948;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=67uZtBsmSnYUufzGZTs8kZB2uw86YGfICeRuwyyZKa8=;
	b=rhURu1Zt6HACXFS8Lp27LqfeeA/8M8sLYDhsYq2I4oooS9cUXS+kI1B3CG6nfhjUmkw+
	 otIfUVIgkq+0LWlVXSKJKOjr405OqK9uh4Z0b2Nw4yB62llRE/+Gn+m1bvnEOHOrL53Vr
	 6AsFDyHRXFM+AHs+px/BNJvzVHLMuf31Ru/iJVfeYfrxmAo7NkIaGRnqSKCU8IBLJ7kuf
	 jGYoumfV1cEhUBTByG/TS5aLyoB9WJTtpRg/T71L/pHLjsk67UDOh2L0sx5CnXje1V87q
	 p2axRlVfG1gbts5S6uOy+wHYRsbwtihTsnRIQrkjIgZDwbVDn3hqSp89qqaODkRQ+4w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=fDcfZIPk;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=fFIyZy9k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.170
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CC04606A322
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 12:02:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CC04606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=fDcfZIPk;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=fFIyZy9k
ARC-Seal: i=1; a=rsa-sha256; t=1796644944; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=E2fsZo6UHt5Cnn2gQMUtPSeXVJYcNIXTtRSj0/9DhKMhUkksZ8Mrj9Uo44GOnJObwh
    7sEnzlSiKwwR4mP2ZzKBkgSVHXyjcKRadnolgAE6GkP9xqbeuFDzvzMdb6gD0Yuz1HnY
    PR4vdQMOjkRVZYA0QdVqvo2JMW77BQOEgAiz5EbKI9DEBg06WgZ96WJDrB6uShnn85tt
    fU1m30LTkKunJGtrX4ySJQqYpjvKLD5mz6biByFTfaPXpN2DhHFTaNPkCtvI9sbjtrrn
    RPmaw+g7f/JfwDFByzzPNuoPAOvd2cCsU5yxbJb9vj6DkNfJ3lSpA1zxje7+V4kTlpO3
    NwzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796644944;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=67uZtBsmSnYUufzGZTs8kZB2uw86YGfICeRuwyyZKa8=;
    b=ervyWpUlTHwajd7E7iNQrcUyqL/Zx8OYg697p4bR/XONoNsoGO6P4Zf0Dq8Br0CeU7
    atTEyC2p6UCik4oZ6oaJay6QFFTTKSNIny1ybTRse6Fx1bplKAmSY7GZpXcPlk3ji/ym
    rA26TOJ9R9pF3eJEi8kRPvjFlZwyNKR4XCNN8qPPqUTwEcG+LBAW2pf96SFJBVwAoabv
    oW36HUjXEXx1QfYwB/MKXYcGp2aHKZb+Pgn6nvJluWMW+lfOqvhbkXtFwGtuIXQozfmL
    e8FXGIMLqJ/mO6c+B0uScUDSLENA8rQIYSVokZCPUdBdxFTMNjOPfHU5enfSxtH8H+jr
    POyg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796644944;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=67uZtBsmSnYUufzGZTs8kZB2uw86YGfICeRuwyyZKa8=;
    b=fDcfZIPksf8ebu7XlP4r/FNbYcue6e6YwPNmY1PIUykvbGo5BHdEr5+xOsh3bKquHB
    /7rvqhaDcczUmurF2t214S1+qWuTmrWZi5XXC17hx92miSKrAg01tO8NEZA227vgadDO
    iHUPhXmDUwcCNqI1gPZjEh5lfBCgywL9R3SX+GmjqvdxtiOUxi4VujrKvxesK1LyC5v7
    /cBmRje98pRCB4IaFix5+ic3zUltcusVoot0/J0x26a++AlVQ6lTd8hzXszxvkdpQM10
    5ddPTZYbyT5Rymx31F3EDMukBajEYVzoGC7LXSeuPIG3r6WLED/+W/yLHmcUHsvj3v8s
    3bCQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796644944;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=67uZtBsmSnYUufzGZTs8kZB2uw86YGfICeRuwyyZKa8=;
    b=fFIyZy9kLI+I+Dj1Y5+JFgFdAD4XEQLNSExKdM/15HRUN3zcO0ZxJSbk2QEqQpFYCB
    MIlQxjXrOtDfIXY3LvAA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeFQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B7C2OoFd
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 7 Dec 2026 13:02:24 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Mon, 07 Dec 2026 13:02:35 +0100
Subject: [PATCH can-next v7 19/24] can: isotp: introduce
 isotp_invalid_canid() to verify proper CAN-IDs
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
Message-Id: <20261207-getsockopt-memcg-isotp-v7-19-7f0eff3b5354@hartkopp.net>
References: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
In-Reply-To: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796644941; l=2258;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=OGKetZm0tge/vOolzXt2h03dmduLdaMatuNl6nHV0u4=;
 b=xxo27SB3yl2LZnrmTL+WYJhuzH4BE18w9O5x38ndHkaDfKLKhGa/jH/C36lNqzv3iLsJTF1s0
 vty2LNGYxdFCNMk/2QUdzmdze7+teul1XKp78ZOG5HijlrFdSWqe0NG
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

Move duplicated code into a separate function as preparation for the
CAN XL support which will need this functionality too.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 41 ++++++++++++++++++++++-------------------
 1 file changed, 22 insertions(+), 19 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 2b269db5cb3a..3be0c478e797 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -1607,10 +1607,27 @@ static int isotp_release(struct socket *sock)
 	sock_put(sk);
 
 	return 0;
 }
 
+static bool isotp_invalid_canid(canid_t canid)
+{
+	canid_t sanitized_id = canid;
+
+	/* sanitize CAN identifier */
+	if (sanitized_id & CAN_EFF_FLAG)
+		sanitized_id &= (CAN_EFF_FLAG | CAN_EFF_MASK);
+	else
+		sanitized_id &= CAN_SFF_MASK;
+
+	/* give feedback on wrong CAN-ID value */
+	if (sanitized_id != canid)
+		return true;
+
+	return false;
+}
+
 static int isotp_bind(struct socket *sock, struct sockaddr_unsized *uaddr, int len)
 {
 	struct sockaddr_can *addr = (struct sockaddr_can *)uaddr;
 	struct sock *sk = sock->sk;
 	struct isotp_sock *so = isotp_sk(sk);
@@ -1625,31 +1642,17 @@ static int isotp_bind(struct socket *sock, struct sockaddr_unsized *uaddr, int l
 		return -EINVAL;
 
 	if (addr->can_family != AF_CAN)
 		return -EINVAL;
 
-	/* sanitize tx CAN identifier */
-	if (tx_id & CAN_EFF_FLAG)
-		tx_id &= (CAN_EFF_FLAG | CAN_EFF_MASK);
-	else
-		tx_id &= CAN_SFF_MASK;
-
-	/* give feedback on wrong CAN-ID value */
-	if (tx_id != addr->can_addr.tp.tx_id)
+	/* check for correct tx CAN identifier */
+	if (isotp_invalid_canid(tx_id))
 		return -EINVAL;
 
-	/* sanitize rx CAN identifier (if needed) */
-	if (isotp_register_rxid(so)) {
-		if (rx_id & CAN_EFF_FLAG)
-			rx_id &= (CAN_EFF_FLAG | CAN_EFF_MASK);
-		else
-			rx_id &= CAN_SFF_MASK;
-
-		/* give feedback on wrong CAN-ID value */
-		if (rx_id != addr->can_addr.tp.rx_id)
-			return -EINVAL;
-	}
+	/* check for correct rx CAN identifier (if needed) */
+	if (isotp_register_rxid(so) && isotp_invalid_canid(rx_id))
+		return -EINVAL;
 
 	if (!addr->can_ifindex)
 		return -ENODEV;
 
 	/* so->conf_lock serializes the binding with isotp_notify() */

-- 
2.53.0


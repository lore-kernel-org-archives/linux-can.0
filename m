Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796644950;
	b=G2LqHKVWN9VMtMQNSGFmOqsIrq424z3OmNmlinhbVI5icCxOek03/FpM9KSw2Bns+c1Y
	 iqIhxtG/zHm0kVs0433394CjQy11t3oZRTVKuszwx2R1NPI8OuO9wtoZhKIoQ/YEZ+AKy
	 qlhehpB0/BkwCwZGU1+4ooGQEcfif8bDXAhFKoClgvkajOFhKQfxbqEreFy/ulMujhpyq
	 uuwij+7vhVIzsYXT3c8GewE3e4hCj6G4vyWzsrJ7s+UjdwKFTypLby513dybpxQjpgxVn
	 p6PibRvLIyNvPzsrcESQqIK6gF+AgUk1CG3v1Td/GJGywAo3XfJ849NV6Ep1McSU6Lg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644950;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=lrwbQ4IMFP33rLncgesRYD0eCfQKBn4i17HlqJDQftY=;
	b=rLY5cgT7hUBclQvgjCVt/aInAs/Gcvwcfk9flOC5WMh0UIJwKmpdLYrXHco1oE6xZXfA
	 5kdeMTP7sS2Jx9ZpYlhPply1HiEnAwdcGKtFnm+++7u4hLeyZrGuHj6D5ziunffkvnAa8
	 RWjuA/JVzbu9U4P4uUdXnBJ3oPolVBZuH2HTjIU1HjhGfjYYCcBYMdg1oD50j2OgLjJRM
	 RWPrPJGKk3dVrQskgf30C7MFXOQOI07h1Tuws0YI4QNqPTG0nz2Hssq76tMQ5NdU+UhkH
	 +qMN5zfPsNbbTZnAUEFtUBOP79B/IWVHOYL1o8XFKhjQ41vJJttY1P663B6vbve9GZg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=f7H4d+62;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=oIsuWas2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.50
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96E0D606A321
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 12:02:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96E0D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=f7H4d+62;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=oIsuWas2
ARC-Seal: i=1; a=rsa-sha256; t=1796644942; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=LOEt0A1hHX1hmG776XYTIdROn3BJylFDKXTz2hyMmkuvAyV0u3qBB4IOGQkprq8upt
    LMu+7PEFjLqhRLpKwWgFkrzhBjTf31DKcx3Zf/hyhXfTteK+Fq0ETX3SIBZ/wxL0IAfQ
    IWwUZA0reRmOshFeU4FE6jWO32laYXWsgi0bYlpzxuzdce7zLWdC/ykYykTz8xNoB4ow
    uKvmK7iMGmsYTU8CSkZEYS5bD2W779EkUi0FJO9NNAHRXDWAialJijjDlEA+mMNnIhYd
    aEFDgOP1DKrVm2QhQmM4YAGhMDnHDhHt6KJw5PFU+fQ6gOqhKf4BQ8H3VyHqxhCe/u6a
    PaRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796644942;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=lrwbQ4IMFP33rLncgesRYD0eCfQKBn4i17HlqJDQftY=;
    b=ilm3elgiWoE3RcYtMEstKyN7Ug9as/NdhzVAzp0vFfj1aK/whEwrHNOkZl55NZZNjS
    8cEWim40hsRt5mj3mNvJpKqXr1l46YAXEG69vFZp98eYZYFj5zz1lD+QwFfvlSPKkjMX
    7oPsrV0AhwLvVD4XXY1hDt5XKr7euN+sX6gMYL2yHwnVsE9gBUax7Yf349iULujzmjy2
    CKEaICLf38NwHRMe01g/pofxvNYi6GmdNB6+Q3UWE2n+zBdPNR+ADK/bqUI8jfyqNRp/
    wv2cU3wZQUDicTv2QvbOQRMXbMwB1JyY+2TWokeYz8JG6QqDaV76agH8Np2V/9aS+z0M
    tRRw==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796644942;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=lrwbQ4IMFP33rLncgesRYD0eCfQKBn4i17HlqJDQftY=;
    b=f7H4d+62irVJoEHHDicoiTNFFL3GCIwSi25y8NZbux2dpCB+R4bXYqUMXnl1vBb8D6
    NDBPh4x/gTs1WpDlHElN82TbZM9tglrk0K7gIGHMOdAXJipsymH/BhA3loU6y5jEix/D
    ptZ/NcNiaDufVHrgUFbLKsp1jBXirzNNXhvCKSpwmNlavtDjH2tPIdZR+4kKu4H9glKf
    Y5V2etFS+yFuqXslgJrJoqwFkDVETjzvJc80L0+w4apqtrFCNPbc0QewGsxTgkEE5AMx
    pXrRQi+Lvd9Y3jIAtGKzLMCvfwgeDWoKjVsJj6obNztrFAmBDgFFpo8wzhmXZp05H2f+
    9dOw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796644942;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=lrwbQ4IMFP33rLncgesRYD0eCfQKBn4i17HlqJDQftY=;
    b=oIsuWas2wnosyR5DBtI1T949VmbPfONfnaqPX0osQwoSLvt6wz/to+1IGCHBXbecQC
    WzcDFk0mP2e+0c4VI2Ag==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeFQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B7C2MoFO
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 7 Dec 2026 13:02:22 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Mon, 07 Dec 2026 13:02:20 +0100
Subject: [PATCH can-next v7 04/24] can: isotp: do not send FC.OVFLW in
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
Message-Id: <20261207-getsockopt-memcg-isotp-v7-4-7f0eff3b5354@hartkopp.net>
References: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
In-Reply-To: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796644941; l=2229;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=1sKssFD6C+D14sQ42xzbQwS+u1g1xT7LZOyOKK7IHNM=;
 b=7xq++l/3cZBnZdF5ZZKpHERCaz9yymurrPljWesfOi7E+2hKF4msklXWbh5SkkvS5YjyWN+Pu
 S5c7LCQf5a1Du+m5fEdGjHaz+vGyfWj+qLfSVnw1zYbuR7JttUfXBYl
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
index f8bf62ca1eb1..b4cbf56253bf 100644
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


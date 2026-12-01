Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143891;
	b=mE+iBElMg1yMzY0u6UnKNCjDJ0tF1ahjnvAhGPkNLPNWuPqmJQKK7QRkJTXRO+mCN//L
	 tm66HTcQvZJmALGLUKb9MA3WLirV0hAW3mhXsAzaGniaTLZwLjPUhZ7+dp70Xv/2JS5nJ
	 Zuzhqi1txGCcP6t3vEUlDvW4ivNWwTUlNY7eaTQ+aBICVPxPkdDJc6LB0oGQFY066v6xk
	 MLFK4eGK88VwKSzpI+mB2or39mkyqJb3ZtLmXP0Z6Qe7DtMqm1MmnYK3KeCB+UG9t1+vn
	 zRDDBapfgKGZW5+X4hcE/mjFbW6ATI8cJPXDoTI/fpoic+aiD3wVOO1dxoJ+XW3x//w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143891;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=a03B68cgi2KgV4R0wm87bZtZIICt969uAFdW2pVADuc=;
	b=pmwP3QqNpuZAe3N7ZY7ZIbzs1ieLo5aKYwd9rzS/GxOFe+pTJygzi/piTxsiERP32RbC
	 k6ntueCZGWmNcDnNqIy16ndxsMyn9QaBgtkHWxp1t82EBHxrN0uhPRnGp+DpHm7JhT9RM
	 LBO3j5CF4IZhqurCMlHffl+jjwDL1QZRuEaiyNrn4+lDmi1rV10GQmY2Jc92pBzj/Qk92
	 8Q7L08iOosRMR8fHjWYXsgJfp2fGWdNZyPcYcwSw28DOfaZPFYuSN+xMlGDRmSLDSmzXN
	 5T3nG+xAi4sUY/npV6INdyzcoYJC9xgJJ71DlVx9uwAff0NRMVTu0sQqeFSjKqHMIjw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=q4gHp7xO;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=GNwTldkC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.51
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1F34606A330
	for <linux-can@vger.kernel.org>; Tue,  1 Dec 2026 16:51:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1F34606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=q4gHp7xO;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=GNwTldkC
ARC-Seal: i=1; a=rsa-sha256; t=1796143877; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=Ro2EdZpK8v+/tMxcRIXxcqjDYwL3IlvtLSEuxAgsP3lWdqWaRCwaK/opnOLX9zn19P
    KLQXI8BU9lsUvm6SKsi1F2DkjgokHxIxzrHgCAvSuO3DH/T0YoWzmtEJoMvAg1CnvlZR
    gNnEKgRKrpR/zjpvwVtKbPZJCqA0tWIzUgDLLERwqP9i1AV6JvBR2FhogFjcnYqpdvCz
    6OL+PWFAaEqUwcjCTf5O2Fj+3z0CmqhQGuf3TqV5W2+dwhekqJVk04DqOIXTtlc4OwaS
    RiAivUZKfrDGd9ahCHMwCsYmhLLAwcZNc7ZMQTaO1oWpq/z5OlWcZDcQOtor9YlywKuf
    CDxQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143877;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=a03B68cgi2KgV4R0wm87bZtZIICt969uAFdW2pVADuc=;
    b=VSXBj8opqUk5uBVKGsmLqwyiHpjANKIpF1pq4PQLdBIKZeYZyinYSRCZhHKkcvmUZE
    L9+u5jU4/MDo3l4x57N/pWqRBCk2z7oJgPcM+Kk/qwLIKk0IdURk6Z1L1OTSjARGCeAY
    09Vch67VLlt+Yz9Sl2hVnzM6mPqU1P+oCbYGD4/5vkiSF3DGydrMWtgNkOA/j+1VyOla
    /DymvKfhoXiiu2gzv1yStLjadcSnR8iU8UpIiG0AY2dnZSDv2ehLPh3VdfG1O7OUgh6E
    X9Iw8EX+BdtoV0WQ7dXTtNDh33njR/VoRsI5t+X36f7G0Ee6DoI8VmtCCWiPA4nx6XjO
    JeYg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143877;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=a03B68cgi2KgV4R0wm87bZtZIICt969uAFdW2pVADuc=;
    b=q4gHp7xOJPciES87L2GWng68X90y6vBtvemJ5Han5vmdaRd6B5zc69a9f6MOBTznKU
    7u7b1YQKcsd2+KbhDooD57GtDdeJDpcVWsRHD6k5X+96diuqojL3FAIHM57SUt2WuuMx
    9C/1lZ/4ixN3BaN3NbAjLM154zmdsmDg5uyhWLsdYNru5L0YN9K15MK3Dp2tpy6fDkqy
    F6kcppTonqTAvnOIB4bUKfIYCRftcJgg9+KwD+Ch0Lvrfl3pjZICHH/o+VQnmfbSaGCh
    a+wtbWgGeOhPoxX6lQxOzmnVD3aRsqx1U5rCS3oONJD+pjgsxPxbJwgthBpkIK8nQl8h
    Di0Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796143877;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=a03B68cgi2KgV4R0wm87bZtZIICt969uAFdW2pVADuc=;
    b=GNwTldkCTQT4QYT3kwX+rbAt4pAsdzxYzPQu2yKLXUSKros9GrXz5jNqNSePrwuYcz
    DB94+FfMyYbvuoxyDUDA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B1GpHGgk
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 1 Dec 2026 17:51:17 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Tue, 01 Dec 2026 17:51:13 +0100
Subject: [PATCH can-next v4 04/23] can: isotp: do not send FC.OVFLW in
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
Message-Id: <20261201-getsockopt-memcg-isotp-v4-4-97261be8e38e@hartkopp.net>
References: <20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net>
In-Reply-To: <20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796143876; l=2229;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=oUcX2pT2VzmPTRWV2RRkYVOQnmm24PLB+ccnl2zawJ4=;
 b=wUReAncMsLj+ct0VH5q7y7yz/+yH0FCbktHMmgGSW2z2ncadSP6xhued3ztGWDPZL75MRVk/q
 tCo38Rj66fDBxuh/byGoDv/ka2Ju7P8wA7V7Z65WEMQ0Zg0H/4qg7iZ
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


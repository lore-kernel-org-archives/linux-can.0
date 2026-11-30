Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796044932;
	b=BSsd3cG+JfX1AVy0kfxCgwf0PGaCX3EuZsHzmduD17vqyS+Wxedbi/KREYgksAkexHKB
	 KZclxQ6qGrYdM4bNpB35xVCMXAL6HmyXM4eECsEIn/AozMFELTsm+C6Nq0rBeC1RpTuiK
	 JEtYvfj3/DF12ZsWHdf/uIprS9Q4hWZ/SJjc5Oy40PSiLsxIhH9cS7VgcFPb1GSRBANxu
	 LKX5Xad5j98fzS19bf0AO8Mm5FgTjDWB28AI80sQ2JKSqg9ZD25bDAM/7EvJBMjgO4a1k
	 sgms6wl/ctSOmJUA6HMuDdgq8O7F8V7LR7z62qqk71JhuEHIWsC8Ili7HM3wIIcEOFg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044932;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=a03B68cgi2KgV4R0wm87bZtZIICt969uAFdW2pVADuc=;
	b=qP4Spz22s5fsxy3yL7Gj/5aa9EDQocmEOs2YpGEc4XpvUUyjKb6A+mz1TzOuXSa01WJC
	 1kTxcfLyaqo6ExaK9HGqEiOW7Zx2DeXBjtTI5bj9xt4SylRrlTlhb/tc3+4i8I1h41/4+
	 qbkS4n0HEN0TLodPYfC/Il9X9suCggRUYDRJncHvC9Eh+oZUe3j+ZvDvn3lDvfvY2RFjt
	 mNn2Vt9Qrl+/5T3+KSk37M7BEBG1PehaH6pQOyG4hrMdDdB9qzhLtWrgC+Hhl3od2BLzq
	 M17ucTXRF7CPjEBUAVFQwuYxgeIblcfJugxqHWXp8CPrS8eP5v28RJROh5b1KNAtl2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=jKjecjeq;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=F6uj78VO;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.51
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5490606A325
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 13:22:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5490606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=jKjecjeq;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=F6uj78VO
ARC-Seal: i=1; a=rsa-sha256; t=1796044929; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=qSTS9Cn98lruz9qyq6Jq9CfvtMU1xOGLBojPzLhgO0bBMXd4rZDIorEc49bqZn/tkV
    /JBLgchi9BtZmcyd28BNX7DknfLO4RmNj4aomaMTRrVS8vrD44pVBPKypSlGDZ489fJh
    B/D5Xsi/OJpLDiLRb+I8q/914XXg2mpyzmnOx3VegsibdFv1QeLCM5twkes7HabHmBbE
    Omg+oHBKsxcE6WjfBwmEBljobNsjIsKlrfwtOB8sduogBp6fHUquWsGiZAcWGNg7pCPq
    IEeJwZLp2+65KDbheAe/3RDkfFXN39ivVgoAsOZdohFbS8sjPD1XvSCMYNnNzUsj0xzG
    gijA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044929;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=a03B68cgi2KgV4R0wm87bZtZIICt969uAFdW2pVADuc=;
    b=U4JbbRRAU73LQcg988TrfUOICL2hdWochSz8CYWQ6vtttjcpnVR4VrHkXHzB2rUwj1
    RG7mR8tLG4d146Z/2xZON9xx7AZ4SNicYQNehTE+GE/zJlr1xY8Fx9CfA0tJgFDlBdPh
    XOk/jTxzVyrc73vqfi/wFP6eAh3Br/32b2z0Cixb/JM/NY4rRIPRkJNIGIZMQBSYhO0K
    3d82vcBUXZl4YMgwfSWuTtUXho2Arogp2GBU29Z6firiAawNVlZIOFhI6z3kwoc441q6
    yqrzeOHdKnGFsYxwzHq+HccEJdOehUngmut6mf5kB17sph7z9PIz+gFoWTWcWbcnw8GV
    WnPg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044929;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=a03B68cgi2KgV4R0wm87bZtZIICt969uAFdW2pVADuc=;
    b=jKjecjeqRZZmmN/c+Z3gxV0ABG3h4kiEWPRnFvNsM8ur7ZEWfX4KmUOZv45ImqsktM
    5ZRuWLoTNUFfpEg8DlsLlRJ5KOQ478zowwpjD1SyoYW52TmR0YQJEI3G1n07IOXSwHw7
    w1CqvGAFE+42exMbw333MHtlBsk2J8JLSw0jByqOlantwg9Skd9JsH8ugWepb5H5MQFP
    YW294rQvK8a3Umb9ShDKRDIAe+hPYfAIedo2Crxgki7E4bAm3INBIYWTU3D+21rProJK
    47+tARCXqvF8/RKMfsY0yCW+DnPAB3DRL9of3rDOITMQqsrHi5SBJzZZpDFFdRQbbexl
    HWzQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796044929;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=a03B68cgi2KgV4R0wm87bZtZIICt969uAFdW2pVADuc=;
    b=F6uj78VOI587ykUhaFSm05ZEdUxWn59RjjUwXFaYoL9VVw0YA0duStryb21ZZi0rCy
    cidbIjxel8TagGAhFyCA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2AUDM97Uh
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 30 Nov 2026 14:22:09 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Mon, 30 Nov 2026 14:22:07 +0100
Subject: [PATCH can-next v3 04/23] can: isotp: do not send FC.OVFLW in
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
Message-Id: <20261130-getsockopt-memcg-isotp-v3-4-21d72c15ad1d@hartkopp.net>
References: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
In-Reply-To: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796044928; l=2229;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=oUcX2pT2VzmPTRWV2RRkYVOQnmm24PLB+ccnl2zawJ4=;
 b=tem9PK9S6Si1lhVNZrrTwMSNTqjToXB2POPn2bdPOILG9U99Y40QnccubyQSoTpCdruT9gRDk
 +cSS6FKhyJ9BM6jLL/a6M67vPCbs1XiasHUhFi8qqlxZ/AyJv6BpNDO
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


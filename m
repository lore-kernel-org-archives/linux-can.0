Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795888151;
	b=rbUzzl+BPZ9OsWi9QemhAtX9w4Nk9FGsqCSvx5SRL52IXiRTceq8O4Jy9dwkYqt2BqgH
	 kimZ3//CBQHCpgShalcI3rO13mGc+AllKLNAEWbzhB//qcAdBEdYHJnpgJaO0WsQbCS6T
	 SciUM1mMyYlk+SqwI1xuKUHgcMS3tjwUb8zOsm7AY3DZWG1SH6SQBjYOXGIA87YeYTVj1
	 M9HgMXhcjlwUg3dG2wVE20exMYjAxVtevyoa4YbaZwjSdevSVTwwpJtA+gLFW89suVkyQ
	 T0eeLB+h1/noSLUOFtvcXbrSmrdCIPOW8xwQnUCJ22+Oz/CT0Ut5CKaTDBpVTvg5bhw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795888151;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=a03B68cgi2KgV4R0wm87bZtZIICt969uAFdW2pVADuc=;
	b=eG4cUfzAQ/taaElddXx9z9JNdLWoVS5MaVIpBY9UcoM0/5MU08jFbSewuyAJK2DMB39Y
	 8V4188yQBORarBQST5+9HzgyXzB4TaMlDdvlYxTBB96av7skzqB0jfpqBXZdsQlVx8dbK
	 gORKUQVGViKoNvtlThKh9u801wD/jbGMxs6fflFNtzr102IMu/Wi0nuVJmFWo8hcaY3gj
	 wExdrCT4nB2/j+GwDyNKj/uLmroPL3fLURtWiy1Z5SVo9HepqssS6SYBp6uxINU7h2jzn
	 +Du6Pih7pCpA2jD47lGSXBE70yRiPVYiGJfvBV1VjpczdikHGOpFmWYhhr1BHeUxaNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=dSeJ8csv;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=HvGNFJ2B;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.52
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.52])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A881606A323
	for <linux-can@vger.kernel.org>; Sat, 28 Nov 2026 17:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A881606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=dSeJ8csv;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=HvGNFJ2B
ARC-Seal: i=1; a=rsa-sha256; t=1795888142; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=TGwSQcrqm6Y6WpvOIkOL3RxgydpKm4rSgumMxWUEnThEjgKpbpa8IusPmuOqa1BZpS
    SDBRxvnD3pFfAqdDHnIuTYEPgcX4I7Zyld/x7LYVTeP8eadRkdhCRMxx9lrsNwpJu+Es
    VmCFcUmiIC5MiiIS4nJpXYJXUI0+RPXrZci7x75JfHQGM6XMknZXoE0HlaK2PM8w3nRK
    LiOmu1c4YEUOqVa+0skJiwnDjIeBHMMp/BeavGMMgjF2GUdiaxAVeYs/gslwwuRVBzM2
    IW86qWY8P3qJhgRTuWzx4V6FK0Y4VAh8iBxJ/DrVBDt7hVN4cVBWYGPVUMZVF9oqfljQ
    n3ZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888142;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=a03B68cgi2KgV4R0wm87bZtZIICt969uAFdW2pVADuc=;
    b=lFZJS4JEVRS3+MfQ1x5AdrCleJaK602lfg2efcll48hBX2Pq7E1jBErZypfWFVuC6I
    uC6GS337NSw3jlDz9AxLklexKo58ZmFAQvI59HZYOdSD9ceVp4861ak4+Gv54cqkKRIc
    XgvxMuLp4+CXMxTep1rFC2MfKuP+0A/saGHcZvoyFBRqggX+iXpWemMbwKsUHrtvj48c
    hr+2dmnTCCEZNihBMLnADevGV7zT7YV4SGu9taJBQg1Wz12SjUANBbtcjCbgUTIfiAX3
    sma2ryjj8BWiRTiPE7RInCn015Li3KVM6ngJkrXTNQnjgB4QWBx096u2g/BFZB+coMQx
    qkQQ==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888142;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=a03B68cgi2KgV4R0wm87bZtZIICt969uAFdW2pVADuc=;
    b=dSeJ8csvYmSyEm8XcKRIb406kieeyC+08ra/cBIYVxnO8IsEwPYvKjCxZy3eJU4r9D
    JDm4NL9l+/j29sRMxqhhpffQwuJu+Hup4o5RtxKsooMEM6gnmRTjvanQgb5IREZq7HzA
    zPcBmBUcy8R4bcmhzBwuMn+1ukhRbEip3dV6nq+KTDbTAZUkP1Clmp1JSjH3Ngw2Vfa7
    ixAebTgo4r/OI9obUylrCrRr15QVKChTp95zPV2COVjyU/p5rZnSwl81Xs4TRPsE1dEB
    itDRXwNFVj36JwUhWOs5P/kYYBxQOajCiZNSjOXFXX6U/wQts3VnX8m5R5IcVYrNN2Oh
    kZGQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1795888142;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=a03B68cgi2KgV4R0wm87bZtZIICt969uAFdW2pVADuc=;
    b=HvGNFJ2BtpBNa48zWDd/YkVzBFLnRYE5wcM90zrdBT+b4fHqLSx3WTP1UmMVSblG9H
    PryPShEWmbQLvhSr4qAw==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2ASHn21V9
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 28 Nov 2026 18:49:02 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Sat, 28 Nov 2026 18:48:56 +0100
Subject: [PATCH can-next v2 04/22] can: isotp: do not send FC.OVFLW in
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
Message-Id: <20261128-getsockopt-memcg-isotp-v2-4-034ba95e17a4@hartkopp.net>
References: <20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net>
In-Reply-To: <20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795888141; l=2229;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=oUcX2pT2VzmPTRWV2RRkYVOQnmm24PLB+ccnl2zawJ4=;
 b=r50r0BDJ+8EoDDWXsSUCMXyyT6VaozDJMWyZx4OUpGBKVy8Qb29/wASXUIsIeYRilmgMSK/1A
 CidMXFqgCAlDIuCmvhhErDtE5iRQ1sWdBiRFl8oSEc7GBQuZXiesY4Y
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


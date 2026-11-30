Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.83
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796044940;
	b=3aUQYqVkyVuaIuxhhGW6HVIOnALzNtYgsgJ9hyxU9HpwccpZm2f6lUDFCQX0711wKn22
	 L33tGkxt0Y2y7vpgKXLqE6yDhrotGAI/Y01EbbpVWuIW+xv8h75lD0zRvGoN1otPkEp4a
	 zizGfT/23Uq9Wfmu3ZcfMZd5g28c1x+rMJVDPxCoepTlLTGaUF4BR0VI7hcb0YVcXdYaX
	 wB4yYMuKDNeiwzexPWz8g/cmyW1VpTZypxIDrWxHJj4Xg/5vXQq76pOPf5HinOClyEdvt
	 Fwtk10Jn2MyTPzoDmikT3Rvd/0AhaH9tynxwt5v906PFTR3CTshfACeWYPtCiDYKSyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044940;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=fyPVq9WHqF4uQ1GU9UZyJgStzWH4F+ODUv+aC5huDoI=;
	b=uXDON5PqrW5ac7rtuxZDLo6oFMSU2JTLLPmYsQMcnoGl5/ar/e6C8GEfe7k73EUr5BrT
	 yGywHwaxcm1LXuWhuRyVtXEhfxk1D/pEWLsdmlKXJUKVPkwGjQtt5F1/SAcIw2TDC+2MK
	 jnXH0bxvp09nR13oQacMHn9npdZLFKwfDtjMwVoPUn7dAbsQEWUX5TlfkUaNleK8BKlES
	 LT0U8N1wZaJjIxVZXYrB7XrSiJ6qNHv/qa7I+uFnbev57ycavwYm7jsteDIrv7zXTbMff
	 fr2a5Py3pZTIvwW1gxGIIOhOG+dE9N2yty9nJmTOhhxO0clNBvsSiRQ81mpQDy5V7IQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=fyIK3a+P;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=4sj99xZe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.83
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.83])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FBB4606A6A8
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 13:22:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FBB4606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=fyIK3a+P;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=4sj99xZe
ARC-Seal: i=1; a=rsa-sha256; t=1796044932; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=gjCuj0z/E8HG16JaWNynI7xMXmfk8Z3KzytJM9jnytkUW1tgid1ot230+KQmWa2w9v
    JFqc8xKO/NAnladHSna2YCGPr396U8Ct134PowST6Q2eI6Px3+N7CISQya4bErHv16VK
    /GiY3NCfHh0LpqDWUpy88Ezd5/dZd8HXxlq1LgW1yVZ6pDFbpeeEbnNRNotifw0/eWcN
    qajlNpOx3DKiDuKHmY5M76C0OyimfXz2u2pX3hZ/fFCbJai/iTIu27DWRhuKL4V29gRG
    Bme23dYZGfYgcTb5m8CxNB+aF68aQCm59EmEpMiCrf8asZqRpeXznoWj2YcJz3/meFnN
    s6XA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044932;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=fyPVq9WHqF4uQ1GU9UZyJgStzWH4F+ODUv+aC5huDoI=;
    b=Acnxyq+7BAwswrR9N4Jb96BqCXrqiC0dsffafrewtAAGy8RuymuCOX9jzdlBsCjOLx
    dSncJwJhyuNe23B6yHaB7gDDjlleGKv4wEJXqzLIGJpo1KE/ok+BjJOFz+/mStkA/DR0
    Zmtic4K6gg6+/iYHUHq2s4q1V3lxvmBQZia96z/++6GL7vPOw3atVVlLGcOST630IpSU
    xDU8uLHEKGrVXL62QbVkwM/zCnCe/GQP/11sTu7tZ6Dx/n4E9w++/ii9bJsmBiXbqZEz
    dY18HXU7I9Y4IA2vSiaC1pt3GUpT16byy4Y0CQiLtbuWxYZy2KEeAGuxkaPaoBmCkP80
    C72w==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796044932;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=fyPVq9WHqF4uQ1GU9UZyJgStzWH4F+ODUv+aC5huDoI=;
    b=fyIK3a+Pzc+gHj3QYXaEoPa5p0I6FNlY18GpAioFYy6D978VzB15iivsahMu/l81Kj
    X8Np/8ydDenYY3XQrNqa9MdCiKHawrKmCwpo4Q31N4zrY2o+Mba5RP6gQPuB8JBGwa5R
    moHc90sevUAkrxKzJTkVJEJk2EYti2Q1S4MwiTKeoVAxR5URGT7BPnkB1ftzX2lZCpWq
    Ld2eERAmBA0o8GOJbNqP0OH8I0oTXPnewsU1BZ9EiTfdMddUbo7gdTdrQ1vMl4qnM8QA
    vd10kzNZ7JKG6pn9FVWSkSoSN+j19PtkmKMjg7UuNX4BW2zGZsphrUCqka1fItYI18RQ
    6a0Q==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796044932;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=fyPVq9WHqF4uQ1GU9UZyJgStzWH4F+ODUv+aC5huDoI=;
    b=4sj99xZem177AL6GkTvQMSjRyMW/bsdINuvBs82PMJFfEkzT2KU+z4+qg82K7ACVfl
    cam+CR8kr1XB9lM8hqAg==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2AUDMB7Uz
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Mon, 30 Nov 2026 14:22:11 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Mon, 30 Nov 2026 14:22:24 +0100
Subject: [PATCH can-next v3 21/23] can: isotp: change return type of
 functions to void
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
Message-Id: <20261130-getsockopt-memcg-isotp-v3-21-21d72c15ad1d@hartkopp.net>
References: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
In-Reply-To: <20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796044928; l=9799;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=lNLsWD+rXWVvHUbzZGWtqnEMn/T66SXJjmrrkBnuWew=;
 b=omMXHk7eoJRrVIGwIHta4gMV/q7HwGifdwhexjZOwsh8ZC0ltwcEEXJNGVVMgFQotj+t8/Re7
 /KKfT/VYDGvAnWelyK1GNgkxYEq+qplnVD8p0nq/0/wMZsgTx0I2cng
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

The return values of some functions have never been used and needed.
Make those functions void to remove unused return values.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 67 ++++++++++++++++++++++++++-------------------------------
 1 file changed, 31 insertions(+), 36 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 483c21e94f2b..848767077c24 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -283,37 +283,37 @@ static enum hrtimer_restart isotp_rx_timer_handler(struct hrtimer *hrtimer)
 	}
 
 	return HRTIMER_NORESTART;
 }
 
-static int isotp_send_fc(struct sock *sk, int ae, u8 flowstatus)
+static void isotp_send_fc(struct sock *sk, int ae, u8 flowstatus)
 {
 	struct net_device *dev;
 	struct sk_buff *nskb;
 	struct can_skb_ext *csx;
 	struct canfd_frame *ncf;
 	struct isotp_sock *so = isotp_sk(sk);
 	int can_send_ret;
 
 	/* no creation of flow control frames in listen mode */
 	if (so->opt.flags & CAN_ISOTP_LISTEN_MODE)
-		return 0;
+		return;
 
 	nskb = alloc_skb(so->ll.mtu, gfp_any());
 	if (!nskb)
-		return 1;
+		return;
 
 	csx = can_skb_ext_add(nskb);
 	if (!csx) {
 		kfree_skb(nskb);
-		return 1;
+		return;
 	}
 
 	dev = dev_get_by_index(sock_net(sk), so->ifindex);
 	if (!dev) {
 		kfree_skb(nskb);
-		return 1;
+		return;
 	}
 
 	csx->can_iif = dev->ifindex;
 	nskb->dev = dev;
 	can_skb_set_owner(nskb, sk);
@@ -354,11 +354,10 @@ static int isotp_send_fc(struct sock *sk, int ae, u8 flowstatus)
 
 	/* start rx timeout watchdog */
 	hrtimer_start(&so->rxtimer,
 		      ktime_set(ISOTP_TIMEOUT, so->frame_txtime),
 		      HRTIMER_MODE_REL_SOFT);
-	return 0;
 }
 
 static void isotp_rcv_skb(struct sk_buff *skb, struct sock *sk)
 {
 	struct sockaddr_can *addr = (struct sockaddr_can *)skb->cb;
@@ -444,27 +443,27 @@ static bool chk_pad_fail(struct isotp_sock *so, struct canfd_frame *cf,
 	return false;
 }
 
 static void isotp_send_cframe(struct isotp_sock *so);
 
-static int isotp_rcv_fc(struct isotp_sock *so, struct canfd_frame *cf, int ae)
+static void isotp_rcv_fc(struct isotp_sock *so, struct canfd_frame *cf, int ae)
 {
 	struct sock *sk = &so->sk;
 	int tx_err = EBADMSG; /* default for unknown FC status */
 
 	if (READ_ONCE(so->tx.state) != ISOTP_WAIT_FC &&
 	    READ_ONCE(so->tx.state) != ISOTP_WAIT_FIRST_FC)
-		return 0;
+		return;
 
 	hrtimer_cancel(&so->txtimer);
 
 	/* isotp_tx_timeout() may have given up on this job while
 	 * hrtimer_cancel() above waited for it to finish => recheck
 	 */
 	if (READ_ONCE(so->tx.state) != ISOTP_WAIT_FC &&
 	    READ_ONCE(so->tx.state) != ISOTP_WAIT_FIRST_FC)
-		return 1;
+		return;
 
 	if ((cf->len < ae + FC_CONTENT_SZ) ||
 	    ((so->opt.flags & ISOTP_CHECK_PADDING) &&
 	     chk_pad_fail(so, cf, ae + FC_CONTENT_SZ, so->opt.rxpad_content))) {
 		/* malformed PDU - report 'not a data message' */
@@ -474,11 +473,11 @@ static int isotp_rcv_fc(struct isotp_sock *so, struct canfd_frame *cf, int ae)
 
 		isotp_set_tx_result(so, so->tx_gen, EBADMSG);
 		/* set to IDLE after publishing tx_result */
 		smp_store_release(&so->tx.state, ISOTP_IDLE);
 		wake_up_interruptible(&so->wait);
-		return 1;
+		return;
 	}
 
 	/* get static/dynamic communication params from first/every FC frame */
 	if (READ_ONCE(so->tx.state) == ISOTP_WAIT_FIRST_FC ||
 	    so->opt.flags & CAN_ISOTP_DYN_FC_PARMS) {
@@ -539,47 +538,45 @@ static int isotp_rcv_fc(struct isotp_sock *so, struct canfd_frame *cf, int ae)
 		isotp_set_tx_result(so, so->tx_gen, tx_err);
 		/* set to IDLE after publishing tx_result */
 		smp_store_release(&so->tx.state, ISOTP_IDLE);
 		wake_up_interruptible(&so->wait);
 	}
-	return 0;
 }
 
-static int isotp_rcv_sf(struct sock *sk, struct canfd_frame *cf, int pcilen,
-			struct sk_buff *skb, int len)
+static void isotp_rcv_sf(struct sock *sk, struct canfd_frame *cf, int pcilen,
+			 struct sk_buff *skb, int len)
 {
 	struct isotp_sock *so = isotp_sk(sk);
 	struct sk_buff *nskb;
 
 	hrtimer_cancel(&so->rxtimer);
 	WRITE_ONCE(so->rx.state, ISOTP_IDLE);
 
 	if (!len || len > cf->len - pcilen)
-		return 1;
+		return;
 
 	if ((so->opt.flags & ISOTP_CHECK_PADDING) &&
 	    chk_pad_fail(so, cf, pcilen + len, so->opt.rxpad_content)) {
 		/* malformed PDU - report 'not a data message' */
 		sk->sk_err = EBADMSG;
 		if (!sock_flag(sk, SOCK_DEAD))
 			sk_error_report(sk);
-		return 1;
+		return;
 	}
 
 	nskb = alloc_skb(len, gfp_any());
 	if (!nskb)
-		return 1;
+		return;
 
 	memcpy(skb_put(nskb, len), &cf->data[pcilen], len);
 
 	nskb->tstamp = skb->tstamp;
 	nskb->dev = skb->dev;
 	isotp_rcv_skb(nskb, sk);
-	return 0;
 }
 
-static int isotp_rcv_ff(struct sock *sk, struct canfd_frame *cf, int ae)
+static void isotp_rcv_ff(struct sock *sk, struct canfd_frame *cf, int ae)
 {
 	struct isotp_sock *so = isotp_sk(sk);
 	unsigned int sf_max;
 	int i;
 	int ff_pci_sz;
@@ -590,11 +587,11 @@ static int isotp_rcv_ff(struct sock *sk, struct canfd_frame *cf, int ae)
 	/* get the used sender LL_DL from the (first) CAN frame data length */
 	so->rx.ll_dl = padlen(cf->len);
 
 	/* the first frame has to use the entire frame up to LL_DL length */
 	if (cf->len != so->rx.ll_dl)
-		return 1;
+		return;
 
 	/* get the FF_DL */
 	so->rx.len = (cf->data[ae] & 0x0F) << 8;
 	so->rx.len += cf->data[ae + 1];
 
@@ -609,21 +606,21 @@ static int isotp_rcv_ff(struct sock *sk, struct canfd_frame *cf, int ae)
 		so->rx.len += cf->data[ae + 5];
 		ff_pci_sz = FF_PCI_SZ32;
 
 		/* unneeded escape sequence => ignore PDU according to spec */
 		if (so->rx.len <= MAX_12BIT_PDU_SIZE)
-			return 1;
+			return;
 	}
 
 	/* the PDU must not fit into a SF (FF_DLmin) */
 	if (so->rx.ll_dl == CAN_MAX_DLEN)
 		sf_max = CAN_MAX_DLEN - SF_PCI_SZ4 - ae;
 	else
 		sf_max = so->rx.ll_dl - SF_PCI_SZ8 - ae;
 
 	if (so->rx.len <= sf_max)
-		return 1;
+		return;
 
 	/* PDU size > default => try max_pdu_size
 	 *
 	 * This buffer is not accounted to a memory cgroup: In softirq
 	 * context the charge would either have to be forced beyond the
@@ -639,11 +636,11 @@ static int isotp_rcv_ff(struct sock *sk, struct canfd_frame *cf, int ae)
 	}
 
 	if (so->rx.len > so->rx.buflen) {
 		/* send FC frame with overflow status */
 		isotp_send_fc(sk, ae, ISOTP_FC_OVFLW);
-		return 1;
+		return;
 	}
 
 	/* copy the first received data bytes */
 	so->rx.idx = 0;
 	for (i = ae + ff_pci_sz; i < so->rx.ll_dl; i++)
@@ -657,41 +654,40 @@ static int isotp_rcv_ff(struct sock *sk, struct canfd_frame *cf, int ae)
 	hrtimer_start(&so->rxtimer, ktime_set(ISOTP_TIMEOUT, 0),
 		      HRTIMER_MODE_REL_SOFT);
 
 	/* send our first FC frame */
 	isotp_send_fc(sk, ae, ISOTP_FC_CTS);
-	return 0;
 }
 
-static int isotp_rcv_cf(struct sock *sk, struct canfd_frame *cf, int ae,
-			struct sk_buff *skb)
+static void isotp_rcv_cf(struct sock *sk, struct canfd_frame *cf, int ae,
+			 struct sk_buff *skb)
 {
 	struct isotp_sock *so = isotp_sk(sk);
 	struct sk_buff *nskb;
 	int i;
 
 	/* CFs are never longer than the FF */
 	if (cf->len > so->rx.ll_dl)
-		return 1;
+		return;
 
 	/* CFs have usually the LL_DL length */
 	if (cf->len < so->rx.ll_dl) {
 		/* only the last CF may be shorter: drop it when the
 		 * missing PDU bytes exceed its possible payload
 		 */
 		if (so->rx.len - so->rx.idx > cf->len - ae - N_PCI_SZ)
-			return 1;
+			return;
 	}
 
 	if (READ_ONCE(so->rx.state) != ISOTP_WAIT_DATA)
-		return 0;
+		return;
 
 	/* drop if timestamp gap is less than force_rx_stmin nano secs */
 	if (so->opt.flags & CAN_ISOTP_FORCE_RXSTMIN) {
 		if (ktime_to_ns(ktime_sub(skb->tstamp, so->lastrxcf_tstamp)) <
 		    so->force_rx_stmin)
-			return 0;
+			return;
 
 		so->lastrxcf_tstamp = skb->tstamp;
 	}
 
 	/* stop the rx timeout only for valid CFs (checked above) */
@@ -699,21 +695,21 @@ static int isotp_rcv_cf(struct sock *sk, struct canfd_frame *cf, int ae,
 
 	/* isotp_rx_timer_handler() may have raced us for so->rx.state
 	 * while hrtimer_cancel() above waited for it to finish => recheck
 	 */
 	if (READ_ONCE(so->rx.state) != ISOTP_WAIT_DATA)
-		return 1;
+		return;
 
 	if ((cf->data[ae] & 0x0F) != so->rx.sn) {
 		/* wrong sn detected - report 'illegal byte sequence' */
 		sk->sk_err = EILSEQ;
 		if (!sock_flag(sk, SOCK_DEAD))
 			sk_error_report(sk);
 
 		/* reset rx state */
 		WRITE_ONCE(so->rx.state, ISOTP_IDLE);
-		return 1;
+		return;
 	}
 	so->rx.sn++;
 	so->rx.sn %= 16;
 
 	for (i = ae + N_PCI_SZ; i < cf->len; i++) {
@@ -730,37 +726,36 @@ static int isotp_rcv_cf(struct sock *sk, struct canfd_frame *cf, int ae,
 		    chk_pad_fail(so, cf, i + 1, so->opt.rxpad_content)) {
 			/* malformed PDU - report 'not a data message' */
 			sk->sk_err = EBADMSG;
 			if (!sock_flag(sk, SOCK_DEAD))
 				sk_error_report(sk);
-			return 1;
+			return;
 		}
 
 		nskb = alloc_skb(so->rx.len, gfp_any());
 		if (!nskb)
-			return 1;
+			return;
 
 		memcpy(skb_put(nskb, so->rx.len), so->rx.buf,
 		       so->rx.len);
 
 		nskb->tstamp = skb->tstamp;
 		nskb->dev = skb->dev;
 		isotp_rcv_skb(nskb, sk);
-		return 0;
+		return;
 	}
 
 	/* start rx timeout, isotp_send_fc() restarts it */
 	hrtimer_start(&so->rxtimer, ktime_set(ISOTP_TIMEOUT, 0),
 		      HRTIMER_MODE_REL_SOFT);
 
 	/* perform blocksize handling, if enabled */
 	if (!so->rxfc.bs || ++so->rx.bs < so->rxfc.bs)
-		return 0;
+		return;
 
 	/* we reached the specified blocksize so->rxfc.bs */
 	isotp_send_fc(sk, ae, ISOTP_FC_CTS);
-	return 0;
 }
 
 static void isotp_rcv(struct sk_buff *skb, void *data)
 {
 	struct sock *sk = (struct sock *)data;

-- 
2.53.0


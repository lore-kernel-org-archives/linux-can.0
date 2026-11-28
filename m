Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795888148;
	b=x7sL3AVsrtj9vUiMNgyO0ml9AWD0H59NkpH+HxTaMoBujiwUskzWZ6s9izp5wXeBABkv
	 Fmm/Q9BSNY7khVlVDq/NUX6hZ9w4SMUdHP51y3OyNjHrqBp7rjDtWiJSl40A8dI6Lv5Hp
	 NA6gnurhj41pdkHJP4CnQL/QCDQk4ivTHaYSuVMk7m97vM+FOoje3bZPvPDPG14c6bFPV
	 UGR4rhEbiF7dmbylv9s6ZvLdllw6W4mZHk6g+lj2ZLAlVOahCwec8ghpDX9JDhMRW7w4U
	 z55l/GrL6+OSgLPDqtAiaKo7mMaCjCW7aaM+wQPHoV613LZE9rQMNPMnxELfGEKN0zA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795888148;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=3qqr1D+5sjFsXBJrlJG9Zn8PPefF/W6RgvPXIK7AHJU=;
	b=eBXK+aGQJscAOw6w8Fv1b+C/4XWJw+AaM+Qh5c3DWLzT1r5lMXSK3F2zStvxRs2BlqC+
	 LFvPSGK94ZCxnw3g9oyZZl2cKQ5xU6DGdcYbdP3TAB0Wv/Xfzsk9gphhWF6p4EMPdkxE7
	 aRqTgJuZ1zaJ8L7kvGcjpbhX4Rai+603bwGhhtSSvqeIqT0O6pfDicqjjSlQeizlhFNE7
	 c3AOiLJqqLjbltrWYU1occ0PIOpNLjNygCCS07C1DRC9dI1Iv/YDrci3jm4Bp1fEK3dMp
	 EQMLbtvHq/Pe1HFUPMpzQOYnHxofSW6NiH+zE7dQWMkT8kWh5zjLrxGjVUQiOvVLYmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=KszCG3nX;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=0seIojN5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 879CE606A68F
	for <linux-can@vger.kernel.org>; Sat, 28 Nov 2026 17:49:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 879CE606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=KszCG3nX;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=0seIojN5
ARC-Seal: i=1; a=rsa-sha256; t=1795888145; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=twiSN1/VLijIGIFFT2Z2gc9X0vMSXToXNlt916AD9C//Z9JaNsOYTCSfozDkwbte7J
    GyY0HNJ6YjNUvTbPZlbdYEj1zBzhUeS6ok+UM45uvRfkIbfDzC2uoQfVQGG01l12jIhc
    TY6LqrxBALnmo2vEsyf5Sl6SUKKwF+MaRdz5VO7eirh3P24PyWdg6uUIYjDX8mQHqeZ+
    VOthP0xfOaLtMuQShsRbh0mUuc966Jw/0BtIehdOn/IiC5RrPyGT9YHlFXZmgpQtP/Qm
    udF5SSZuXtRlh1QjJKi47clYIOfEdmj6rnJ9MJOBv2gPJUlkx8l71+RTg7IW3Xw5srL1
    TFVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888145;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=3qqr1D+5sjFsXBJrlJG9Zn8PPefF/W6RgvPXIK7AHJU=;
    b=f/KyrNBlkpJ3vOZ7BClLBaJtb2xx8yfjNHZofVOhAl/86biqdfFLW9sZuinK8Hg52k
    pmBK0vEeVZD3z8GMgJacoGpl137mcPGlV67zG8qfGOCOjBy82Dxrf8s5C1pQ63ugUJDX
    wE2gYjRGqsXxaLfZqF7WDPBp/y2wZfPq5ufOK2/x/ot3evTt1wQmpiT9D7lR/X2HFltY
    m2AgKLMSesETnPDUXJnvT4L+/T3pyN1uv5hvXNJGkzgWj18obEo6w2ZdsjWVj4qR6j2E
    ls4noXIQGcu9rU7TccQIBqkD+z8wX4nkeAgu6eJ7+D0YCQf+5pvnNKdVYqUXPN3uudNl
    xOKg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888145;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=3qqr1D+5sjFsXBJrlJG9Zn8PPefF/W6RgvPXIK7AHJU=;
    b=KszCG3nXgt3Qech2pjeNFDl/q+qV4SWpDN4XEGH7WRA0eZZ29yGxoj2/2caQtlCk/B
    lMleIf4HIXkwmjJ01C+hA9QfxO+D1J83ns/IYWvKGvLxahUUiLKq+3s9GxiZJFtaH/CE
    EyOsJQnhWjbg9y6GcgkA26AmxYgmfjNKktBk+ywAa8ueVnSTJtLBAPfCGYZi/bv7f0ZK
    EpOmBRr0YybUrgTHIkM0jCpZ7SNfOW/HpD3EM/dCgKfEPR6ZXKoHG7Y1Kjqm+jxN8sag
    f1S1WTQ4Xjndvtv+2yl+WgjbatDFRVXT6EvsflFRN6V8sSH34ECIbxau63GrVSShBdPU
    aAUA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1795888145;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=3qqr1D+5sjFsXBJrlJG9Zn8PPefF/W6RgvPXIK7AHJU=;
    b=0seIojN51vlgb/ukADp3fSeD7iAawhVqkzDZh71NsjNfYWDlLeF+FSDK+Vovt5T6aK
    YevNpm+rg2TIoidRbhAw==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2ASHn51VP
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 28 Nov 2026 18:49:05 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Sat, 28 Nov 2026 18:49:12 +0100
Subject: [PATCH can-next v2 20/22] can: isotp: change return type of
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
Message-Id: <20261128-getsockopt-memcg-isotp-v2-20-034ba95e17a4@hartkopp.net>
References: <20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net>
In-Reply-To: <20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795888142; l=9808;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=vUM2e1zJzwDKd6zxHaFDKcQcHQdUcbYK8VMCGfpaaUo=;
 b=8FYj4HVCDz5mDk+hoEK702QsqD4x89P28b8jfYA0Ti65sgIH7ZxfcaGQ4lv3di+8ojOSE86p8
 I4uj1fcLfRlC/KAcsBlY2jwjAfwFBcSBsFaDOBSO60bRK2CKTT7JBd9
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

The return values of some functions have never been used and needed.
Make those functions void to remove unused return values.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 67 ++++++++++++++++++++++++++-------------------------------
 1 file changed, 31 insertions(+), 36 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index e3c93109b004..991d1ccd3197 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -284,37 +284,37 @@ static enum hrtimer_restart isotp_rx_timer_handler(struct hrtimer *hrtimer)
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
@@ -355,11 +355,10 @@ static int isotp_send_fc(struct sock *sk, int ae, u8 flowstatus)
 
 	/* start rx timeout watchdog */
 	hrtimer_start(&so->rxtimer,
 		      ktime_set(ISOTP_FC_TIMEOUT, so->frame_txtime),
 		      HRTIMER_MODE_REL_SOFT);
-	return 0;
 }
 
 static void isotp_rcv_skb(struct sk_buff *skb, struct sock *sk)
 {
 	struct sockaddr_can *addr = (struct sockaddr_can *)skb->cb;
@@ -445,27 +444,27 @@ static bool chk_pad_fail(struct isotp_sock *so, struct canfd_frame *cf,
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
@@ -475,11 +474,11 @@ static int isotp_rcv_fc(struct isotp_sock *so, struct canfd_frame *cf, int ae)
 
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
 	hrtimer_start(&so->rxtimer, ktime_set(ISOTP_FC_TIMEOUT, 0),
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
 	hrtimer_start(&so->rxtimer, ktime_set(ISOTP_FC_TIMEOUT, 0),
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


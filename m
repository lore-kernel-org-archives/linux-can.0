Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796476809;
	b=z/B0in8WWw2sNEN2oNd35o3YRWfOhdlcgSYrfze3lf+cVoYuIXyuLpJMy8SZWoUAj3FV
	 WqMIfMdnIquPMOL7BrCTNGaQnE1DyWmoE5Jd2clbC7DUXy07PegQiVSJJDSUH1bFuPxEi
	 STxID58oBw28XmJ9nWNPegmy83yk/5TSTL7FkvnhxIwrni3hhcFhN0Pk7RQA5u3rBH1Rj
	 hWHpM88o6VRI2gQJnDdmKe/Z6AN9ZDMpx5VRMqPgnaJiRFVO0NcfQuqtfExZjsUyzri6P
	 /9NFXcUEyC+v1RJnhwgdThcj+yjsBWygoQoaMI12wojTfy7c2WysYshkukenD/wfc6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796476809;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=/VHwPQDOiJT1UH8hBoG28UmW9uD95/7GKKddWncrAsg=;
	b=BVD/xWgYMwV17NYfOZHFTx/rhMYt92EBf12IUYQniqS0Q60bgHjH5IGbBV7n5hWVaP4A
	 6kgvjDImY+b/3elw1w8kVMUiVN2tWkNs4DQuvg+DQS8PSst9i2XT2XRPEhA5phDpPeTKd
	 jm4sL/9u5e+37Kkfgg/ankUvueUgS1vYhm1y+g2R5fmsvb7X2tzchACJvnqqVs1BgXUbS
	 3ilsIU74TH1TjL+EpqMiOuzpUSCybT3vdsVMyVO6y32L32Nv8U2AGKZCatPw3RbOzHQu3
	 +ZTbXEGOqt/1UoKn5p2kLZwJJcpjfHnP59fwaauh/zrXU3G4PFKy2CspFGGJCy2TBig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Xmn9Y1ln;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=IsDvXM1h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.82
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD6BB606A339
	for <linux-can@vger.kernel.org>; Sat,  5 Dec 2026 13:20:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD6BB606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=Xmn9Y1ln;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=IsDvXM1h
ARC-Seal: i=1; a=rsa-sha256; t=1796476799; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=YQEzhgCHVQbmkCctJRkLGHYnItngHPIhbnhyZLmS5H6hjGxYymECivYSwZQX/OyGhM
    ltB8v6f8M8phgHNrWRSQJ9Jr85PNF1poXYcL3AAq7NGKzUUTiVw7wUwh/5ibdTWm2gPd
    G6Mfc1qiMWStDpFsx1CpHGhxV8+W/kazvAJAssLOoMlGJwDcJ1QvMaXRUokYwOs2/cV3
    Vn6stOekp7m/27x1Eyt/cLQFkWk7HCspdtB5wprs3iBDR9Gbe1TB0PAtZNMQkJ3WU6g/
    fe3lLtgBv/amM7hksNMR0azEoO7iXypBrXkiRizJy7XiooTd9uu0CJKI5i2gVX0uAXg3
    8Mzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476799;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=/VHwPQDOiJT1UH8hBoG28UmW9uD95/7GKKddWncrAsg=;
    b=Q8mgoJfxMt3LqDZsFdlxytkjj8L8bD/jrocRhMJrJUlrVLtIDDg9qOCPzGkyyueT+4
    +tRZTrSe9l7q3T3LKjQufmEQYB3Ku0547W3pQs5jclOC0mX/Unh2yTUYZDaQm32ikRP8
    zSQ/piHmgsbU2e7eAk0PYKTIcZUlOpfYRygo5xsT/RSzqEVggI1p6SyiQq4rgUhhCSge
    rxt9rDfODS8vlp/3HwzD7bAp+LdYXtmD1bdAQ6v7X2ArGbVRTUyBKusWO2wWmOXJ4V0M
    WifCO0taNWQA0CZZhz0d7TZ/ykk7o/0iyEEjipBL3QMtCJpUGbrs+VAG2toLLigwL539
    Acvg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796476799;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=/VHwPQDOiJT1UH8hBoG28UmW9uD95/7GKKddWncrAsg=;
    b=Xmn9Y1ln1isF5aflX3trq+sQsxjmGLy2JEA5HdAxyilmQ/ApQaIIEmq9k0kkQrMVfJ
    mnztJFsuKXicgSV4XT4Fe0GtQK83WboEth4XvlqaG9jN1tZfKUTepjxlWThJtoXkkc8R
    5TWGBPAVGZBh+c7YfwdcFgQUqUKMjAbzkVHAqBtapdBog6jOSw9/sgGntdTyA9mOuphV
    TkB3APh5Rmhl5avASx5tMov6Zn4qGFNhIJ0cKxPsg+XyHS7eFTPZgOad7eArrYJuu6Iq
    VZaPmJoj5gxHcQcI4WCmU4LNTDiMukzQ6kE2MUL91lzbQDo9dDlBMQMD23ACLG/u8q4e
    4Ddw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796476799;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=/VHwPQDOiJT1UH8hBoG28UmW9uD95/7GKKddWncrAsg=;
    b=IsDvXM1h+e1/WwIv6M946Z2OtQqF+KzrgmtZyXqEpm9G/bNuhrRBd511YDondkQFLW
    oTiI0/pxAnYB3WH6EFCQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTRoMrpo2antmNh0Q3gGKVwU7ZC2lzyjLHnGeU7QQZaOO/3rpqJ0="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B5DJxboE
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 5 Dec 2026 14:19:59 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Sat, 05 Dec 2026 14:20:00 +0100
Subject: [PATCH can-next v6 08/24] can: isotp: add N_As timeout monitoring
 for SF/FF/CF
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
Message-Id: <20261205-getsockopt-memcg-isotp-v6-8-9d42c52a90df@hartkopp.net>
References: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
In-Reply-To: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Wentian Ye <yewentian395@gmail.com>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796476798; l=13743;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=QCVRVG+i6hbhA8G0ZEuQhk3uggxshi3CiNiTPqzAlXA=;
 b=xRhuzcelEx3U5he+9e66ayjQ/ozE5Sk6KBqSHTICd/IPlteHvMPRhO9lZEy8UCVY7I67fHW73
 z8TGfnNF9j/DO9FSdyIGTqfZ/jtY5Atu16sC7YyD4FEI0aTBQa3IN5p
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

ISO 15765-2 supervises the transmission of a CAN frame on the sender
side with the N_As timeout of 1000 ms. The flow control timeout N_Bs is
started with the transmission confirmation of the first frame.

So far the transmission of SF and CF frames (and of the FF in the
CAN_ISOTP_CF_BROADCAST mode) was supervised with a local echo timeout
of 2 s (e.g. to cover N_As timeout + N_Bs timeout).

The FF with flow control was not supervised at all and the FC timeout
was started with the transmission request of the FF, so that a delayed
transmission of the FF shortened the time for the FC of the receiver.
The frame transmission time (frame_txtime), which is documented as
N_As/N_Ar, was not considered for this timeout.

Consistently supervise the transmission of all SF, FF and CF frames
with the specified N_As timeout of 1 s by using the local echo facility
that can provide the required L_Data confirmation trigger.

This enables the start of the FC timeout (N_Bs) at FF tx confirmation
time. An FC answer that is received before the local echo of the FF
also confirms the transmission of the FF.

When can_send() fails for the first frame, all tx timers are stopped,
as a FC that has been received in the meantime may have started them.

Replace ISOTP_FC_TIMEOUT (1 s) and ISOTP_ECHO_TIMEOUT (2 s) with the
ISO specified general ISOTP_TIMEOUT (1 s) for those defined cases and
document the ECOMM error for the N_As (local echo) timeout.

As the transmission is now supervised with the N_As timeout of 1 s
instead of the former local echo timeout of 2 s, the ECOMM error may be
reported earlier. As the FC timeout (N_Bs) is now started with the local
echo of the FF, a delayed transmission of the FF may lead to a later
ECOMM error for a missing FC.

Reported-by: Wentian Ye <yewentian395@gmail.com>
Closes: https://lore.kernel.org/linux-can/eb5e9618-3dbf-42cb-a635-752ff9fbcb99@hartkopp.net/
Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 Documentation/networking/iso15765-2.rst |  2 +-
 net/can/isotp.c                         | 68 ++++++++++++++++++++-------------
 2 files changed, 42 insertions(+), 28 deletions(-)

diff --git a/Documentation/networking/iso15765-2.rst b/Documentation/networking/iso15765-2.rst
index 32d324543d65..3f768ae1cde5 100644
--- a/Documentation/networking/iso15765-2.rst
+++ b/Documentation/networking/iso15765-2.rst
@@ -346,11 +346,11 @@ RX path errors
 
 TX path errors
 ~~~~~~~~~~~~~~
 
 ========== =================================================================
--ECOMM     flow control reception timeout
+-ECOMM     flow control or local echo reception timeout
 -EMSGSIZE  flow control reception overflow
 -EBADMSG   flow control reception with wrong layout/padding
 ========== =================================================================
 
 Examples
diff --git a/net/can/isotp.c b/net/can/isotp.c
index d327b56333a0..493bad6f9a6a 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -5,11 +5,11 @@
  * userspace.
  *
  * - RX path timeout of data reception leads to -ETIMEDOUT
  * - RX path SN mismatch leads to -EILSEQ
  * - RX path data reception with wrong padding leads to -EBADMSG
- * - TX path flowcontrol reception timeout leads to -ECOMM
+ * - TX path flowcontrol or local echo reception timeout leads to -ECOMM
  * - TX path flowcontrol reception overflow leads to -EMSGSIZE
  * - TX path flowcontrol reception with wrong layout/padding leads to -EBADMSG
  * - when a transfer (tx) is on the run the next write() blocks until it's done
  * - use CAN_ISOTP_WAIT_TX_DONE flag to block the caller until the PDU is sent
  * - as we have static buffers the check whether the PDU fits into the buffer
@@ -123,12 +123,11 @@ MODULE_PARM_DESC(max_pdu_size, "maximum isotp pdu size (default "
 /* Flow Status given in FC frame */
 #define ISOTP_FC_CTS 0		/* clear to send */
 #define ISOTP_FC_WT 1		/* wait */
 #define ISOTP_FC_OVFLW 2	/* overflow */
 
-#define ISOTP_FC_TIMEOUT 1	/* 1 sec */
-#define ISOTP_ECHO_TIMEOUT 2	/* 2 secs */
+#define ISOTP_TIMEOUT 1		/* 1 sec (N_As, N_Bs, N_Cr) */
 #define ISOTP_MAX_FRAME_TXTIME_NS NSEC_PER_SEC /* N_As/N_Ar timeout */
 
 /* so->tx_result[so->tx_gen % ISOTP_TX_RESULT_SLOTS] holds the packed value
  * (err << ISOTP_TX_RESULT_GEN_BITS | gen) for each tx generation slot, so it
  * can be handled with a single READ_ONCE()/WRITE_ONCE() access.
@@ -174,11 +173,11 @@ struct isotp_sock {
 	struct can_isotp_fc_options rxfc, txfc;
 	struct can_isotp_ll_options ll;
 	u32 frame_txtime;
 	u32 force_tx_stmin;
 	u32 force_rx_stmin;
-	u32 cfecho; /* consecutive frame echo tag */
+	u32 cfecho; /* SF/FF/CF echo tag */
 	u32 tx_gen; /* transfer generation, increased per new tx transfer */
 	u32 tx_result[ISOTP_TX_RESULT_SLOTS]; /* per-generation result slots */
 	struct tpcon rx, tx;
 	struct list_head notifier;
 	wait_queue_head_t wait;
@@ -352,11 +351,11 @@ static int isotp_send_fc(struct sock *sk, int ae, u8 flowstatus)
 
 	/* reset last CF frame rx timestamp for rx stmin enforcement */
 	so->lastrxcf_tstamp = ktime_set(0, 0);
 
 	/* start rx timeout watchdog */
-	hrtimer_start(&so->rxtimer, ktime_set(ISOTP_FC_TIMEOUT, 0),
+	hrtimer_start(&so->rxtimer, ktime_set(ISOTP_TIMEOUT, 0),
 		      HRTIMER_MODE_REL_SOFT);
 	return 0;
 }
 
 static void isotp_rcv_skb(struct sk_buff *skb, struct sock *sk)
@@ -452,11 +451,20 @@ static int isotp_rcv_fc(struct isotp_sock *so, struct canfd_frame *cf, int ae)
 
 	if (READ_ONCE(so->tx.state) != ISOTP_WAIT_FC &&
 	    READ_ONCE(so->tx.state) != ISOTP_WAIT_FIRST_FC)
 		return 0;
 
+	/* stop the FC timeout (N_Bs). A FC that is received before the
+	 * local echo of the FF confirms the transmission of the FF, so
+	 * stop its echo timeout (N_As) as well. Only one of the timers is
+	 * active, both are stopped before the state is checked again.
+	 */
 	hrtimer_cancel(&so->txtimer);
+	if (READ_ONCE(so->tx.state) == ISOTP_WAIT_FIRST_FC) {
+		hrtimer_cancel(&so->echotimer);
+		WRITE_ONCE(so->cfecho, 0);
+	}
 
 	/* isotp_tx_timeout() may have given up on this job while
 	 * hrtimer_cancel() above waited for it to finish => recheck
 	 */
 	if (READ_ONCE(so->tx.state) != ISOTP_WAIT_FC &&
@@ -509,18 +517,18 @@ static int isotp_rcv_fc(struct isotp_sock *so, struct canfd_frame *cf, int ae)
 	switch (cf->data[ae] & 0x0F) {
 	case ISOTP_FC_CTS:
 		so->tx.bs = 0;
 		WRITE_ONCE(so->tx.state, ISOTP_SENDING);
 		/* send CF frame and enable echo timeout handling */
-		hrtimer_start(&so->echotimer, ktime_set(ISOTP_ECHO_TIMEOUT, 0),
+		hrtimer_start(&so->echotimer, ktime_set(ISOTP_TIMEOUT, 0),
 			      HRTIMER_MODE_REL_SOFT);
 		isotp_send_cframe(so);
 		break;
 
 	case ISOTP_FC_WT:
 		/* start timer to wait for next FC frame */
-		hrtimer_start(&so->txtimer, ktime_set(ISOTP_FC_TIMEOUT, 0),
+		hrtimer_start(&so->txtimer, ktime_set(ISOTP_TIMEOUT, 0),
 			      HRTIMER_MODE_REL_SOFT);
 		break;
 
 	case ISOTP_FC_OVFLW:
 		/* overflow on receiver side - report 'message too long' */
@@ -643,11 +651,11 @@ static int isotp_rcv_ff(struct sock *sk, struct canfd_frame *cf, int ae)
 	/* initial setup for this pdu reception */
 	so->rx.sn = 1;
 	WRITE_ONCE(so->rx.state, ISOTP_WAIT_DATA);
 
 	/* start rx timeout, isotp_send_fc() restarts it */
-	hrtimer_start(&so->rxtimer, ktime_set(ISOTP_FC_TIMEOUT, 0),
+	hrtimer_start(&so->rxtimer, ktime_set(ISOTP_TIMEOUT, 0),
 		      HRTIMER_MODE_REL_SOFT);
 
 	/* send our first FC frame */
 	isotp_send_fc(sk, ae, ISOTP_FC_CTS);
 	return 0;
@@ -736,11 +744,11 @@ static int isotp_rcv_cf(struct sock *sk, struct canfd_frame *cf, int ae,
 		isotp_rcv_skb(nskb, sk);
 		return 0;
 	}
 
 	/* start rx timeout, isotp_send_fc() restarts it */
-	hrtimer_start(&so->rxtimer, ktime_set(ISOTP_FC_TIMEOUT, 0),
+	hrtimer_start(&so->rxtimer, ktime_set(ISOTP_TIMEOUT, 0),
 		      HRTIMER_MODE_REL_SOFT);
 
 	/* perform blocksize handling, if enabled */
 	if (!so->rxfc.bs || ++so->rx.bs < so->rxfc.bs)
 		return 0;
@@ -986,11 +994,11 @@ static void isotp_rcv_echo(struct sk_buff *skb, void *data)
 {
 	struct sock *sk = (struct sock *)data;
 	struct isotp_sock *so = isotp_sk(sk);
 	struct can_skb_ext *csx = can_skb_ext_find(skb);
 
-	/* only handle my own local echo CF/SF skb's (no FF!) */
+	/* only handle my own local echo skb's */
 	if (skb->sk != sk)
 		return;
 
 	if (WARN_ON_ONCE(!csx))
 		return;
@@ -1005,13 +1013,20 @@ static void isotp_rcv_echo(struct sk_buff *skb, void *data)
 		goto out_unlock;
 
 	/* cancel local echo timeout */
 	hrtimer_cancel(&so->echotimer);
 
-	/* local echo skb with consecutive frame has been consumed */
+	/* local echo skb has been consumed */
 	WRITE_ONCE(so->cfecho, 0);
 
+	/* the FF has been sent => start the FC timeout (N_Bs) */
+	if (READ_ONCE(so->tx.state) == ISOTP_WAIT_FIRST_FC) {
+		hrtimer_start(&so->txtimer, ktime_set(ISOTP_TIMEOUT, 0),
+			      HRTIMER_MODE_REL_SOFT);
+		goto out_unlock;
+	}
+
 	/* claiming a transfer also takes so->rx_lock, so a plain recheck
 	 * is enough: so->tx.state can't have flipped to ISOTP_SENDING for
 	 * a new claim while we're still in here
 	 */
 	if (READ_ONCE(so->tx.state) != ISOTP_SENDING)
@@ -1028,19 +1043,19 @@ static void isotp_rcv_echo(struct sk_buff *skb, void *data)
 	}
 
 	if (so->txfc.bs && so->tx.bs >= so->txfc.bs) {
 		/* stop and wait for FC with timeout */
 		WRITE_ONCE(so->tx.state, ISOTP_WAIT_FC);
-		hrtimer_start(&so->txtimer, ktime_set(ISOTP_FC_TIMEOUT, 0),
+		hrtimer_start(&so->txtimer, ktime_set(ISOTP_TIMEOUT, 0),
 			      HRTIMER_MODE_REL_SOFT);
 		goto out_unlock;
 	}
 
 	/* no gap between data frames needed => use burst mode */
 	if (!so->tx_gap) {
 		/* enable echo timeout handling */
-		hrtimer_start(&so->echotimer, ktime_set(ISOTP_ECHO_TIMEOUT, 0),
+		hrtimer_start(&so->echotimer, ktime_set(ISOTP_TIMEOUT, 0),
 			      HRTIMER_MODE_REL_SOFT);
 		isotp_send_cframe(so);
 		goto out_unlock;
 	}
 
@@ -1095,11 +1110,11 @@ static enum hrtimer_restart isotp_tx_timer_handler(struct hrtimer *hrtimer)
 					     txtimer);
 
 	return isotp_tx_timeout(so);
 }
 
-/* so->echotimer: fires when a sent CF/SF's local echo does not arrive */
+/* so->echotimer: fires when a sent SF/FF/CF's local echo does not arrive */
 static enum hrtimer_restart isotp_echo_timer_handler(struct hrtimer *hrtimer)
 {
 	struct isotp_sock *so = container_of(hrtimer, struct isotp_sock,
 					     echotimer);
 
@@ -1110,11 +1125,11 @@ static enum hrtimer_restart isotp_txfr_timer_handler(struct hrtimer *hrtimer)
 {
 	struct isotp_sock *so = container_of(hrtimer, struct isotp_sock,
 					     txfrtimer);
 
 	/* start echo timeout handling and cover below protocol error */
-	hrtimer_start(&so->echotimer, ktime_set(ISOTP_ECHO_TIMEOUT, 0),
+	hrtimer_start(&so->echotimer, ktime_set(ISOTP_TIMEOUT, 0),
 		      HRTIMER_MODE_REL_SOFT);
 
 	/* cfecho should be consumed by isotp_rcv_echo() here */
 	if (READ_ONCE(so->tx.state) == ISOTP_SENDING && !READ_ONCE(so->cfecho))
 		isotp_send_cframe(so);
@@ -1130,12 +1145,10 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 	struct can_skb_ext *csx;
 	struct net_device *dev;
 	struct canfd_frame *cf;
 	int ae;
 	int wait_tx_done;
-	s64 hrtimer_sec = ISOTP_ECHO_TIMEOUT;
-	struct hrtimer *tx_hrt = &so->echotimer;
 	u32 new_state = ISOTP_SENDING;
 	u32 my_gen;
 	u32 old_cfecho;
 	int off;
 	int err;
@@ -1244,11 +1257,11 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 		goto err_out_drop;
 	}
 
 	csx->can_iif = dev->ifindex;
 
-	/* set uid in tx skb to identify CF echo frames */
+	/* set uid in tx skb to identify the local echo frame */
 	can_set_skb_uid(csx);
 
 	so->tx.len = size;
 	so->tx.idx = 0;
 
@@ -1306,16 +1319,12 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 			WRITE_ONCE(so->cfecho, csx->can_skb_uid);
 		} else {
 			/* standard flow control check */
 			new_state = ISOTP_WAIT_FIRST_FC;
 
-			/* start timeout for FC */
-			hrtimer_sec = ISOTP_FC_TIMEOUT;
-			tx_hrt = &so->txtimer;
-
-			/* no CF echo tag for isotp_rcv_echo() (FF-mode) */
-			WRITE_ONCE(so->cfecho, 0);
+			/* set FF echo tag to start the FC timeout (FF-mode) */
+			WRITE_ONCE(so->cfecho, csx->can_skb_uid);
 		}
 	}
 
 	spin_lock_bh(&so->rx_lock);
 	if (READ_ONCE(so->tx.state) == ISOTP_SHUTDOWN) {
@@ -1328,11 +1337,11 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 		wake_up_interruptible(&so->wait);
 		return -EADDRNOTAVAIL;
 	}
 	/* WAIT_FIRST_FC for standard FF, else stays ISOTP_SENDING */
 	WRITE_ONCE(so->tx.state, new_state);
-	hrtimer_start(tx_hrt, ktime_set(hrtimer_sec, 0),
+	hrtimer_start(&so->echotimer, ktime_set(ISOTP_TIMEOUT, 0),
 		      HRTIMER_MODE_REL_SOFT);
 	spin_unlock_bh(&so->rx_lock);
 
 	/* send the first or only CAN frame */
 	cf->flags = so->ll.tx_flags;
@@ -1354,12 +1363,17 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 			/* don't touch timers and state of the new transfer */
 			spin_unlock_bh(&so->rx_lock);
 			return err;
 		}
 
-		/* no transmission -> no timeout monitoring */
-		hrtimer_cancel(tx_hrt);
+		/* no transmission -> no timeout monitoring. A FC that has
+		 * been received in the meantime may have armed the other
+		 * tx timers as well.
+		 */
+		hrtimer_cancel(&so->txfrtimer);
+		hrtimer_cancel(&so->txtimer);
+		hrtimer_cancel(&so->echotimer);
 		goto err_out_drop_locked;
 	}
 
 	if (wait_tx_done) {
 		/* wake up for:

-- 
2.53.0


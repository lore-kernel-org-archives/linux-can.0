Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796895141;
	b=teQBfQJSkreiCyhGy0bSUc4soS85bw0gaq6uw36oG09beQkfgLIvumeREYQvunkAxG8B
	 V8cp+Py+razb83oyYu48w0wWJ0vUBL681hrPJgYAw+XHzAjbSfJK8j256ljfpUXzQcXsE
	 giykARALyHD7tPKDaveMzMBCpd0M/PibPgMblnEDdGxoNQ+8KMGnNwaUTsUuCCqZzeoCp
	 LWA/LJ3sNw0KoKXEz1KS8zkJmFB6RkZe0vGIO7chXjbGdeL147HUJn2vwsMo94aVADW9b
	 xOWeDJFuFVu5YASkqNL1eeoDRZ+tP3q35NbfIg574/G2QftoFnD/SLyczJS775LbM0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895141;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZhqgVAvfXLHLSEkEfrTI0qZRIoHimYFXims/Q/O+uaE=;
	b=sc+1iozzd3VrWk0F4a+HcJSSs4k+oHKX4gGvGEft7UEiFUqu9/3SRgZGCyIPlPC2MDsa
	 iN4tw9mp/ooCQ7KUjEu3Pr5/8HiD3kY1WlfiRJD0YFAwXtIaQsvaP7M45ykReD9CBS7wp
	 IKA3W8ENT1ftvmJLeGqK9cNJvyVmQrOgyAdhCYnSYABEqnOvO+74acKB4pDMklJ4OGUs4
	 HU0ldJaH83tgmJCqUrkfg0vcOFRkMieBzYz2qZUQaHJg0vj1Nte4HHzzNC0GOBeDVW98W
	 9Ek8vjWI1qn5bdTxr1UufeXpw/N3wCfCRak9afViA0yk91hvVW39lkKK+0hi+b2Ql/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Xk6Y63CZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1F13606A6B9;
	Thu, 10 Dec 2026 09:32:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1F13606A6B9
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Xk6Y63CZ
Received: from pengutronix.de (p20030102af17cb009256b99205af552d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9256:b992:5af:552d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id EFF7B205C6E;
	Thu, 10 Dec 2026 10:32:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895137;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZhqgVAvfXLHLSEkEfrTI0qZRIoHimYFXims/Q/O+uaE=;
	b=Xk6Y63CZ+d/mwpMuDCc6LrRQ9646Xlj59Y3kYSN+goGcQtrkQJMlXwskw5IVEwrEP9o4yj
	a7maMWoppihVXFDMee9BlYMUF30Ng3YcPrGiJFSnKv8lR0g+uCdWlfRpitgovASR7YY+Bz
	TxfW3PzWoGDabqdbT3lAcwlKepp3whbLAee8Dx6RDW9mqe3As+78IQxe4ZKlzaMP4w7oLY
	9jB1oVpOkNlQ7rHQzHRQejpNoM4fyhyw8wm46o3frhlWnl7oZot/QI4RMC/gGXgWryvqBT
	LcaDGcvgc0Rk4K2/lDK9sUs+QiJ8z0ICZrzGFvIvehv1EoDc9p+SWPQ5Y9wEHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895137;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ZhqgVAvfXLHLSEkEfrTI0qZRIoHimYFXims/Q/O+uaE=;
	b=bJ53DX+wWaV2td7ECsbK3QbOyubmIta4BWM5ALhKvZtDp7n4gDhbJlkMaQFiY9WXpLufRQ
	jYb9Dt+Dn73hWh94r4cr/Spqhp/XfhtEZQvBn88tM52FAhkkkCV6tbWvQ+eR5zbkoS25fb
	t/dIrCrt0ZFKNW8kOGEDZaPrKVUaolmJYNCkWA7vzbGLLSKb+GfTLiGGzI4reArsj68yS2
	2HFUYnAw8Ap+ACUYfpjbSiVU8RgsJHUAsZD/w9K6b3raJJzJfBKbFXCFGr22OYo2o94MR1
	UPuWA18DDwS9/uvZTVjtzovj23GgfVLDMGFxULmuzbLxJznoQ/0LHNOKX3fU6g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796895137; a=rsa-sha256;
	cv=none;
	b=JWvtZLpK+rxTjBeCExMsD98Hp1H52cFd9bVHhQXmGEHL0TpL+DpYeOVEGXeCiRdLcvjy7W
	cAM2JzKogTeWxpuQY8QVRPwXQqa3KTgA+gmCIWu681ePzNRUQBHhjSMSthHT9i+JVLBL0t
	1hWCJ2IIcw/iCkn7kk0NhRMN/lFbh1RnkNt8Vjt0s1lP4Y630k2ZcVO3PvyZ1V8mwWe2J1
	eGXs/IeHIZhGi92cAuvyTPDWVOc/6+DCxMHS6qUCxea5oz8RCDilhGAzO6Qz7IdAPsvlCL
	5Q/v14xHfOXJ2cBqJPJJoGnGMRn8lGPiGvWaV9ldPn7zsknZVCh2nz31jUNWuQ==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Wentian Ye <yewentian395@gmail.com>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 17/33] can: isotp: add N_As timeout monitoring for SF/FF/CF
Date: Thu, 10 Dec 2026 10:27:49 +0100
Message-ID: <20261210093211.3771009-18-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210093211.3771009-1-mkl@pengutronix.de>
References: <20261210093211.3771009-1-mkl@pengutronix.de>
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Oliver Hartkopp <socketcan@hartkopp.net>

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

This adds missing functionality and is no bug fix.

Reported-by: Wentian Ye <yewentian395@gmail.com>
Closes: https://lore.kernel.org/linux-can/eb5e9618-3dbf-42cb-a635-752ff9fbcb99@hartkopp.net/
Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
Link: https://patch.msgid.link/20261208-getsockopt-memcg-isotp-v8-8-9048c0f3919d@hartkopp.net
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 Documentation/networking/iso15765-2.rst |  2 +-
 net/can/isotp.c                         | 94 ++++++++++++-------------
 2 files changed, 47 insertions(+), 49 deletions(-)

diff --git a/Documentation/networking/iso15765-2.rst b/Documentation/networking/iso15765-2.rst
index 32d324543d65..3f768ae1cde5 100644
--- a/Documentation/networking/iso15765-2.rst
+++ b/Documentation/networking/iso15765-2.rst
@@ -348,7 +348,7 @@ TX path errors
 ~~~~~~~~~~~~~~
 
 ========== =================================================================
--ECOMM     flow control reception timeout
+-ECOMM     flow control or local echo reception timeout
 -EMSGSIZE  flow control reception overflow
 -EBADMSG   flow control reception with wrong layout/padding
 ========== =================================================================
diff --git a/net/can/isotp.c b/net/can/isotp.c
index d327b56333a0..86be58a1a11c 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -7,7 +7,7 @@
  * - RX path timeout of data reception leads to -ETIMEDOUT
  * - RX path SN mismatch leads to -EILSEQ
  * - RX path data reception with wrong padding leads to -EBADMSG
- * - TX path flowcontrol reception timeout leads to -ECOMM
+ * - TX path flowcontrol or local echo reception timeout leads to -ECOMM
  * - TX path flowcontrol reception overflow leads to -EMSGSIZE
  * - TX path flowcontrol reception with wrong layout/padding leads to -EBADMSG
  * - when a transfer (tx) is on the run the next write() blocks until it's done
@@ -125,8 +125,7 @@ MODULE_PARM_DESC(max_pdu_size, "maximum isotp pdu size (default "
 #define ISOTP_FC_WT 1		/* wait */
 #define ISOTP_FC_OVFLW 2	/* overflow */
 
-#define ISOTP_FC_TIMEOUT 1	/* 1 sec */
-#define ISOTP_ECHO_TIMEOUT 2	/* 2 secs */
+#define ISOTP_TIMEOUT 1		/* 1 sec (N_As, N_Bs, N_Cr) */
 #define ISOTP_MAX_FRAME_TXTIME_NS NSEC_PER_SEC /* N_As/N_Ar timeout */
 
 /* so->tx_result[so->tx_gen % ISOTP_TX_RESULT_SLOTS] holds the packed value
@@ -176,7 +175,7 @@ struct isotp_sock {
 	u32 frame_txtime;
 	u32 force_tx_stmin;
 	u32 force_rx_stmin;
-	u32 cfecho; /* consecutive frame echo tag */
+	u32 cfecho; /* SF/FF/CF echo tag */
 	u32 tx_gen; /* transfer generation, increased per new tx transfer */
 	u32 tx_result[ISOTP_TX_RESULT_SLOTS]; /* per-generation result slots */
 	struct tpcon rx, tx;
@@ -354,7 +353,7 @@ static int isotp_send_fc(struct sock *sk, int ae, u8 flowstatus)
 	so->lastrxcf_tstamp = ktime_set(0, 0);
 
 	/* start rx timeout watchdog */
-	hrtimer_start(&so->rxtimer, ktime_set(ISOTP_FC_TIMEOUT, 0),
+	hrtimer_start(&so->rxtimer, ktime_set(ISOTP_TIMEOUT, 0),
 		      HRTIMER_MODE_REL_SOFT);
 	return 0;
 }
@@ -454,7 +453,17 @@ static int isotp_rcv_fc(struct isotp_sock *so, struct canfd_frame *cf, int ae)
 	    READ_ONCE(so->tx.state) != ISOTP_WAIT_FIRST_FC)
 		return 0;
 
+	/* stop the FC timeout (N_Bs). A FC that is received before the
+	 * local echo of the FF confirms the transmission of the FF, so
+	 * stop its echo timeout (N_As) as well. The echo timeout is only
+	 * active in ISOTP_WAIT_FIRST_FC. The timers are stopped before
+	 * the state is checked again.
+	 */
 	hrtimer_cancel(&so->txtimer);
+	if (READ_ONCE(so->tx.state) == ISOTP_WAIT_FIRST_FC) {
+		hrtimer_cancel(&so->echotimer);
+		WRITE_ONCE(so->cfecho, 0);
+	}
 
 	/* isotp_tx_timeout() may have given up on this job while
 	 * hrtimer_cancel() above waited for it to finish => recheck
@@ -511,14 +520,14 @@ static int isotp_rcv_fc(struct isotp_sock *so, struct canfd_frame *cf, int ae)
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
 
@@ -645,7 +654,7 @@ static int isotp_rcv_ff(struct sock *sk, struct canfd_frame *cf, int ae)
 	WRITE_ONCE(so->rx.state, ISOTP_WAIT_DATA);
 
 	/* start rx timeout, isotp_send_fc() restarts it */
-	hrtimer_start(&so->rxtimer, ktime_set(ISOTP_FC_TIMEOUT, 0),
+	hrtimer_start(&so->rxtimer, ktime_set(ISOTP_TIMEOUT, 0),
 		      HRTIMER_MODE_REL_SOFT);
 
 	/* send our first FC frame */
@@ -738,7 +747,7 @@ static int isotp_rcv_cf(struct sock *sk, struct canfd_frame *cf, int ae,
 	}
 
 	/* start rx timeout, isotp_send_fc() restarts it */
-	hrtimer_start(&so->rxtimer, ktime_set(ISOTP_FC_TIMEOUT, 0),
+	hrtimer_start(&so->rxtimer, ktime_set(ISOTP_TIMEOUT, 0),
 		      HRTIMER_MODE_REL_SOFT);
 
 	/* perform blocksize handling, if enabled */
@@ -926,8 +935,9 @@ static void isotp_send_cframe(struct isotp_sock *so)
 	skb->dev = dev;
 	can_skb_set_owner(skb, sk);
 
-	/* zero'ed by init/isotp_rcv_echo(); reached lock-free via
-	 * isotp_txfr_timer_handler() too, so use READ_ONCE()/WRITE_ONCE()
+	/* zero'ed by init/isotp_rcv_echo()/isotp_rcv_fc(); reached
+	 * lock-free via isotp_txfr_timer_handler() too, so use
+	 * READ_ONCE()/WRITE_ONCE()
 	 */
 	old_cfecho = READ_ONCE(so->cfecho);
 	if (old_cfecho)
@@ -988,7 +998,7 @@ static void isotp_rcv_echo(struct sk_buff *skb, void *data)
 	struct isotp_sock *so = isotp_sk(sk);
 	struct can_skb_ext *csx = can_skb_ext_find(skb);
 
-	/* only handle my own local echo CF/SF skb's (no FF!) */
+	/* only handle my own local echo skb's */
 	if (skb->sk != sk)
 		return;
 
@@ -1007,9 +1017,16 @@ static void isotp_rcv_echo(struct sk_buff *skb, void *data)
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
@@ -1030,7 +1047,7 @@ static void isotp_rcv_echo(struct sk_buff *skb, void *data)
 	if (so->txfc.bs && so->tx.bs >= so->txfc.bs) {
 		/* stop and wait for FC with timeout */
 		WRITE_ONCE(so->tx.state, ISOTP_WAIT_FC);
-		hrtimer_start(&so->txtimer, ktime_set(ISOTP_FC_TIMEOUT, 0),
+		hrtimer_start(&so->txtimer, ktime_set(ISOTP_TIMEOUT, 0),
 			      HRTIMER_MODE_REL_SOFT);
 		goto out_unlock;
 	}
@@ -1038,7 +1055,7 @@ static void isotp_rcv_echo(struct sk_buff *skb, void *data)
 	/* no gap between data frames needed => use burst mode */
 	if (!so->tx_gap) {
 		/* enable echo timeout handling */
-		hrtimer_start(&so->echotimer, ktime_set(ISOTP_ECHO_TIMEOUT, 0),
+		hrtimer_start(&so->echotimer, ktime_set(ISOTP_TIMEOUT, 0),
 			      HRTIMER_MODE_REL_SOFT);
 		isotp_send_cframe(so);
 		goto out_unlock;
@@ -1097,7 +1114,7 @@ static enum hrtimer_restart isotp_tx_timer_handler(struct hrtimer *hrtimer)
 	return isotp_tx_timeout(so);
 }
 
-/* so->echotimer: fires when a sent CF/SF's local echo does not arrive */
+/* so->echotimer: fires when a sent SF/FF/CF's local echo does not arrive */
 static enum hrtimer_restart isotp_echo_timer_handler(struct hrtimer *hrtimer)
 {
 	struct isotp_sock *so = container_of(hrtimer, struct isotp_sock,
@@ -1112,7 +1129,7 @@ static enum hrtimer_restart isotp_txfr_timer_handler(struct hrtimer *hrtimer)
 					     txfrtimer);
 
 	/* start echo timeout handling and cover below protocol error */
-	hrtimer_start(&so->echotimer, ktime_set(ISOTP_ECHO_TIMEOUT, 0),
+	hrtimer_start(&so->echotimer, ktime_set(ISOTP_TIMEOUT, 0),
 		      HRTIMER_MODE_REL_SOFT);
 
 	/* cfecho should be consumed by isotp_rcv_echo() here */
@@ -1132,8 +1149,6 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 	struct canfd_frame *cf;
 	int ae;
 	int wait_tx_done;
-	s64 hrtimer_sec = ISOTP_ECHO_TIMEOUT;
-	struct hrtimer *tx_hrt = &so->echotimer;
 	u32 new_state = ISOTP_SENDING;
 	u32 my_gen;
 	u32 old_cfecho;
@@ -1246,7 +1261,7 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 
 	csx->can_iif = dev->ifindex;
 
-	/* set uid in tx skb to identify CF echo frames */
+	/* set uid in tx skb to identify the local echo frame */
 	can_set_skb_uid(csx);
 
 	so->tx.len = size;
@@ -1284,9 +1299,6 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 			cf->data[SF_PCI_SZ4 + ae] = size;
 		else
 			cf->data[ae] |= size;
-
-		/* set CF echo tag for isotp_rcv_echo() (SF-mode) */
-		WRITE_ONCE(so->cfecho, csx->can_skb_uid);
 	} else {
 		/* send first frame */
 
@@ -1301,22 +1313,15 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 
 			/* disable wait for FCs due to activated block size */
 			so->txfc.bs = 0;
-
-			/* set CF echo tag for isotp_rcv_echo() (CF-mode) */
-			WRITE_ONCE(so->cfecho, csx->can_skb_uid);
 		} else {
 			/* standard flow control check */
 			new_state = ISOTP_WAIT_FIRST_FC;
-
-			/* start timeout for FC */
-			hrtimer_sec = ISOTP_FC_TIMEOUT;
-			tx_hrt = &so->txtimer;
-
-			/* no CF echo tag for isotp_rcv_echo() (FF-mode) */
-			WRITE_ONCE(so->cfecho, 0);
 		}
 	}
 
+	/* set SF/FF/CF echo tag for isotp_rcv_echo() */
+	WRITE_ONCE(so->cfecho, csx->can_skb_uid);
+
 	spin_lock_bh(&so->rx_lock);
 	if (READ_ONCE(so->tx.state) == ISOTP_SHUTDOWN) {
 		/* isotp_release() has since taken over and already drained
@@ -1330,7 +1335,7 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 	}
 	/* WAIT_FIRST_FC for standard FF, else stays ISOTP_SENDING */
 	WRITE_ONCE(so->tx.state, new_state);
-	hrtimer_start(tx_hrt, ktime_set(hrtimer_sec, 0),
+	hrtimer_start(&so->echotimer, ktime_set(ISOTP_TIMEOUT, 0),
 		      HRTIMER_MODE_REL_SOFT);
 	spin_unlock_bh(&so->rx_lock);
 
@@ -1345,20 +1350,11 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 		pr_notice_once("can-isotp: %s: can_send_ret %pe\n",
 			       __func__, ERR_PTR(err));
 
-		spin_lock_bh(&so->rx_lock);
-
-		/* new transfer already claimed by a concurrent completion,
-		 * timeout or sendmsg() while we were stuck in can_send()?
+		/* no transmission -> no timeout monitoring. A FC that has
+		 * been received in the meantime may have armed the other
+		 * tx timers as well.
 		 */
-		if (READ_ONCE(so->tx_gen) != my_gen) {
-			/* don't touch timers and state of the new transfer */
-			spin_unlock_bh(&so->rx_lock);
-			return err;
-		}
-
-		/* no transmission -> no timeout monitoring */
-		hrtimer_cancel(tx_hrt);
-		goto err_out_drop_locked;
+		goto err_event_drop;
 	}
 
 	if (wait_tx_done) {
@@ -1398,7 +1394,9 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 	spin_lock_bh(&so->rx_lock);
 	goto err_out_drop_locked;
 err_event_drop:
-	/* interrupted or shut down while waiting on our own transfer */
+	/* can_send() failed, or interrupted or shut down while waiting on
+	 * our own transfer
+	 */
 	spin_lock_bh(&so->rx_lock);
 
 	/* new transfer already started by concurrent sendmsg()? */
-- 
2.53.0


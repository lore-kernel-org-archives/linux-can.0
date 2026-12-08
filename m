Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796762108;
	b=VNWMKQ+B+V5U6EDNkXghqagf1LvPkJILW3YVX93XGEVF+CENyc4a1NAFi6ayQJVrYy8P
	 auFYVPlhJTkfOpvsbOSM9YoLydduIp0TeBtUBPb2EvJv30ROuXo31XKAsjUCdGH/nDTDp
	 7+RsCvEqsDlC1MMAid1DQG0zP50v860zOVKALRnX2JXWgaBDXnAOaXnS1JBN2JE7Q0L/l
	 jaQ3bXgR1m6he9XgMkw5rBwlRxOUELE1EQy8jJqsClptXWI8HwuMq//sAr0N9LVlSTemv
	 NIuVa87OxU8bKpTwE2HFy+uAvGnagi60VqlzwhfNvi1ImIv+85hiWRLoBZAllxCRmqw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762108;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gf5BXoqiwP3wwROPpNLIeAQJct7mEBzws1/A7FYgm7M=;
	b=3ghMSpNR6ojMSLNY8wy74P0HcFPmpu/ukfMKW6U8hOSmLGsJcUVeCTzXI3HbXjKTKkJF
	 8j4FsiJEEaZvuTbCLmh5pE8n/QJ7NWsFvblgEphrOvRVaJu6IdGJX+tYR92486Z4/3sMt
	 FTiHb5sRL5QTdMXNUfSOIITwxHZ3gE4x+DBkXe7gkzQuB9RfRE2g1X6wE4gZcHHBQSAsh
	 UuGcldm9LQKsSNuOIp0HgYjyStuV41siA3/XjyBIeLGZ/BhznBhDvw9Lf653RH/70EqxM
	 j7ykTDIF3P66MNcP4cGIKwRGtiS4R3EE7GPlINhspf3NjGYDddjdoVFadW9p91DSV1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=L8PCGk+R;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 581A1606A33B;
	Tue,  8 Dec 2026 20:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 581A1606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=L8PCGk+R
Received: from pengutronix.de (p20030102af17cb00a0c5f6d9cd7f933d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:a0c5:f6d9:cd7f:933d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 9699C201923;
	Tue, 08 Dec 2026 21:35:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762102;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gf5BXoqiwP3wwROPpNLIeAQJct7mEBzws1/A7FYgm7M=;
	b=L8PCGk+Rjte1i15PM+Uq7NspFAGIuDyYOBeFuj415SJTSZqGaBw/8qcaGruw/nL2Q5QzcX
	l39hmExSD+iQblISzKf8gqJSfQ8GQIjGex62/lNhNXu0W3nlUFY1vJdmmVp8L5stnW/Mbg
	p0rqHAQTGDEtS8czb4psHWtALYLudIx0F7AKONmZbWP0gnHqH8RfnVg5b3gCWYJnC3+6EI
	IMzPjS+Cdl8aEZroSIp6vmTtvBM46Dq207AjsuqvucFy5oA0TVtozpwNYTFyYEkUu+mhfu
	4iSF25kKctfL5mPMIhry7IbdW1jxU/IqmdHFySGbhGaM6PxScnmOJRMWeyuZsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762102;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=gf5BXoqiwP3wwROPpNLIeAQJct7mEBzws1/A7FYgm7M=;
	b=d69A9yD5CLCrijms77iK9KexAXDBzxYmqbwynNlifx33pe82U3YwblvmbxIYFDNazcKn6X
	BqzdFKRvlL3OdQ9vCya3ypZaU5FVsCz9SUubqzzwvv2sVjP5ZceG3w4/d9v2Zs2FRWmJF1
	ajYiS4AR0J54y382y5KVhAK5qcGZkswdF33AAfJVVRhLK8hBXWkoWzCAdPhhEsY9rWWMJ+
	uyXwT1zX8SZ7WAE9esLxgOVpY7jKJe5MZvf03fSCNyhPf8n2QNg6O4xtRPzTWQFZevqfUu
	79Rne2Hw+ZcbnRUPhHr3mD7ws3mrYnQfdmwO2eGQBGj52oe+HFgw5zK7XAl2Fg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796762102; a=rsa-sha256;
	cv=none;
	b=CzPDw+/N8B+27+eth5ti6SIEO63W+lbDxGcKzcDs6tZi9hAMKv4zU3APqPfcs/aiptEyeL
	cRRAJWJcFC9lY+6HvDjM9WHXcR9fANC2y1V1JTjJfancjp//um3/JIjyT4Qip8CEcQsvem
	P4DojdlVq7935x9OEGeuLMAQZntqwfFuQFu4p9hbWsJ5bJDF2JnVxX5nWmx7Pc0/Eyrey4
	199eosP+YdDhB0OnumT9S5VVpvgTYbmSCdDoiwWu8TgQi3/rTKjC3SUkFa/AMAU4hVVjt1
	wgLjn40Xq/BF59H0YQ8j5bmTYBSrObqmyr50tGad9ppIaPUK14JGmnCFKw1GaA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 27/33] can: isotp: rename rx_lock as it has become state machine lock
Date: Tue,  8 Dec 2026 21:30:34 +0100
Message-ID: <20261208203310.3507667-28-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208203310.3507667-1-mkl@pengutronix.de>
References: <20261208203310.3507667-1-mkl@pengutronix.de>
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

rx_lock has been used to lock some receive path functionalities.
Meanwhile it serializes the rx path with the claim of a transfer in
isotp_sendmsg(), the local echo handling in isotp_rcv_echo() and the tx
shutdown in isotp_release(). So give it a proper name sm_lock.

The timer callbacks run without sm_lock. The timeout handlers report
the error and set the state to ISOTP_IDLE. The txfrtimer handler
restarts the echo timeout and sends the next CF only in ISOTP_SENDING.
Therefore the txfrtimer is cancelled under sm_lock before the other tx
timers when a new transfer is claimed.

Update the comment in isotp_rcv() which still describes the locking
as not needed in real world use cases.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
Link: https://patch.msgid.link/20261208-getsockopt-memcg-isotp-v8-18-9048c0f3919d@hartkopp.net
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 net/can/isotp.c | 53 +++++++++++++++++++++++++------------------------
 1 file changed, 27 insertions(+), 26 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index e39793a7b853..d625172612ff 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -182,7 +182,7 @@ struct isotp_sock {
 	struct tpcon rx, tx;
 	struct list_head notifier;
 	wait_queue_head_t wait;
-	spinlock_t rx_lock; /* protect single thread state machine */
+	spinlock_t sm_lock; /* protect single thread state machine */
 	struct mutex conf_lock; /* protects bind and sockopts */
 };
 
@@ -817,10 +817,11 @@ static void isotp_rcv(struct sk_buff *skb, void *data)
 	n_pci_type = cf->data[ae] & 0xF0;
 
 	/* Make sure the state changes and data structures stay consistent at
-	 * CAN frame reception time. This locking is not needed in real world
-	 * use cases but the inconsistency can be triggered with syzkaller.
+	 * CAN frame reception time: so->sm_lock serializes the rx path with
+	 * the claim of a transfer in isotp_sendmsg(), with isotp_rcv_echo()
+	 * and with the tx shutdown in isotp_release().
 	 */
-	spin_lock(&so->rx_lock);
+	spin_lock(&so->sm_lock);
 
 	if (so->opt.flags & CAN_ISOTP_HALF_DUPLEX) {
 		/* check rx/tx path half duplex expectations */
@@ -879,7 +880,7 @@ static void isotp_rcv(struct sk_buff *skb, void *data)
 	}
 
 out_unlock:
-	spin_unlock(&so->rx_lock);
+	spin_unlock(&so->sm_lock);
 }
 
 static void isotp_fill_dataframe(struct canfd_frame *cf, struct isotp_sock *so,
@@ -1032,10 +1033,10 @@ static void isotp_rcv_echo(struct sk_buff *skb, void *data)
 	if (WARN_ON_ONCE(!csx))
 		return;
 
-	/* unlike isotp_rcv_fc()/isotp_rcv_cf(), not already under so->rx_lock
+	/* unlike isotp_rcv_fc()/isotp_rcv_cf(), not already under so->sm_lock
 	 * (no isotp_rcv() caller here), so take it ourselves
 	 */
-	spin_lock(&so->rx_lock);
+	spin_lock(&so->sm_lock);
 
 	/* the FC has been sent => start the CF timeout (N_Cr) */
 	if (READ_ONCE(so->fcecho) == csx->can_skb_uid) {
@@ -1066,7 +1067,7 @@ static void isotp_rcv_echo(struct sk_buff *skb, void *data)
 		goto out_unlock;
 	}
 
-	/* claiming a transfer also takes so->rx_lock, so a plain recheck
+	/* claiming a transfer also takes so->sm_lock, so a plain recheck
 	 * is enough: so->tx.state can't have flipped to ISOTP_SENDING for
 	 * a new claim while we're still in here
 	 */
@@ -1104,13 +1105,13 @@ static void isotp_rcv_echo(struct sk_buff *skb, void *data)
 	hrtimer_start(&so->txfrtimer, so->tx_gap, HRTIMER_MODE_REL_SOFT);
 
 out_unlock:
-	spin_unlock(&so->rx_lock);
+	spin_unlock(&so->sm_lock);
 }
 
 /* isotp_tx_timeout: we did not get any flow control or echo frame in time
  *
  * Shared by so->txtimer's and so->echotimer's callbacks. Both timers get
- * cancelled under so->rx_lock elsewhere, so this must stay lock-free.
+ * cancelled under so->sm_lock elsewhere, so this must stay lock-free.
  *
  * tx.state is acquired before tx_gen. Common sequence in isotp_tx_gen_done().
  * cmpxchg() only orders itself, not the two preceding loads.
@@ -1197,15 +1198,15 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 	if (!READ_ONCE(so->bound) || READ_ONCE(so->tx.state) == ISOTP_SHUTDOWN)
 		return -EADDRNOTAVAIL;
 
-	/* claim the socket under so->rx_lock: this serializes the claim
+	/* claim the socket under so->sm_lock: this serializes the claim
 	 * with the RX path and with sendmsg()'s own error paths below, so
 	 * none of them can ever see a transfer mid-claim
 	 */
 	for (;;) {
-		spin_lock_bh(&so->rx_lock);
+		spin_lock_bh(&so->sm_lock);
 		if (READ_ONCE(so->tx.state) == ISOTP_IDLE)
 			break;
-		spin_unlock_bh(&so->rx_lock);
+		spin_unlock_bh(&so->sm_lock);
 
 		/* we do not support multiple buffers - for now */
 		if (msg->msg_flags & MSG_DONTWAIT)
@@ -1234,7 +1235,7 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 	smp_wmb(); /* see smp_load_acquire() in isotp_tx_[timeout|gen_done] */
 	WRITE_ONCE(so->tx.state, ISOTP_SENDING);
 	WRITE_ONCE(so->cfecho, 0);
-	spin_unlock_bh(&so->rx_lock);
+	spin_unlock_bh(&so->sm_lock);
 
 	/* so->bound is only checked once above - a wakeup may have
 	 * unbound/rebound the socket meanwhile => recheck
@@ -1361,12 +1362,12 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 	/* set SF/FF/CF echo tag for isotp_rcv_echo() */
 	WRITE_ONCE(so->cfecho, csx->can_skb_uid);
 
-	spin_lock_bh(&so->rx_lock);
+	spin_lock_bh(&so->sm_lock);
 	if (READ_ONCE(so->tx.state) == ISOTP_SHUTDOWN) {
 		/* isotp_release() has since taken over and already drained
 		 * our timers - don't send into a socket that's going away
 		 */
-		spin_unlock_bh(&so->rx_lock);
+		spin_unlock_bh(&so->sm_lock);
 		kfree_skb(skb);
 		dev_put(dev);
 		wake_up_interruptible(&so->wait);
@@ -1376,7 +1377,7 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 	WRITE_ONCE(so->tx.state, new_state);
 	hrtimer_start(&so->echotimer, ktime_set(ISOTP_TIMEOUT, 0),
 		      HRTIMER_MODE_REL_SOFT);
-	spin_unlock_bh(&so->rx_lock);
+	spin_unlock_bh(&so->sm_lock);
 
 	/* send the first or only CAN frame */
 	cf->flags = so->ll.tx_flags;
@@ -1430,18 +1431,18 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 
 err_out_drop:
 	/* claimed but nothing sent yet - no timer to cancel */
-	spin_lock_bh(&so->rx_lock);
+	spin_lock_bh(&so->sm_lock);
 	goto err_out_drop_locked;
 err_event_drop:
 	/* can_send() failed, or interrupted or shut down while waiting on
 	 * our own transfer
 	 */
-	spin_lock_bh(&so->rx_lock);
+	spin_lock_bh(&so->sm_lock);
 
 	/* new transfer already started by concurrent sendmsg()? */
 	if (READ_ONCE(so->tx_gen) != my_gen) {
 		/* don't touch timers and states of the new transfer */
-		spin_unlock_bh(&so->rx_lock);
+		spin_unlock_bh(&so->sm_lock);
 		return err;
 	}
 
@@ -1449,13 +1450,13 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 	hrtimer_cancel(&so->txtimer);
 	hrtimer_cancel(&so->echotimer);
 err_out_drop_locked:
-	/* release the claim; so->rx_lock still held from above */
+	/* release the claim; so->sm_lock still held from above */
 	WRITE_ONCE(so->cfecho, 0);
 
 	/* only claim to IDLE if isotp_release() has not taken over */
 	if (READ_ONCE(so->tx.state) != ISOTP_SHUTDOWN)
 		WRITE_ONCE(so->tx.state, ISOTP_IDLE);
-	spin_unlock_bh(&so->rx_lock);
+	spin_unlock_bh(&so->sm_lock);
 	wake_up_interruptible(&so->wait);
 
 	return err;
@@ -1525,13 +1526,13 @@ static int isotp_release(struct socket *sock)
 					READ_ONCE(so->tx.state) == ISOTP_IDLE) == 0)
 		;
 
-	/* claim the socket under so->rx_lock like sendmsg() does, so its
+	/* claim the socket under so->sm_lock like sendmsg() does, so its
 	 * claim can't race the forced ISOTP_SHUTDOWN below; force it
 	 * unconditionally, even when a signal cut the wait above short
 	 */
-	spin_lock_bh(&so->rx_lock);
+	spin_lock_bh(&so->sm_lock);
 	WRITE_ONCE(so->tx.state, ISOTP_SHUTDOWN);
-	spin_unlock_bh(&so->rx_lock);
+	spin_unlock_bh(&so->sm_lock);
 	WRITE_ONCE(so->rx.state, ISOTP_IDLE);
 
 	/* forced SHUTDOWN may have skipped IDLE (gave up on a signal) */
@@ -2127,7 +2128,7 @@ static int isotp_init(struct sock *sk)
 		      CLOCK_MONOTONIC, HRTIMER_MODE_REL_SOFT);
 
 	init_waitqueue_head(&so->wait);
-	spin_lock_init(&so->rx_lock);
+	spin_lock_init(&so->sm_lock);
 
 	spin_lock(&isotp_notifier_lock);
 	list_add_tail(&so->notifier, &isotp_notifier_list);
-- 
2.53.0


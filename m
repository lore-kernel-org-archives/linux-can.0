Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.80
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796143892;
	b=ESB3MtSqmj+SwNNGEhRDyoNEUb0Ldw9wjbkWxMKJLmMGSk1Ru9LP3pXPxc8Ge+WiE9tc
	 /IMu43/czP65tViAJx7KZ31A0xE9Zpo9COco6NGi3wPBUa6xfM4FiNfTM8uvcW4Q3qud7
	 I0ytA0GlRE3++kgHk3p09c5RzxYlQJnKVYiTzMpXxChioGRof2lmJvIKCF8zQz/SMgiZo
	 S+TVhy7/ra8L0kMti+pWTsJsNpxnZCzvqlEtrwnqFmpbeCX6yRqxn1+v8u3LJsS3GDif4
	 FewOmpuyyFoN0r6qXdVsgRvUtQbSbvg/qfPFCXr8FstRbkUWbb/yshKMGJni1m46PWA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143892;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=FR73pCrf64uYd88dsvKENmGxV6PvH0hZIkgGHpHjy4o=;
	b=CsL8qcR94g/UCXh/qfac/+be6gbEboqi2RjQbFa4GQsdGTEnQmxOiutYNPvgnmvhJfDY
	 pJuW5tSH82TivR7MEFeLXZDjLIoO85PHde/41S39BOyP7vz9LjtsJJhZQn82U0Fd3Rh8v
	 q/cWVri1WVKNVcuYhE+Y+6dRtxU6s6fmHYCz4zLpsNl7oyEspwHeHZL/ZNkwI2Z5d1dWg
	 z2umKVzcRtqk4O3wNf68fMpydDVnMjPd+CFcGtBlLkV2YWtioCDHjZnhC69AvLrFwFnDY
	 /KgqMZzwoiQQ+VfjFQfplkbzX7ktHPvTjDq2SbCxBrMyE0afGfgOMFdZQs7nW98mvog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=VN1DlP1v;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=LIyZ1ZML;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.80
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [85.215.255.80])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CA3C606A68C
	for <linux-can@vger.kernel.org>; Tue,  1 Dec 2026 16:51:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CA3C606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=VN1DlP1v;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=LIyZ1ZML
ARC-Seal: i=1; a=rsa-sha256; t=1796143879; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=mJSJU8zIg7NVOz/ouWYESmfaN8z8Wl1rwj4QfoDyRyoJz6V3bJ98wNdFRTKRtPSPt1
    QolNwrlPZiEHYwZj2mv4IFIiqTr/yOGouPHZmmhGbl94evVJpp+kd1BuJOCuqVThX+E2
    rTLnDjSDLuvPHDRpcz97fT0NPIj9Jya9RkbWOFYNMX6pfx5Lvdny6vIq8Zl37Fie1ze2
    8yAr3Owd0oS8+7CIGeR0KNPkUBnKiuvqags4bE8NDyc7N8fO7TWbQj3rIJd3i1j3Y744
    bJRN16ywazghVu0GyMQOpneXoYN6cqEnLb75n1Kw7zvYi6EwyZuqai3/w3k+Pw0ZIhsb
    bJMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143879;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=FR73pCrf64uYd88dsvKENmGxV6PvH0hZIkgGHpHjy4o=;
    b=cl46sI8nTxoZHjKU9wh4gpuH8I+hmon7gxxen9I+5Y98lZ8C9mz2fiL+pcDuoASdei
    M/uxnHqhaqty8jjh6CQkXx8YiiQj4S0H4bdkgXxsGrB5Ui5Tfs9B/MHSDRSIZ7EYlVQ6
    e+Rcwbq55oTt8BrfiTWXqnqASYVyyXQguEZeenflAg6aovRCpyiT/ULMlxiXoNlVGQyj
    p4Sc9Eq0VPdqgBDzbszj23/FDFjqgBbC6B46dIHGVZVCQsqDFsx+HMah5WY0qIH1VEZm
    e3VlnKr3EiJynDB4IWVNj3GwRsX43EQ8+tsRzd1AhONGfFsNb9F0THHtgHl1jOPlsbSZ
    hcSg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796143879;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=FR73pCrf64uYd88dsvKENmGxV6PvH0hZIkgGHpHjy4o=;
    b=VN1DlP1v9826OhLX4L6NEoUfbkJdasynlDmxizpvqRFGqvkEibwBIrwkd1YvqgnN3J
    7DBmXSDBSKNBoDG55IZEQhQ6LNsbaEup0UhArvj7L/l55SVXGm4bZTgKTKKj5j389Qqz
    YF5bqyO+fZ9TSxujs0FdlZ9bd7i71KnblqbM+0oglhtB+XnL90Ju735U5qCbBqQzhRzH
    c61ZjjZUcwrwA22czaPd2CFjT0IX5xtpzj1MKkf/IIM+EAoAWrpThoVj2kA49oLra9gD
    zFzgVdp5tPTXI9TBqnLfI8sQI1wUqrkW3ruFQVX+aDcCP6l3H9kNy7qwrnofPibeHLpm
    +lJg==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796143879;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=FR73pCrf64uYd88dsvKENmGxV6PvH0hZIkgGHpHjy4o=;
    b=LIyZ1ZMLEEH/RT2BLStvCsb42yLP/lzzNpax4I+WRiiOkRzS3WTiwG9QxCI2QCb7Ax
    LL/wt4Yx+Z2mN8MLGFDg==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B1GpJGgy
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Tue, 1 Dec 2026 17:51:19 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Tue, 01 Dec 2026 17:51:26 +0100
Subject: [PATCH can-next v4 17/23] can: isotp: rename rx_lock as it has
 become state machine lock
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
Message-Id: <20261201-getsockopt-memcg-isotp-v4-17-97261be8e38e@hartkopp.net>
References: <20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net>
In-Reply-To: <20261201-getsockopt-memcg-isotp-v4-0-97261be8e38e@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796143876; l=9975;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=sMgn02XSXmxmg2Ey/yRMERrDCjb6chqG739E67VHO7s=;
 b=LcmVirRH2lDGYxcNbLx03jDuGWU1OgcutKP8wh/M8xif2o+oWZnr9X5oifXTIZI15gr2jecbS
 v/Ng6m2Any5BhvcJ0mqikWkqBM3H9vm53J8xsOlEnry9Ny+8zMmiQTQ
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

rx_lock has been used to lock some receive path functionalities.
With the latest changes the semantic has been extended as a full
state machine locking primitive so give it a proper name sm_lock.

Update the comment in isotp_rcv() which still describes the locking
as not needed in real world use cases.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 57 +++++++++++++++++++++++++++++----------------------------
 1 file changed, 29 insertions(+), 28 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index d556f4152f07..1d89dc7f6404 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -179,11 +179,11 @@ struct isotp_sock {
 	u32 tx_gen; /* transfer generation, increased per new tx transfer */
 	u32 tx_result[ISOTP_TX_RESULT_SLOTS]; /* per-generation result slots */
 	struct tpcon rx, tx;
 	struct list_head notifier;
 	wait_queue_head_t wait;
-	spinlock_t rx_lock; /* protect single thread state machine */
+	spinlock_t sm_lock; /* protect single thread state machine */
 	struct mutex conf_lock; /* protects bind and sockopts */
 };
 
 static LIST_HEAD(isotp_notifier_list);
 static DEFINE_SPINLOCK(isotp_notifier_lock);
@@ -793,14 +793,15 @@ static void isotp_rcv(struct sk_buff *skb, void *data)
 		return;
 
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
 		if ((READ_ONCE(so->tx.state) != ISOTP_IDLE &&
 		     n_pci_type != N_PCI_FC) ||
@@ -855,11 +856,11 @@ static void isotp_rcv(struct sk_buff *skb, void *data)
 		isotp_rcv_cf(sk, cf, ae, skb);
 		break;
 	}
 
 out_unlock:
-	spin_unlock(&so->rx_lock);
+	spin_unlock(&so->sm_lock);
 }
 
 static void isotp_fill_dataframe(struct canfd_frame *cf, struct isotp_sock *so,
 				 int ae, int off)
 {
@@ -1007,14 +1008,14 @@ static void isotp_rcv_echo(struct sk_buff *skb, void *data)
 		return;
 
 	if (WARN_ON_ONCE(!csx))
 		return;
 
-	/* unlike isotp_rcv_fc()/isotp_rcv_cf(), not already under so->rx_lock
+	/* unlike isotp_rcv_fc()/isotp_rcv_cf(), not already under so->sm_lock
 	 * (no isotp_rcv() caller here), so take it ourselves
 	 */
-	spin_lock(&so->rx_lock);
+	spin_lock(&so->sm_lock);
 
 	/* so->cfecho may since belong to a new transfer; recheck under lock */
 	if (READ_ONCE(so->cfecho) != csx->can_skb_uid)
 		goto out_unlock;
 
@@ -1022,11 +1023,11 @@ static void isotp_rcv_echo(struct sk_buff *skb, void *data)
 	hrtimer_cancel(&so->echotimer);
 
 	/* local echo skb with consecutive frame has been consumed */
 	WRITE_ONCE(so->cfecho, 0);
 
-	/* claiming a transfer also takes so->rx_lock, so a plain recheck
+	/* claiming a transfer also takes so->sm_lock, so a plain recheck
 	 * is enough: so->tx.state can't have flipped to ISOTP_SENDING for
 	 * a new claim while we're still in here
 	 */
 	if (READ_ONCE(so->tx.state) != ISOTP_SENDING)
 		goto out_unlock;
@@ -1061,17 +1062,17 @@ static void isotp_rcv_echo(struct sk_buff *skb, void *data)
 
 	/* start timer to send next consecutive frame with correct delay */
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
  */
 static enum hrtimer_restart isotp_tx_timeout(struct isotp_sock *so)
@@ -1156,19 +1157,19 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 	int err;
 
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
 			return -EAGAIN;
 
@@ -1193,11 +1194,11 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 	isotp_set_tx_result(so, my_gen, ECOMM); /* prevent stale slot matching */
 	WRITE_ONCE(so->tx_gen, my_gen);
 	smp_wmb(); /* see smp_load_acquire() in isotp_tx_[timeout|gen_done] */
 	WRITE_ONCE(so->tx.state, ISOTP_SENDING);
 	WRITE_ONCE(so->cfecho, 0);
-	spin_unlock_bh(&so->rx_lock);
+	spin_unlock_bh(&so->sm_lock);
 
 	/* so->bound is only checked once above - a wakeup may have
 	 * unbound/rebound the socket meanwhile => recheck
 	 */
 	if (!READ_ONCE(so->bound)) {
@@ -1329,26 +1330,26 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 			/* no CF echo tag for isotp_rcv_echo() (FF-mode) */
 			WRITE_ONCE(so->cfecho, 0);
 		}
 	}
 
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
 		return -EADDRNOTAVAIL;
 	}
 	/* WAIT_FIRST_FC for standard FF, else stays ISOTP_SENDING */
 	WRITE_ONCE(so->tx.state, new_state);
 	hrtimer_start(tx_hrt, ktime_set(ISOTP_TIMEOUT, so->frame_txtime),
 		      HRTIMER_MODE_REL_SOFT);
-	spin_unlock_bh(&so->rx_lock);
+	spin_unlock_bh(&so->sm_lock);
 
 	/* send the first or only CAN frame */
 	cf->flags = so->ll.tx_flags;
 
 	skb->dev = dev;
@@ -1357,18 +1358,18 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 	dev_put(dev);
 	if (err) {
 		pr_notice_once("can-isotp: %s: can_send_ret %pe\n",
 			       __func__, ERR_PTR(err));
 
-		spin_lock_bh(&so->rx_lock);
+		spin_lock_bh(&so->sm_lock);
 
 		/* new transfer already claimed by a concurrent completion,
 		 * timeout or sendmsg() while we were stuck in can_send()?
 		 */
 		if (READ_ONCE(so->tx_gen) != my_gen) {
 			/* don't touch timers and state of the new transfer */
-			spin_unlock_bh(&so->rx_lock);
+			spin_unlock_bh(&so->sm_lock);
 			return err;
 		}
 
 		/* no transmission -> no timeout monitoring */
 		hrtimer_cancel(tx_hrt);
@@ -1407,34 +1408,34 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
 
 	return size;
 
 err_out_drop:
 	/* claimed but nothing sent yet - no timer to cancel */
-	spin_lock_bh(&so->rx_lock);
+	spin_lock_bh(&so->sm_lock);
 	goto err_out_drop_locked;
 err_event_drop:
 	/* interrupted or shut down while waiting on our own transfer */
-	spin_lock_bh(&so->rx_lock);
+	spin_lock_bh(&so->sm_lock);
 
 	/* new transfer already started by concurrent sendmsg()? */
 	if (READ_ONCE(so->tx_gen) != my_gen) {
 		/* don't touch timers and states of the new transfer */
-		spin_unlock_bh(&so->rx_lock);
+		spin_unlock_bh(&so->sm_lock);
 		return err;
 	}
 
 	hrtimer_cancel(&so->txfrtimer);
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
 }
 
@@ -1500,17 +1501,17 @@ static int isotp_release(struct socket *sock)
 	while (READ_ONCE(so->tx.state) != ISOTP_IDLE &&
 	       wait_event_interruptible(so->wait,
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
 	wake_up_interruptible(&so->wait);
 
@@ -2098,11 +2099,11 @@ static int isotp_init(struct sock *sk)
 		      CLOCK_MONOTONIC, HRTIMER_MODE_REL_SOFT);
 	hrtimer_setup(&so->txfrtimer, isotp_txfr_timer_handler,
 		      CLOCK_MONOTONIC, HRTIMER_MODE_REL_SOFT);
 
 	init_waitqueue_head(&so->wait);
-	spin_lock_init(&so->rx_lock);
+	spin_lock_init(&so->sm_lock);
 
 	spin_lock(&isotp_notifier_lock);
 	list_add_tail(&so->notifier, &isotp_notifier_list);
 	spin_unlock(&isotp_notifier_lock);
 

-- 
2.53.0


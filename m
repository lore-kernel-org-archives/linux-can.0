Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109838;
	b=swlMdP9AaPmb0HsABcemAVO7i2z8R4eaSe+xKln2JhzN34dE6krmyC38IkO8h1jpL3ZX
	 WPhpRIZ8xQgvbRA0T//nGLWJmJW5XXHzIQ+Eh9yMtqsdXKfUI41eSy5McwPL9ZkuMJ0kP
	 1IWDCS+qKStCZwbOf7qgWlKM9pXP+2GLrjpClMkE9TMoKsTBYEksKVwOY2YIjWN66ll4n
	 4qLgixRVAAGA8SFOXUiqypylGaZDOrg4yG5LRVwGzDZebM8BUeaR+Iw/DvyCbjtQGZ+QR
	 sPeAS8Db9aOXrbha77b5hRKi9MsGdjHjaQuamu2Ste35SjlJ1nccnED2jaSQf5YvMVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109838;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=p7bKDKbAIX/OOo2dub4KQ7ZgLzARPQYrndq8bmxThU4=;
	b=DTiEQ7J1wINfNQSD554W7IXa4+JeDbfqR0ZWTRU7hIdMJjAGXYOu1FoagddXTmMzqnuQ
	 YnnBdu5dc9z6DhM676sDtiZJfdhaMy5lfause4KT1Lt9b0ohOiJ2BZU2t1ilN3NttdSek
	 9osmtsTE41uxpaMNDOTHFnYVsIKnDs5NU1lZ4DEXS/fWBIKBVp8nyjjoqc4iNphE0Xxra
	 k30V3RxYtS3nY3ob/logdNhE0/u2t6OV35kAud6fQBgbEyFpLCuj3sC6/CI2D8jJmnyGD
	 kAx3wGCnPFDvhft+FT1WpyvRoIvlktjqnK7O8GRzw77w8dWKMm+mEZ08Mr9rl4DafXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g4qRPcVL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28508606A31A;
	Thu, 24 Dec 2026 10:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=g4qRPcVL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32C051F000D9;
	Thu, 24 Dec 2026 10:57:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798109837;
	bh=p7bKDKbAIX/OOo2dub4KQ7ZgLzARPQYrndq8bmxThU4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=g4qRPcVLD6bWHCamrmA4t9O2RznZV4MbzUhGNFtczine8JWFnhfQv+RPuK+huzacH
	 tsVOLhKYew1mshrlWPRF1S8P3jcg/WVFDYlmiZF0v1QP6n7pQVgNRw76fmxnqkhAe3
	 sKpRoHZJiwC8K38P9n758dTAqBsa37m30HHfzUK3UN4ZHBCKVXRqKSWR8IOTlbK4fj
	 AoL58w+vSMUjx2qL9ynSflKa8PRCSrRdXpLQ+1l4PUJZ3Wqb9guIDGZQaOdUQKZEL7
	 bIUgYU5JMMPAF1dIJ/6Jqb2vqI7WcyITRS+w4mV7ycoWDAVgLoc9zfrEkubXBAj+22
	 3HsUvnejFlSgw==
Subject: Re: [PATCH can-next v2 01/14] can: j1939: transport: serialize a
 session's state with a lock
From: netdev-bot+sashiko@kernel.org
To: o.rempel@pengutronix.de
Cc: mkl@pengutronix.de, socketcan@hartkopp.net, robin@protonic.nl,
 shuah@kernel.org, penguin-kernel@I-love.SAKURA.ne.jp,
 linux-can@vger.kernel.org, linux-kselftest@vger.kernel.org,
 kernel@pengutronix.de, kuba@kernel.org
Date: Thu, 24 Dec 2026 10:57:16 +0000
Message-ID: <179810983672.3130.8086991291199585173@kernel.org>
In-Reply-To: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-1-e3a5f622780f@pengutronix.de>
References: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-1-e3a5f622780f@pengutronix.de>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 1 (1) · Medium: 2 (6) · Low: 1 (3)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The commit message says it fixes "data frames sent after socket
  close", but that is still reachable.
- [Medium] In this commit, j1939_sk_queue_drop_all() overwrites
  session->err without checking the session state.
- [Medium] j1939_xtp_rx_rts() checks whether the session has already
  ended only when it has just created the session.
- [Low] The commit message says all four symptoms came from missing
  serialization and describes the fix as adding a spinlock.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but a message sent
  while the interface is down leaves its session stuck and blocks the…
- [Medium] This problem wasn't introduced by this patch, but
  j1939_session_cancel() queues J1939_EE_INFO_RX_ABORT for every receive…
- [Medium] This problem wasn't introduced by this patch, but session->err
  is stored with mixed signs and copied unchanged into the __u32 field…
- [Medium] This problem wasn't introduced by this patch, but
  j1939_xtp_rx_cts_one() updates pkt.tx_acked, pkt.last and pkt.tx…
- [Medium] This problem wasn't introduced by this patch, but a transmit
  session cannot resume after CTS(0).
- [Medium] This problem wasn't introduced by this patch, but a BAM
  transmission stalls if the echo of the BAM frame takes longer than 50…
- [Medium] This problem wasn't introduced by this patch, but
  j1939_xtp_rx_rts_session_new() increments the per-device counter…
- [Low] This problem wasn't introduced by this patch, but
  j1939_xtp_rx_rts_session_active() writes session->skcb.addr.sa and da…
- [Low] This problem wasn't introduced by this patch, but
  Documentation/networking/j1939.rst says the abort error is stored in…
- [Low] This problem wasn't introduced by this patch, but both socket
  callers of j1939_session_activate() turn every failure into EBUSY.

--

can: j1939: transport: serialize a session's state with a lock

This commit adds a spinlock to struct j1939_session and takes it in the
receive handlers, both timer callbacks and the socket paths. It also reworks
how the session timers are started, stopped and reference counted, so that
code holding the lock does not wait for a running callback.

> These all change the state, packet counters, error and timers of a
> session. They run on different CPUs, and nothing serialized them. This
> led to a deadlock with the receive timer, a leaked session reference,
> data frames sent after socket close, and lost session results.

[Severity: Low]
This isn't a bug, but could the commit message describe the timer rework too?
Missing serialization doesn't seem to explain two of these symptoms.

The receive timer deadlock came from calling hrtimer_cancel() while holding a
lock that the callback needs:

j1939_session_cancel()
  j1939_session_list_lock()
  j1939_tp_set_rxtimeout()
    j1939_session_rxtimer_cancel()
      hrtimer_cancel()

What fixes it is the non-waiting hrtimer_try_to_cancel() in
j1939_session_timer_stop(). Adding the lock but keeping hrtimer_cancel() would
recreate the deadlock on session->lock.

The leaked reference came from j1939_tp_schedule_txtimer() calling
j1939_session_get() even when the timer was already queued, which doesn't need
a second CPU.

These behaviour changes in net/can/j1939/transport.c are not mentioned either:

- the abort hold timer is no longer cancelled on a repeated error, for
  example in j1939_xtp_rx_cts_one() and j1939_xtp_rx_dat_one()
- j1939_session_deactivate() now stops both timers
- last_cmd is set before the session is activated

Could the message describe the timer ownership scheme, and the rule that
holders of session->lock must not wait for a callback?

> diff --git a/net/can/j1939/socket.c b/net/can/j1939/socket.c
> index 17e3d512b8b74..53f09bcc8e124 100644
> --- a/net/can/j1939/socket.c
> +++ b/net/can/j1939/socket.c
> @@ -142,7 +142,9 @@ static void j1939_sk_queue_drop_all(struct j1939_priv *priv,
>  	list_for_each_entry_safe(session, tmp, &jsk->sk_session_queue,
>  				 sk_session_queue_entry) {
>  		list_del_init(&session->sk_session_queue_entry);
> +		spin_lock_bh(&session->lock);
>  		session->err = err;
> +		spin_unlock_bh(&session->lock);

[Severity: Medium]
Can this overwrite the result of a session that completed successfully?

j1939_xtp_rx_eoma_one() marks a transmit session J1939_SESSION_DONE and drops
session->lock before the session is removed from the socket queue. If
NETDEV_DOWN runs j1939_sk_queue_drop_all() in that gap, session->err becomes
ENETDOWN.

j1939_session_destroy() looks only at session->err, so it then reports an
abort for a message that was delivered:

	if (session->err)
		j1939_sk_errqueue(session, J1939_ERRQUEUE_TX_ABORT);
	else
		j1939_sk_errqueue(session, J1939_ERRQUEUE_TX_ACK);

This is fixed later in the series by "can: j1939: socket: keep the result of a
completed session".

After that commit, a session that had already aborted still gets the newer
teardown error in place of its original abort reason. The later commit message
describes this as intended. j1939_cancel_active_session() likewise replaces
the error of a session in J1939_SESSION_WAITING_ABORT with ESHUTDOWN.

>  		j1939_session_put(session);
>  	}
>  	spin_unlock_bh(&jsk->sk_session_queue_lock);

[ ... ]

> @@ -184,7 +188,9 @@ static void j1939_sk_queue_activate_next_locked(struct j1939_session *session)
>  		netdev_warn_once(first->priv->ndev,
>  				 "%s: 0x%p: Identical session is already activated.\n",
>  				 __func__, first);
> +		spin_lock_bh(&first->lock);
>  		first->err = -EBUSY;
> +		spin_unlock_bh(&first->lock);

[Severity: Medium]
This is a pre-existing issue, but should this be a positive EBUSY?

session->err is stored with mixed signs. This site stores -EBUSY,
j1939_tp_rxtimer() stores -ETIME, and j1939_tp_txtimer() stores -ENETUNREACH
or the negative ret. The other sites store positive values.

__j1939_sk_errqueue() in net/can/j1939/socket.c then copies the value
unchanged into a __u32 field:

	serr->ee.ee_errno = session->err;

When a single-frame message times out waiting for its echo, doesn't user space
read 4294967234 here instead of ETIME?

[Severity: Low]
This is also a pre-existing issue and not caused by this patch, but
Documentation/networking/j1939.rst names the wrong field for this error. It
says:

	kernel sets ``serr->ee_data`` to the error stored in ``session->err``.

__j1939_sk_errqueue() stores the error in ee_errno and uses ee_data for the
session identifier:

	serr->ee.ee_data = session->tskey;

The descriptions of J1939_EE_INFO_TX_ABORT and J1939_EE_INFO_RX_ABORT in the
same document have the same mistake. Could they be changed to ee_errno?

>  		goto activate_next;
>  	} else {
>  		/* Give receiver some time (arbitrary chosen) to recover */
> @@ -1193,7 +1199,9 @@ static int j1939_sk_send_loop(struct j1939_priv *priv,  struct sock *sk,
>  					j1939_tp_schedule_txtimer(session, 0);
>  				} else {
>  					ret = -EBUSY;
> +					spin_lock_bh(&session->lock);
>  					session->err = ret;
> +					spin_unlock_bh(&session->lock);

[Severity: Low]
This isn't a bug introduced by this patch, but should the return value of
j1939_session_activate() be kept here?

Besides -EAGAIN for a duplicate session, j1939_session_activate() returns
-ENODEV when the device is being unregistered:

	} else if (priv->ndev->reg_state != NETREG_REGISTERED) {
		ret = -ENODEV;

Both socket callers turn every failure into EBUSY. In the -ENODEV case,
j1939_sk_queue_activate_next_locked() also logs "Identical session is already
activated", which isn't what happened.

>  					j1939_sk_queue_drop_all(priv, jsk,
>  								EBUSY);
>  					break;
> diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
> index fa30273df3263..777823bcc43c3 100644
> --- a/net/can/j1939/transport.c
> +++ b/net/can/j1939/transport.c

[ ... ]

> @@ -766,7 +844,7 @@ static int j1939_session_tx_rts(struct j1939_session *session)
>  
>  	session->last_txcmd = dat[0];
>  	if (dat[0] == J1939_TP_CMD_BAM) {
> -		j1939_tp_schedule_txtimer(session, 50);
> +		j1939_session_txtimer_start(session, 50);
>  		j1939_tp_set_rxtimeout(session, 250);

[Severity: Medium]
This is a pre-existing issue, but what happens if the echo of the BAM frame
takes longer than these 50 ms, for example on a busy bus?

txtimer then fires while session->last_cmd is still 0, so
j1939_xtp_txnext_transmiter() calls j1939_session_tx_rts() again. That call
returns without arming txtimer:

	if (dat[0] == session->last_txcmd)
		/* done already */
		return 0;

When the echo does arrive, j1939_xtp_rx_rts() sets last_cmd but starts no
timer for a transmit session:

	if (cmd == J1939_TP_CMD_BAM) {
		if (!session->transmission)
			j1939_tp_set_rxtimeout(session, 750);

Doesn't that leave nothing to send the data, so that rxtimer aborts the
session?

>  	} else {
>  		j1939_tp_set_rxtimeout(session, 1250);

[ ... ]

> @@ -1161,16 +1233,14 @@ static void __j1939_session_cancel(struct j1939_session *session,
>  static void j1939_session_cancel(struct j1939_session *session,
>  				 enum j1939_xtp_abort err)
>  {
> -	j1939_session_list_lock(session->priv);
> +	lockdep_assert_held(&session->lock);
>  
> -	if (session->state >= J1939_SESSION_ACTIVE &&
> -	    session->state < J1939_SESSION_WAITING_ABORT) {
> +	if (session->state == J1939_SESSION_ACTIVE) {
> +		j1939_session_txtimer_cancel(session);
>  		j1939_tp_set_rxtimeout(session, J1939_XTP_ABORT_TIMEOUT_MS);
>  		__j1939_session_cancel(session, err);
>  	}
>  
> -	j1939_session_list_unlock(session->priv);
> -
>  	if (!session->sk)
>  		j1939_sk_errqueue(session, J1939_ERRQUEUE_RX_ABORT);

[Severity: Medium]
This isn't a bug introduced by this patch, but should this notification be
queued only when the session was actually cancelled? It sits outside the
J1939_SESSION_ACTIVE check, so it runs for every receive session.

If a peer sends a second RTS with the same PGN on an active receive session,
user space seems to get three J1939_EE_INFO_RX_ABORT events for one aborted
transfer:

j1939_xtp_rx_rts_session_active()
  j1939_session_cancel()      moves to WAITING_ABORT, queues the first
  j1939_session_cancel()      cancels nothing, queues the second
j1939_session_put()
  j1939_session_destroy()     session->err is set, queues the third

An RTS that races with completion of the session can also produce this event
with an errno of 0.

>  }
> @@ -1180,10 +1250,19 @@ static enum hrtimer_restart j1939_tp_txtimer(struct hrtimer *hrtimer)

[ ... ]

> @@ -1196,14 +1275,14 @@ static enum hrtimer_restart j1939_tp_txtimer(struct hrtimer *hrtimer)

[ ... ]

>  			session->err = -ENETUNREACH;
>  			j1939_session_rxtimer_cancel(session);
> -			j1939_session_deactivate_activate_next(session);
> +			next = j1939_session_deactivate(session);
>  		}
>  		break;
>  	case -ENETDOWN:

[Severity: High]
This is a pre-existing issue, but can a send while the interface is down leave
the session stuck and block the socket?

This case does nothing and relies on a netdev event to clean up. However,
j1939_session_activate() checks only reg_state, so a session can become active
after NETDEV_DOWN has already been handled:

1. A socket is bound while the interface is up, then the interface goes down.
2. The first send returns the pending ENETDOWN from sk_err and clears it.
3. The next send is accepted, and its session is queued and activated.
4. txtimer fires, can_send() returns -ENETDOWN, and this case ignores it.

For a TP/ETP session no timer is left at that point, because
j1939_session_tx_rts() returns before it arms rxtimer:

	ret = j1939_tp_tx_ctl(session, false, dat);
	if (ret < 0)
		return ret;

A single-frame session is deactivated by rxtimer, but j1939_tp_rxtimer()
discards the return value of j1939_session_deactivate(), so the session is
never removed from the socket queue.

In both cases later sends are only queued, even after the interface is up
again. Doesn't close() then block in j1939_sk_release(), waiting without a
timeout for skb_pending to reach zero?

	if (wait_event_interruptible(jsk->waitq,
				     !j1939_sock_pending_get(&jsk->sk))) {

If the process exits without closing the socket, this wait happens in the exit
path, where a later SIGKILL does not wake it. Only another NETDEV_DOWN or an
unregister event clears the session.

[ ... ]

> @@ -1457,8 +1556,9 @@ j1939_xtp_rx_cts_one(struct j1939_session *session, struct sk_buff *skb)
>  
>  	dat = skb->data;
>  
> +	spin_lock_bh(&session->lock);
>  	if (j1939_xtp_rx_cmd_bad_pgn(session, skb))
> -		return;
> +		goto out_unlock;
>  
>  	netdev_dbg(session->priv->ndev, "%s: 0x%p\n", __func__, session);
>  

[Severity: Medium]
This isn't a bug introduced by this patch, but are the packet counters updated
too early in j1939_xtp_rx_cts_one()? The code just below this hunk is:

	/* set packet counters only when not CTS(0) */
	session->pkt.tx_acked = pkt - 1;
	j1939_session_skb_drop_old(session);
	session->pkt.last = session->pkt.tx_acked + dat[1];

This runs before the if (dat[1]) test, so it also runs for CTS(0), which is
what the comment says should not happen.

If a peer sends CTS(0) with the next-packet field set to all ones, tx_acked
becomes far too high. Can j1939_session_skb_drop_old() then drop queued data
that was never acknowledged?

> @@ -1495,17 +1595,18 @@ j1939_xtp_rx_cts_one(struct j1939_session *session, struct sk_buff *skb)
>  				j1939_sk_errqueue(session,
>  						  J1939_ERRQUEUE_TX_SCHED);
>  			j1939_session_txtimer_cancel(session);
> -			j1939_tp_schedule_txtimer(session, 0);
> +			j1939_session_txtimer_start(session, 0);
>  		}
>  	} else {
>  		/* CTS(0) */
>  		j1939_tp_set_rxtimeout(session, 550);

[Severity: Medium]
This is a pre-existing issue, but can a transmit session resume after CTS(0)?

j1939_xtp_rx_cts_one() stores the CTS command in session->last_cmd before it
reaches this branch. No data is sent after CTS(0), so no data echo sets
last_cmd back to 0xff.

When the receiver later sends the CTS that should continue the transfer, the
duplicate check matches and the session is aborted:

	if (session->last_cmd == dat[0]) {
		err = J1939_XTP_ABORT_DUP_SEQ;
		goto out_session_cancel;
	}

>  	}
> -	return;
> +	goto out_unlock;

[ ... ]

> @@ -1690,6 +1794,8 @@ j1939_session *j1939_xtp_rx_rts_session_new(struct j1939_priv *priv,
>  
>  	session->pkt.rx = 0;
>  	session->pkt.tx = 0;
> +	/* frames of the session can come as soon as it is active */
> +	session->last_cmd = dat[0];
>  
>  	session->tskey = priv->rx_tskey++;

[Severity: Medium]
This isn't a bug introduced by this patch, but can two receive sessions end up
with the same tskey here?

priv->rx_tskey is a plain u32 shared by all receive sessions on the device,
and j1939_xtp_rx_rts_session_new() increments it with no lock held. If RTS or
BAM frames from two peers are handled on two CPUs, both can read the same
value.

User space would then see the same identifier in ee_data for both sessions.
The new session->lock can't cover this, as the counter is per device.

>  	j1939_sk_errqueue(session, J1939_ERRQUEUE_RX_RTS);
> @@ -1715,17 +1821,18 @@ j1939_session *j1939_xtp_rx_rts_session_new(struct j1939_priv *priv,
>  }
>  
>  static int j1939_xtp_rx_rts_session_active(struct j1939_session *session,
> -					   struct sk_buff *skb)
> +					   struct sk_buff *skb, bool *next)
>  {
>  	struct j1939_sk_buff_cb *skcb = j1939_skb_to_cb(skb);
>  	struct j1939_priv *priv = session->priv;
>  
> +	lockdep_assert_held(&session->lock);
> +

[Severity: Low]
This is a pre-existing issue, but is session->lock enough for the address
update at the end of j1939_xtp_rx_rts_session_active()?

	session->skcb.addr.sa = skcb->addr.sa;
	session->skcb.addr.da = skcb->addr.da;

The session is already on active_session_list, and j1939_session_match() reads
these fields under active_session_list_lock only.

No wrong lookup result was found from this. The match reads the address byte
only for endpoints without a NAME, and for those the write stores the value
that is already there.

The comment in struct j1939_session in net/can/j1939/j1939-priv.h still says
these fields are never modified after insertion in the list. Could it be
updated?

[ ... ]

> @@ -1805,11 +1911,18 @@ static void j1939_xtp_rx_rts(struct j1939_priv *priv, struct sk_buff *skb,
>  					    __func__);
>  			return;
>  		}
> -	} else {
> -		if (j1939_xtp_rx_rts_session_active(session, skb)) {
> -			j1939_session_put(session);
> -			return;
> -		}
> +		created = true;
> +	}
> +
> +	spin_lock_bh(&session->lock);
> +	/* netdev down or another frame can end a new session once it is active */
> +	if ((created && j1939_session_aborted(session)) ||
> +	    (!created && j1939_xtp_rx_rts_session_active(session, skb, &next))) {

[Severity: Medium]
Should a session found by lookup also be checked for having already ended?

j1939_session_get_by_addr() drops the list lock before session->lock is taken
here, so another CPU can move the session to J1939_SESSION_DONE in between.
The j1939_session_aborted() check covers only sessions created by this call.

For a receive session that has just completed:

CPU0 (new RTS from the same peer)
  j1939_session_get_by_addr() returns the active session

CPU1 (loopback EOMA)
  j1939_xtp_rx_eoma_one()
    j1939_session_completed(), state is now J1939_SESSION_DONE

CPU0
  j1939_xtp_rx_rts_session_active()
    j1939_session_cancel(), queues RX_ABORT with errno 0
    j1939_session_cancel(), queues RX_ABORT with errno 0 again
    returns -EBUSY

User space sees two aborts for a message that was delivered, and the new RTS
is dropped without an answer.

For a transmit session with last_cmd == 0, the handler continues and arms a
1250 ms rxtimer on the finished session, which delays its destruction and
result.

In this commit the EOMA, CTS, DPO and DAT handlers lack the check as well. The
later commit "can: j1939: transport: ignore frames for an aborted session"
adds it there, but the RTS path stays open at the end of the series.

> +		spin_unlock_bh(&session->lock);
> +		if (next)
> +			j1939_sk_queue_activate_next(session);
> +		j1939_session_put(session);
> +		return;
>  	}
>  	session->last_cmd = cmd;
>  

[ ... ]

> @@ -2235,31 +2356,45 @@ void j1939_simple_recv(struct j1939_priv *priv, struct sk_buff *skb)

[ ... ]

> +int j1939_cancel_active_session(struct j1939_priv *priv, struct sock *sk)
> +{
> +	struct j1939_session *session;
> +
> +	netdev_dbg(priv->ndev, "%s, sk: %p\n", __func__, sk);
> +	/* the session lock comes before the list lock */
> +	while ((session = j1939_session_get_by_sk(priv, sk))) {
> +		spin_lock_bh(&session->lock);
> +		if (j1939_session_deactivate(session))
> +			session->err = ESHUTDOWN;
> +		spin_unlock_bh(&session->lock);
> +		j1939_session_put(session);
> +	}
> +

[Severity: High]
Can this loop miss a session that is about to be activated? The commit message
lists "data frames sent after socket close" as fixed, but it looks like that
can still happen.

j1939_sk_release() in net/can/j1939/socket.c makes these two calls with
nothing held across them:

	j1939_cancel_active_session(priv, sk);
	j1939_sk_queue_drop_all(priv, jsk, ESHUTDOWN);

The receive handlers and timer callbacks deactivate a session, drop
session->lock, and only then call j1939_sk_queue_activate_next(). With session
A active and session B queued on the same socket:

CPU0 (j1939_xtp_rx_eoma_one)
  next = j1939_session_completed(A)
  spin_unlock_bh(&A->lock)

CPU1 (j1939_sk_release, wait interrupted by a signal)
  j1939_cancel_active_session()
    finds no active session and returns

CPU0
  j1939_sk_queue_activate_next(A)
    j1939_session_activate(B)
    j1939_tp_schedule_txtimer(B, time_ms)

CPU1
  j1939_sk_queue_drop_all()
    unlinks B and sets B->err

B stays in J1939_SESSION_ACTIVE with its txtimer armed. It then passes the
j1939_session_aborted() check in j1939_tp_txtimer() and transmits after close.

j1939_netdev_notify() in net/can/j1939/main.c uses the same order for
NETDEV_DOWN and NETDEV_UNREGISTER. A TP/ETP session activated in that window
gets -ENETDOWN and stays on the active list with no timer, holding its socket,
priv and netdev references.

Would emptying the queue first and cancelling the active sessions second close
this window? j1939_sk_queue_activate_next_locked() returns early when the
session is no longer the queue head.

>  	return NOTIFY_DONE;
>  }

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f%40pengutronix.de

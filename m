Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974085;
	b=2n3EokPVrDTexAhz3mv0fFdLm5eHn+9Q4hjllvDPmoCftasDRJEftP5mPcJGduFBbogk
	 KatxmFxX1mWJ3eyrWZjqMpRCJr4PUc1mnfueaNwXU/MFGPjNzssXvqSFVa8xIEP1kzwZY
	 pa3UHaRcpGyKjpKMUxKW5l7+5RvJ9qUlmdFl/ZHxe6scbqwTiGZegMpSfLiY5X7a9Uhkh
	 lX3/qN5T8o7tfVTkesN5gjRyPbEaAlyyhBnKxbd1pUJPZforesUwlTy0R9U/cyvZtnxny
	 1pByiT/WjgQwi9z+WwJdnYiOawW2kcv7V2JLkv1y+0A+GQE0sA+7I9UZj7PGm7cNB7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974085;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=uSvJfdfqtIhISz62MZayZbJndxniguiHYIdREmv2yfE=;
	b=VY96jOPIF3TCnrTwYR1e1qgWf92Fe2gf69DgmqVwmaSCh6xBfThCwDzeWrFnNRQZgQ04
	 WotNZ7mpw/B0cwdw/xoa1vc16mDGITvoArNp/RacVe8M9uq6sMhwpV+iSmj0EX3bv9oLb
	 dnwZhzwRjSAO0I404/+Y04lQNuhI9uz96y2pbjXh57VagfiJOriv9B+/XHfvuzJAT/PpR
	 EMjz/Xr01ed4t+eWNbh0tX053v3ZRgPXSLyGv5Y2mDTHv+xgjRV4d8+zo+x+vUIxJnxLj
	 oEoQ7pD3TmaMRf19PWbYaQvAjRCZJvyhptGazl6JKB+vDJiPwVoQM7/s4xArhvQOiUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D3M0cJWR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0BA3606A31A
	for <linux-can@vger.kernel.org>; Tue, 22 Dec 2026 21:14:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D3M0cJWR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A7B41F000D9;
	Tue, 22 Dec 2026 21:14:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797974084;
	bh=uSvJfdfqtIhISz62MZayZbJndxniguiHYIdREmv2yfE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=D3M0cJWR22Xi8s1vYrXTXHYe8/liCbdeswpCh5L7uQFQns4QzhllQr5SHcOlPzViO
	 wv6wq8ojV3bMgRrmv6QUtkNNfgMDui4gQvdBJ5CnDEJv8VjlUuAAFa/GOtJw+1e2DS
	 C/3OTQYrvGwN3OCFqeQnUBFGgaEpbgki/ui5IizkYZIDxtdgb2VzuO7GvuGG2cfrUX
	 B1P9tuILC4sFP9pddc1mbFnWpCq9MKiGdLqNoEGdVImAL4XJoTXaSM8pkDPO9fEpv0
	 bK2PGeCl3MwSBpGHDx9UzP5ep8vJaNJQeA8V/8NahJ178QLCifmk96xcQfkfkEh5zB
	 6p7KX69WA4lPQ==
Message-ID: <sashiko-outbox-285022@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can-next v2 01/14] can: j1939: transport: serialize a
 session's state with a lock
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oleksij Rempel" <o.rempel@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>
In-Reply-To: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-1-e3a5f622780f@pengutronix.de>
References: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de>
 <20261222-ore-j1939-rx-fixes-2026-12-13-v2-1-e3a5f622780f@pengutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 21:14:44 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] can: j1939: lock order inversion between j1939_socks_lock and
  session->lock
- [Medium] can: j1939: quadratic list rescan in
  j1939_cancel_active_session()
- [Medium] can: j1939: session lock held across TX bursts and RX socket
  fanout
--

commit d3a344059a18b9e1fecf72bd24c6e2d7d6beb1c0
Author: Oleksij Rempel <o.rempel@pengutronix.de>

can: j1939: transport: serialize a session's state with a lock

This commit adds a per-session spinlock to serialize session state, packet
counters, errors, and timers across receive handlers, timer callbacks, and
socket paths.

> diff --git a/net/can/j1939/socket.c b/net/can/j1939/socket.c
> index 17e3d512b8b74..53f09bcc8e124 100644
> --- a/net/can/j1939/socket.c
> +++ b/net/can/j1939/socket.c
> @@ -142,7 +142,9 @@ static void j1939_sk_queue_drop_all(struct j1939_priv=
 *priv,
>  	list_for_each_entry_safe(session, tmp, &jsk->sk_session_queue,
>  				 sk_session_queue_entry) {
>  		list_del_init(&session->sk_session_queue_entry);
> +		spin_lock_bh(&session->lock);
>  		session->err =3D err;
> +		spin_unlock_bh(&session->lock);
>  		j1939_session_put(session);
>  	}
>  	spin_unlock_bh(&jsk->sk_session_queue_lock);

[Severity: Medium]
Can taking session->lock here trigger a lockdep circular locking dependency
with priv->j1939_socks_lock?

j1939_sk_netdev_event_netdown() holds read_lock_bh(&priv->j1939_socks_lock)
across j1939_sk_queue_drop_all(), while transport RX and timer paths now
hold session->lock across functions that take priv->j1939_socks_lock for
reading, and j1939_jsk_add() takes it for writing:

CPU0                              CPU1
----                              ----
read_lock(&priv->j1939_socks_lock)
                                  lock(&session->lock)
lock(&session->lock)
                                  read_lock(&priv->j1939_socks_lock)

 *** DEADLOCK ***

CPU0: j1939_sk_netdev_event_netdown() -> j1939_sk_queue_drop_all()
CPU1: j1939_xtp_rx_dat_one() -> j1939_session_completed() -> j1939_sk_recv()

Because TX sessions on jsk->sk_session_queue and RX sessions (!session->sk)
are distinct objects, this does not hang at runtime.  However, all sessions
share one lockdep class from spin_lock_init(&session->lock), so lockdep will
splat whenever NETDEV_DOWN runs with a queued TX session.

The same reverse order also occurs via j1939_session_tx_cts() ->
j1939_sk_recv_match() and j1939_session_cancel() -> j1939_sk_errqueue().

[ ... ]

> diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
> index fa30273df3263..777823bcc43c3 100644
> --- a/net/can/j1939/transport.c
> +++ b/net/can/j1939/transport.c

[ ... ]

> @@ -1180,10 +1250,19 @@ static enum hrtimer_restart j1939_tp_txtimer(stru=
ct hrtimer *hrtimer)
>  	struct j1939_session *session =3D
>  		container_of(hrtimer, struct j1939_session, txtimer);
>  	struct j1939_priv *priv =3D session->priv;
> +	bool next =3D false;
>  	int ret =3D 0;
> +	bool put;
> +
> +	spin_lock_bh(&session->lock);
> +	if (!j1939_session_timer_run(session, hrtimer,
> +				     &session->txtimer_queued,
> +				     &session->txtimer_pending, &put) ||
> +	    j1939_session_aborted(session))
> +		goto out_unlock;
> =20
>  	if (session->skcb.addr.type =3D=3D J1939_SIMPLE) {
> -		ret =3D j1939_simple_txnext(session);
> +		ret =3D j1939_simple_txnext(session, &next);
>  	} else {
>  		if (session->transmission)
>  			ret =3D j1939_xtp_txnext_transmiter(session);

[Severity: Medium]
Does holding session->lock across the entire j1939_tp_txtimer() callback
stall SMP softirq RX during multi-packet TX bursts?

With the defaults j1939_tp_block =3D 255 and j1939_tp_packet_delay =3D 0,
j1939_session_tx_dat() allocates and sends up to 255 frames via
dev_queue_xmit() in a single locked critical section.

Echoed frames arriving in NET_RX_SOFTIRQ on another CPU immediately spin on
session->lock in j1939_xtp_rx_dat_one() for the entire burst, stalling other
network RX on that CPU.

Similarly, j1939_session_completed() runs j1939_sk_recv() under
session->lock, holding the lock across skb cloning and socket wakeups even
though j1939_sk_queue_activate_next() is already deferred until after unloc=
k.

[ ... ]

> @@ -2235,31 +2356,45 @@ void j1939_simple_recv(struct j1939_priv *priv, s=
truct sk_buff *skb)
>  		return;
>  	}
> =20
> -	j1939_session_timers_cancel(session);
> +	spin_lock_bh(&session->lock);
>  	j1939_session_deactivate(session);
> +	spin_unlock_bh(&session->lock);
>  	j1939_session_put(session);
>  }
> =20
> -int j1939_cancel_active_session(struct j1939_priv *priv, struct sock *sk)
> +static struct j1939_session *
> +j1939_session_get_by_sk(struct j1939_priv *priv, struct sock *sk)
>  {
> -	struct j1939_session *session, *saved;
> +	struct j1939_session *session;
> =20
> -	netdev_dbg(priv->ndev, "%s, sk: %p\n", __func__, sk);
>  	j1939_session_list_lock(priv);
> -	list_for_each_entry_safe(session, saved,
> -				 &priv->active_session_list,
> -				 active_session_list_entry) {
> +	list_for_each_entry(session, &priv->active_session_list,
> +			    active_session_list_entry) {
>  		if (!sk || sk =3D=3D session->sk) {
> -			if (hrtimer_try_to_cancel(&session->txtimer) =3D=3D 1)
> -				j1939_session_put(session);
> -			if (hrtimer_try_to_cancel(&session->rxtimer) =3D=3D 1)
> -				j1939_session_put(session);
> -
> -			session->err =3D ESHUTDOWN;
> -			j1939_session_deactivate_locked(session);
> +			j1939_session_get(session);
> +			j1939_session_list_unlock(priv);
> +			return session;
>  		}
>  	}
>  	j1939_session_list_unlock(priv);
> +
> +	return NULL;
> +}
> +
> +int j1939_cancel_active_session(struct j1939_priv *priv, struct sock *sk)
> +{
> +	struct j1939_session *session;
> +
> +	netdev_dbg(priv->ndev, "%s, sk: %p\n", __func__, sk);
> +	/* the session lock comes before the list lock */
> +	while ((session =3D j1939_session_get_by_sk(priv, sk))) {
> +		spin_lock_bh(&session->lock);
> +		if (j1939_session_deactivate(session))
> +			session->err =3D ESHUTDOWN;
> +		spin_unlock_bh(&session->lock);
> +		j1939_session_put(session);
> +	}
> +
>  	return NOTIFY_DONE;
>  }

[Severity: Medium]
Does calling j1939_session_get_by_sk() in a loop turn
j1939_cancel_active_session() into an O(K * M) list rescan when sk is
non-NULL?

j1939_sk_release() passes a non-NULL sk when wait_event_interruptible() is
interrupted.  Because j1939_session_activate() allows unlimited concurrent
J1939_SIMPLE sessions and each stays on priv->active_session_list until echo
or its 10-second timeout, K sessions belonging to sk can sit behind M
sessions from other sockets.

Rescanning from the list head on every iteration and taking
priv->active_session_list_lock 2K + 1 times instead of once increases
softirq lock contention and stalls J1939 lookups and activations on the
interface during socket teardown.  Collecting matching sessions in a single
pass under the list lock before deactivating them would keep this O(N).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-ore-j1939-=
rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de?part=3D1

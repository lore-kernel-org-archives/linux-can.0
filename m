Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797743799;
	b=N/vZdL0JRKyiMYY5PZRgYEFkEfev6ct8JYaWUIlBnEbVRjIGgXss7AXWqiDjRlMehFCg
	 F6v16zEk+Gszq4sc26zDDJY8wSq7ORPalUftHahn+yLATSVgiEbcaEd5f6S9MOqNQ5qFO
	 0/VRWDieg9H8dtuNcqWvF5iw1mginHl7IUBi7ieoGdLuVIbW5xVnCGdlmAPxftVI202UV
	 xyRp9f8XgYAkNmclCd/O/tInJSwS/FTEw0RB/5ylgaDLrNwGZfP4SMqzOjeokiuwi8SDr
	 rzXrXMJ8W23eQWOtPt7eOK4FgNYJdjevtJ+R7P/GfPQP5wYmFqz9lI+jwscKPe0ekrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797743799;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=W4ZrnzXtZerxZHVnzyzlqlpFyuJ2zOBdi/+GO6NTwp4=;
	b=0dz7YG1UUtjWK2yey9MMpNgW6dgrF1K+hxKyS6CmmjRHW0q9v7vwPXstEFw3he/gLlpE
	 U4NCcZAjOBhmZ9JebiY2tpcJ+OlrvMQGo1SNvtmve1dZXBS1xg/nrOA4ZVX0vHNWKexCP
	 MKnGHPpUUsaB1B+GPLC9r5yl3smQpIGbxmeFZUwaGO4GWEsm/tM0ANbkMQqTxyXzZBHY6
	 uZ1MbhWXIFDMkmOeIitHwWqpKQ1TpJzWzxz6+tvX64FbGPd3wdvZSbqasKmnDJ2F3RrXC
	 HbHxhzfiszsZqeox6Qqg12yKGywcM7kD6YUERyDoaU8iUCXF+eAOp77tQ2Dqq2LWmWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BDBeO79P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89E9E606A31A
	for <linux-can@vger.kernel.org>; Sun, 20 Dec 2026 05:16:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BDBeO79P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAE671F000DA;
	Sun, 20 Dec 2026 05:16:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797743799;
	bh=W4ZrnzXtZerxZHVnzyzlqlpFyuJ2zOBdi/+GO6NTwp4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=BDBeO79PdqyiyRWg0UzaIg9XD7MYOUuR/iz4IwcLKTUai4iZsLzY7I95hRU6aE/Bj
	 5mcc/N3y1PEknKidlbWOBsq/4J9FmYiA2ldTXZZGAMQybbWm1PXf/AcxZEzzuFMTQD
	 fkaAQm0vWb/3ykdrqLwM+VIqWRqgSGVFR8LmISgKRP51MNxkP2cOrve4FJ9m9aOkeG
	 V5o22SyyX6miRKC5GZzlhSwMcBRkZaEq8gUc+2aRrLq2Wtb1Kh/IiQFAmQus9ZRJVS
	 Ts91JyshtGHVWQ0Tg1rhSe/xRYxBSPKwfupgrIZe7r07uXPSWnaHaTENNJy4JSGlGf
	 NBCmQt+mjhTng==
Message-ID: <sashiko-outbox-280113@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] can: j1939: fix "struct j1939_session" refcount leak
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tetsuo Handa" <penguin-kernel@I-love.SAKURA.ne.jp>, linux-can@vger.kernel.org
Cc: "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <6e43fb1d-8e88-4590-8c0d-8467d7cdcc80@I-love.SAKURA.ne.jp>
References: <6e43fb1d-8e88-4590-8c0d-8467d7cdcc80@I-love.SAKURA.ne.jp>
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
Date: Sun, 20 Dec 2026 05:16:38 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [Critical] can: j1939: timer callbacks steal re-armed timer refs
  causing UAF
- [Medium] can: j1939: unbounded timer refs cause O(K) atomic puts in
  softirq
- [Medium] can: j1939: global timer ref locks serialize all sessions and
  share cacheline
- [Low] can: j1939: signed int refs mismatches unsigned timer ref
  counters
--

commit b7f249ba9fcda075a7a5cdfdf9ecad46fa020a56
Author: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>

can: j1939: fix "struct j1939_session" refcount leak

This commit adds spinlocks and reference counters for txtimer and rxtimer
in struct j1939_session to accumulate j1939_session_get() calls and
release them in a batch when a timer callback finishes or the timer is
cancelled.

> diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
> index fa30273df3263..26ca413ed9a17 100644
> --- a/net/can/j1939/transport.c
> +++ b/net/can/j1939/transport.c
> @@ -301,16 +301,55 @@ void j1939_session_put(struct j1939_session *sessio=
n)
>  	kref_put(&session->kref, __j1939_session_release);
>  }
> =20
> +/* Lock for protecting session->txtimer_refs. */
> +static DEFINE_SPINLOCK(txtimer_refs_lock);
> +/* Lock for protecting session->rxtimer_refs. */
> +static DEFINE_SPINLOCK(rxtimer_refs_lock);

[Severity: Medium]
Should txtimer_refs_lock and rxtimer_refs_lock be per-session instead of
module-global?

As adjacent globals in .data, they share a cacheline and serialize every
J1939 session across all CAN interfaces and network namespaces.  Every
received TP/ETP data frame in j1939_xtp_rx_dat_one() calls
j1939_tp_set_rxtimeout(), acquiring rxtimer_refs_lock twice per frame and
holding it across hrtimer_start(), while j1939_cancel_active_session()
acquires both locks for every active session during teardown.

Moving the lock into struct j1939_session would avoid cross-session
contention and false sharing.

[ ... ]

> @@ -717,8 +756,11 @@ static int j1939_xtp_tx_abort(struct j1939_priv *pri=
v,
>  void j1939_tp_schedule_txtimer(struct j1939_session *session, int msec)
>  {
>  	j1939_session_get(session);
> +	spin_lock_bh(&txtimer_refs_lock);
>  	hrtimer_start(&session->txtimer, ms_to_ktime(msec),
>  		      HRTIMER_MODE_REL_SOFT);
> +	session->txtimer_refs++;
> +	spin_unlock_bh(&txtimer_refs_lock);
>  }

[Severity: Medium]
Can repeated reschedules accumulate an unbounded number of references in
session->txtimer_refs?

In j1939_xtp_rx_dat_one(), once a receiving session reaches
session->pkt.rx >=3D session->pkt.last, duplicate data frames repeatedly
enter the do_cts_eoma path and call j1939_tp_schedule_txtimer(session, 0).
Each call takes another atomic kref_get() even when txtimer is already
armed, forcing j1939_tp_txtimer() or j1939_cancel_active_session() (under
priv->active_session_list_lock) to run one atomic j1939_session_put() per
reschedule in softirq context.

Taking at most a single reference when transitioning the timer from
unarmed to armed would keep timer teardown constant-time.

[ ... ]

> @@ -1181,7 +1226,15 @@ static enum hrtimer_restart j1939_tp_txtimer(struc=
t hrtimer *hrtimer)
>  		container_of(hrtimer, struct j1939_session, txtimer);
>  	struct j1939_priv *priv =3D session->priv;
>  	int ret =3D 0;
> +	int refs;
> =20
> +	spin_lock_bh(&txtimer_refs_lock);
> +	refs =3D session->txtimer_refs;
> +	session->txtimer_refs =3D 0;
> +	spin_unlock_bh(&txtimer_refs_lock);
> +
> +	if (!refs)
> +		return HRTIMER_NORESTART;
>  	if (session->skcb.addr.type =3D=3D J1939_SIMPLE) {
>  		ret =3D j1939_simple_txnext(session);
>  	} else {
> @@ -1232,7 +1285,8 @@ static enum hrtimer_restart j1939_tp_txtimer(struct=
 hrtimer *hrtimer)
>  		}
>  	}
> =20
> -	j1939_session_put(session);
> +	while (refs--)
> +		j1939_session_put(session);
> =20
>  	return HRTIMER_NORESTART;
>  }

[Severity: Critical]
Does j1939_tp_txtimer() steal the reference of a concurrently re-armed
txtimer and allow a use-after-free of struct j1939_session?

In __run_hrtimer(), the hrtimer core dequeues the timer and drops
cpu_base->lock before calling the callback.  Another CPU can therefore
re-enqueue session->txtimer before j1939_tp_txtimer() acquires
txtimer_refs_lock:

CPU0                            CPU1
----                            ----
__run_hrtimer()
  /* dequeues timer, unlocks */
  j1939_tp_txtimer()
                                j1939_xtp_rx_dat_one()
                                  j1939_tp_schedule_txtimer()
                                    j1939_session_get()
                                    lock(&txtimer_refs_lock)
                                    hrtimer_start(&session->txtimer, ...)
                                    session->txtimer_refs++  /* 1 -> 2 */
                                    unlock(&txtimer_refs_lock)
    lock(&txtimer_refs_lock)
    refs =3D session->txtimer_refs  /* 2: steals CPU1's ref */
    session->txtimer_refs =3D 0
    unlock(&txtimer_refs_lock)
    ...
    /* deactivate + drop 2 refs */
    kfree(session)
                                /* txtimer still queued */
                                __run_hrtimer()  <-- use-after-free

Because j1939_tp_txtimer() clears session->txtimer_refs without checking
hrtimer_is_queued(hrtimer), its while (refs--) loop drops both its own
reference and the reference belonging to the newly queued timer.

If the session is then deactivated (for example via
j1939_cancel_active_session(), where hrtimer_try_to_cancel() returns -1
while the callback is running), j1939_session_destroy() frees session
while session->txtimer is still linked in the hrtimer tree.

Even if session survives, the re-armed callback sees refs =3D=3D 0 and
returns HRTIMER_NORESTART without sending.  j1939_tp_rxtimer() has the
same race against concurrent j1939_tp_set_rxtimeout() callers.

[ ... ]

> @@ -2250,13 +2316,25 @@ int j1939_cancel_active_session(struct j1939_priv=
 *priv, struct sock *sk)
>  				 &priv->active_session_list,
>  				 active_session_list_entry) {
>  		if (!sk || sk =3D=3D session->sk) {
> -			if (hrtimer_try_to_cancel(&session->txtimer) =3D=3D 1)
> -				j1939_session_put(session);
> -			if (hrtimer_try_to_cancel(&session->rxtimer) =3D=3D 1)
> -				j1939_session_put(session);
> +			int refs =3D 0;
> +
> +			spin_lock_bh(&txtimer_refs_lock);
> +			if (hrtimer_try_to_cancel(&session->txtimer) =3D=3D 1) {
> +				refs +=3D session->txtimer_refs;
> +				session->txtimer_refs =3D 0;
> +			}
> +			spin_unlock_bh(&txtimer_refs_lock);
> +			spin_lock_bh(&rxtimer_refs_lock);
> +			if (hrtimer_try_to_cancel(&session->rxtimer) =3D=3D 1) {
> +				refs +=3D session->rxtimer_refs;
> +				session->rxtimer_refs =3D 0;
> +			}
> +			spin_unlock_bh(&rxtimer_refs_lock);
> =20
>  			session->err =3D ESHUTDOWN;
>  			j1939_session_deactivate_locked(session);
> +			while (refs--)
> +				j1939_session_put(session);
>  		}
>  	}
>  	j1939_session_list_unlock(priv);

[Severity: Low]
Should refs be unsigned int to match session->txtimer_refs and
session->rxtimer_refs?

Here both unsigned counters are summed into signed int refs before the
while (refs--) loop, and the same signed int refs declaration is used in
j1939_session_txtimer_cancel(), j1939_session_rxtimer_cancel(),
j1939_tp_txtimer(), and j1939_tp_rxtimer().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/6e43fb1d-8e88-4590-=
8c0d-8467d7cdcc80@I-love.SAKURA.ne.jp?part=3D1

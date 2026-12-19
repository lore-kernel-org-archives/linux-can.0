Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797683263;
	b=ssr6yboBp/7yW+HEqJrCryFfy3GDyWJTYeLJwsG3eCFO+Gz244wZPSldmcJAH+2IKvfd
	 K/+7YDVuQV5sZMBdy0RrgC/fT9nDCinva/CQGfDFf3qLxYVOLPd/VliQ/bnucBQOHaBYy
	 hjCdbId1ucBXwJj2xzHD8M5YP3cyiJDp2hQdHu6R3KIyvcHY3X6ysQ9jG4PbLyTFZE/67
	 YPrQ7Uu4kYl1FhyU8QGFTODaU22/+jQfApB8Rh3WXIPOxwnYiJeUiqyvvd9aWSJehTqbB
	 ukLYi3R+c770zjenhnfbuZUQEPK0wnsV7XFeoTB7ax6IbmoM+QYWqiyBMGNyRY+2qWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797683263;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rdRXOh6/81ik4nx/jLpVuyoqglZ10tTEJyvwsFtnNtM=;
	b=lBlC22/JOP+tNqCLn5sfdEjRe/RMw0SMa5fHa+3J3Md3iIC1xPvj3Hon6EUu3ombxaPO
	 tSyezUvYrq8jPX2lt9DklzSiJCgMwflCluD7+P9a4oGR/NSfq7cu+bc9Rx0sM0lNvABqJ
	 kzZeR7Nf9Jxo5IAefut9NJpkFj3W75amwblUx/1LEPTEQVkIaLrU/TBNt+vE1Xl2C9URE
	 zkzO6ywClwpeYkY6orkCzHacpSSEY/bbLUJRYM5ehAYnAXdwpvLhhcAgPq74UeRDv8y/E
	 nEYfn7Yii6VX9hVa4EtSrYw6c/45DaOVmg/Zmk33MjA9eW7o3UrEpUNSs+jqlf0yMaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kJUXywRo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A657606A32F
	for <linux-can@vger.kernel.org>; Sat, 19 Dec 2026 12:27:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kJUXywRo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D02E51F000D9;
	Sat, 19 Dec 2026 12:27:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797683263;
	bh=rdRXOh6/81ik4nx/jLpVuyoqglZ10tTEJyvwsFtnNtM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=kJUXywRouzGf2pTytAG2/+Ioaqi523lKTNMFJm27ytf1tb5hZ5G+bwTddvHU9Yupo
	 /6uFLAdcudbjw7YgFEhvx3afHurF1wO4v/l295U0hz57+9dxld8E0AI+o2qry/svzf
	 RvgF7iTgJqv8dg+VgRD+0LDFvCbJrHMVLm6QGHuLfyS2k7uq9cbbvt9E3DpmVAOxU1
	 PruIKnRa193zDyWkLBRenAl8d9nMHaCRJwfEi2XEldCkLSphFPQ5Mt5whBawFY/ngH
	 48r9RTbbL1vZ4+o2q0KeUfEbJp0eTUP0jdVtv7Qbfc1/3GzRW+GvAE1c/75aKeoAvn
	 +2IZjdmJEbfPQ==
Message-ID: <sashiko-outbox-279451@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] can: j1939: fix "struct j1939_session" refcount leak
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tetsuo Handa" <penguin-kernel@I-love.SAKURA.ne.jp>, linux-can@vger.kernel.org
Cc: "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <27ef274e-456e-4634-ad20-20238313d831@I-love.SAKURA.ne.jp>
References: <27ef274e-456e-4634-ad20-20238313d831@I-love.SAKURA.ne.jp>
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
Date: Sat, 19 Dec 2026 12:27:42 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] can: j1939: timer refcount leak when hrtimer_try_to_cancel()
  returns -1
- [Medium] can: j1939: rxtimer state race and duplicate RX_ABORT on
  session cancel
--

commit 2d409ff7c09bed163d708637bc8e82cd64b9257f
Author: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>

can: j1939: fix "struct j1939_session" refcount leak

This commit adds a per-session timer_lock spinlock to serialize
hrtimer_try_to_cancel() and hrtimer_start() for txtimer and rxtimer, and
narrows the state check in j1939_tp_rxtimer() to prevent re-entering
__j1939_session_cancel() after j1939_session_cancel() transitions to
J1939_SESSION_WAITING_ABORT.

> diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
> index fa30273df3263..03e903966fcd0 100644
> --- a/net/can/j1939/transport.c
> +++ b/net/can/j1939/transport.c
> @@ -716,18 +716,23 @@ static int j1939_xtp_tx_abort(struct j1939_priv *pr=
iv,
> =20
>  void j1939_tp_schedule_txtimer(struct j1939_session *session, int msec)
>  {
> -	j1939_session_get(session);
> +	spin_lock_bh(&session->timer_lock);
> +	if (hrtimer_try_to_cancel(&session->txtimer) !=3D 1)
> +		j1939_session_get(session);
>  	hrtimer_start(&session->txtimer, ms_to_ktime(msec),
>  		      HRTIMER_MODE_REL_SOFT);
> +	spin_unlock_bh(&session->timer_lock);
>  }
> =20
>  static inline void j1939_tp_set_rxtimeout(struct j1939_session *session,
>  					  int msec)
>  {
> -	j1939_session_rxtimer_cancel(session);
> -	j1939_session_get(session);
> +	spin_lock_bh(&session->timer_lock);
> +	if (hrtimer_try_to_cancel(&session->rxtimer) !=3D 1)
> +		j1939_session_get(session);
>  	hrtimer_start(&session->rxtimer, ms_to_ktime(msec),
>  		      HRTIMER_MODE_REL_SOFT);
> +	spin_unlock_bh(&session->timer_lock);
>  }
> =20
>  static int j1939_session_tx_rts(struct j1939_session *session)

[Severity: High]
Can j1939_tp_schedule_txtimer() and j1939_tp_set_rxtimeout() still leak a
struct j1939_session reference when the timer callback is running?

When hrtimer_callback_running() is true, hrtimer_try_to_cancel() skips
remove_hrtimer() and returns -1 even if the timer is already enqueued.
hrtimer_start(), however, silently removes and replaces the enqueued timer.
Holding session->timer_lock serializes callers, but it does not prevent
two starts from observing -1 while the callback is still executing:

CPU0                                  CPU1
j1939_tp_rxtimer() [ref=3D1]
  j1939_tp_set_rxtimeout(...)
    hrtimer_try_to_cancel() =3D=3D -1
    j1939_session_get() [ref=3D2]
    hrtimer_start() [enqueued]
                                      j1939_xtp_rx_dat_one()
                                        j1939_tp_set_rxtimeout(...)
                                          hrtimer_try_to_cancel() =3D=3D -1
                                          j1939_session_get() [ref=3D3]
                                          hrtimer_start() <-- replaces timer
  j1939_session_put() [ref=3D2]

Only one queued timer remains to drop one reference when it later fires or
is cancelled, permanently leaking one session reference and its held
net_device reference (which hangs unregister_netdevice()).  This also
clobbers the abort timeout if CPU1 runs second, and is a regression for
rxtimer since j1939_tp_set_rxtimeout() previously waited for the callback
via hrtimer_cancel().  The same leak occurs for txtimer when
j1939_tp_txtimer() self-rearms while an RX path calls
j1939_tp_schedule_txtimer().

> @@ -1284,13 +1289,10 @@ static enum hrtimer_restart j1939_tp_rxtimer(stru=
ct hrtimer *hrtimer)
>  	} else {
>  		j1939_session_list_lock(session->priv);
>  		if (session->state >=3D J1939_SESSION_ACTIVE &&
> -		    session->state < J1939_SESSION_ACTIVE_MAX) {
> +		    session->state < J1939_SESSION_WAITING_ABORT) {
>  			netdev_alert(priv->ndev, "%s: 0x%p: rx timeout, send abort\n",
>  				     __func__, session);
> -			j1939_session_get(session);
> -			hrtimer_start(&session->rxtimer,
> -				      ms_to_ktime(J1939_XTP_ABORT_TIMEOUT_MS),
> -				      HRTIMER_MODE_REL_SOFT);
> +			j1939_tp_set_rxtimeout(session, J1939_XTP_ABORT_TIMEOUT_MS);
>  			__j1939_session_cancel(session, J1939_XTP_ABORT_TIMEOUT);
>  		}
>  		j1939_session_list_unlock(session->priv);

[Severity: Medium]
Does dropping the blocking hrtimer_cancel() in j1939_tp_set_rxtimeout()
introduce a state race in j1939_tp_rxtimer() when racing with
j1939_session_cancel()?

Because j1939_tp_set_rxtimeout() no longer waits for a running
j1939_tp_rxtimer(), a concurrent j1939_session_cancel() (such as from
j1939_tp_txtimer()) can arm the 500 ms abort timer and set
J1939_SESSION_WAITING_ABORT before j1939_tp_rxtimer() evaluates its
unlocked state check:

CPU0                                  CPU1
j1939_tp_rxtimer() [normal timeout]
                                      j1939_session_cancel()
                                        j1939_tp_set_rxtimeout(..., 500ms)
                                        session->state =3D WAITING_ABORT
  if (state =3D=3D WAITING_ABORT)
    j1939_session_deactivate_...()  <-- premature deactivation

This regression deactivates the session and activates the next queued
session before abort loopback completes, leaving the newly armed abort
rxtimer dangling on a J1939_SESSION_DONE session.

Even when CPU0 passes the unlocked check and blocks on
active_session_list_lock, skipping __j1939_session_cancel() still falls
through to j1939_sk_errqueue(session, J1939_ERRQUEUE_RX_ABORT) outside the
state guard, delivering a duplicate RX_ABORT notification (and a spurious
one when the dangling abort timer later fires).

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/27ef274e-456e-4634-=
ad20-20238313d831@I-love.SAKURA.ne.jp?part=3D1

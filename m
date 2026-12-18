Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607633;
	b=mp9rDSB4G7bGg3CLTA3uO6gonEE7Bt4w/iIoBAojM6SCgJjACiyk49zhcdoxjG8Z7aO3
	 sZTQHf5NnJt0wM65+KfPunkPjS160k3Fl4RcZrdnhRx7wMF2wPcwKNTCEwlo6UvWnH/CI
	 ICFAsSkAPab3hem1l4De1Fg+h3za4G+Te09nQ5n1dYvj3Fkj84HuIDl/hYLTt5K2F9Kcw
	 Iq0UMFaP2/Wqyjh0Xb2f8t7f/iL6Vch5nHkPqc2S+oQzKXMFR1kqdA9o86DQG5dKpvnTM
	 QpbKzNEOhBzHYw80XOgU+52A651wFfnRgergSjMuSDF2tykbqPhfFJo8E0LXDmpBmCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607633;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=PIS0Ncl14TFIZrCK8dbRyeUuTsf0mG8ePaYCI1pTh30=;
	b=pk0ofBfKbETMeB8O8YFX7PFyzg5+Duf/e9Q/BkDwjZfqaNLrkMaLmNE2oujt1WXiJZ4t
	 XNOWwhIHD1YdJKyj/q2LH8sJPZ0qUnIaVJ7iCxQXpwI/kbJY2VlEVSKkCejjsAmDy5jEL
	 GI9iRTOhqpIVW96yGKLZoMHLcL6YQv/mqJFcUTJrwIR726dcCf2ud8ch9+PyWSgOAwgBZ
	 93ww8/8ubHAKU91y0carWUp7pDYF+7vXnfF58gPWabHh8vx6W9kVXzHpDkK1VrR4CImhi
	 X3fEiC/yK/jdFr8aIxqG5nycDsKQ5v7iwyyB9ML4isxZu308xnM2WSZPrrj9UYPZbyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lOL+M0CW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BBFE606A684
	for <linux-can@vger.kernel.org>; Fri, 18 Dec 2026 15:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lOL+M0CW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC25C1F000DD;
	Fri, 18 Dec 2026 15:27:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797607633;
	bh=PIS0Ncl14TFIZrCK8dbRyeUuTsf0mG8ePaYCI1pTh30=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=lOL+M0CW4NlKmOa+M8lHEtBKzvIQvE7QAiEO50Vvuh2W80tcEcV1KfhqSDr0BGeIS
	 qzhce8PKyy8ZW8tLqyXN0nfuWe97pEf0DVK7e/YmmywpCxjevZP16csH9VbN1B/crc
	 mb69kdwrfKmzjaUuzFlYcWIwmDbJnA0FcQKrjUsnv1JvSTFG/uTQtAO19zur3bbjB3
	 CPOgzWX6fz5c+oHlh8VjoV/pHyPWsC3mOZHVHQX334Dm6Tl9y/ONP4yCHsVDbhjCsH
	 kLkzOA2lkRIyZAk85HW7QTBGbml0gpqKaP1kKqg2kti1yswPiTzHKEZ8qlthEDi8Pm
	 iJ6sszEYor6nw==
Message-ID: <sashiko-outbox-278015@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] can: j1939: fix "struct j1939_session" refcount leak
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tetsuo Handa" <penguin-kernel@I-love.SAKURA.ne.jp>, linux-can@vger.kernel.org
Cc: "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <e1aa7e61-188d-47d0-b0bc-9213130fb187@I-love.SAKURA.ne.jp>
References: <e1aa7e61-188d-47d0-b0bc-9213130fb187@I-love.SAKURA.ne.jp>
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
Date: Fri, 18 Dec 2026 15:27:12 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] can: j1939: non-atomic hrtimer cancel/start still leaks session
  refs
- [High] can: j1939: hrtimer_try_to_cancel() leaks refs when timer
  callback runs
- [High] can: j1939: j1939_tp_rxtimer() double-cancels WAITING_ABORT
  session
--

commit cf69b0268eaef6e4c5cd2379f6300a3b76554917
Author: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>

can: j1939: fix "struct j1939_session" refcount leak

This commit replaces open-coded j1939_session_txtimer_cancel() and
j1939_session_rxtimer_cancel() calls with an inline
hrtimer_try_to_cancel(), hrtimer_start(), and conditional
j1939_session_put() sequence inside j1939_tp_schedule_txtimer() and
j1939_tp_set_rxtimeout().

> diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
> index fa30273df3263..d040138fdaf3c 100644
> --- a/net/can/j1939/transport.c
> +++ b/net/can/j1939/transport.c
> @@ -716,18 +716,27 @@ static int j1939_xtp_tx_abort(struct j1939_priv *pr=
iv,
> =20
>  void j1939_tp_schedule_txtimer(struct j1939_session *session, int msec)
>  {
> +	int ret;
> +
>  	j1939_session_get(session);
> +	ret =3D hrtimer_try_to_cancel(&session->txtimer);
>  	hrtimer_start(&session->txtimer, ms_to_ktime(msec),
>  		      HRTIMER_MODE_REL_SOFT);
> +	if (ret =3D=3D 1)
> +		j1939_session_put(session);
>  }

[Severity: High]
Can concurrent callers still leak a struct j1939_session reference here
and in j1939_tp_set_rxtimeout()?

hrtimer_try_to_cancel() and hrtimer_start() acquire the hrtimer base lock
separately, and hrtimer_start() returns void while silently replacing an
already-enqueued timer in __hrtimer_start_range_ns().  When two RX
softirqs race under rcu_read_lock(), neither sees ret =3D=3D 1:

CPU0                              CPU1
j1939_tp_schedule_txtimer()       j1939_tp_schedule_txtimer()
  j1939_session_get(session)
  hrtimer_try_to_cancel() -> 0
                                    j1939_session_get(session)
                                    hrtimer_try_to_cancel() -> 0
  hrtimer_start(...)
                                    hrtimer_start(...)  <-- overwrites timer

Neither CPU calls j1939_session_put(session), while only one timer
remains enqueued.  The same leak happens when the timer starts active
(one CPU cancels and puts, the other sees ret =3D=3D 0 and overwrites the
newly armed timer).  Each leaked session keeps priv->ndev pinned via
session->priv_dev_tracker, hanging unregister_netdevice().

>  static inline void j1939_tp_set_rxtimeout(struct j1939_session *session,
>  					  int msec)
>  {
> -	j1939_session_rxtimer_cancel(session);
> +	int ret;
> +
>  	j1939_session_get(session);
> +	ret =3D hrtimer_try_to_cancel(&session->rxtimer);
>  	hrtimer_start(&session->rxtimer, ms_to_ktime(msec),
>  		      HRTIMER_MODE_REL_SOFT);
> +	if (ret =3D=3D 1)
> +		j1939_session_put(session);
>  }

[Severity: High]
Does switching from blocking hrtimer_cancel() to hrtimer_try_to_cancel()
introduce a regression when the timer callback is already running?

hrtimer_try_to_cancel() skips remove_hrtimer() and returns -1 whenever
hrtimer_callback_running(timer) is true, even if the timer has already
been re-enqueued.  j1939_tp_set_rxtimeout() can now run concurrently with
j1939_tp_rxtimer(), which still calls j1939_session_get() and a bare
hrtimer_start() for the abort timeout:

CPU0 (j1939_tp_rxtimer)           CPU1 (j1939_tp_set_rxtimeout)
  j1939_session_get(session)
  hrtimer_start(&rxtimer, ...)
                                    j1939_session_get(session)
                                    hrtimer_try_to_cancel() -> -1
                                    hrtimer_start(&rxtimer, ...)
                                      <-- overwrites abort timer, leaks ref
  j1939_sk_errqueue(...)
  j1939_session_put(session)

The reverse ordering also leaks a reference when j1939_tp_rxtimer()
overwrites a timer just armed by j1939_tp_set_rxtimeout().  Removing
j1939_session_txtimer_cancel() in j1939_xtp_rx_cts_one() and
j1939_xtp_rx_rts() causes the same leak on txtimer when
j1939_tp_txtimer() re-arms itself (for example on -ENOBUFS retry) while
an RX handler calls j1939_tp_schedule_txtimer(), leaving priv->ndev
pinned on teardown.

[Severity: High]
With j1939_tp_set_rxtimeout() no longer waiting for j1939_tp_rxtimer() to
finish, can j1939_tp_rxtimer() now double-cancel a session that
j1939_session_cancel() already moved to J1939_SESSION_WAITING_ABORT?

Previously j1939_session_cancel() blocked in
hrtimer_cancel(&session->rxtimer) while holding active_session_list_lock.
Now it can arm rxtimer, update session->state, and drop the lock while
j1939_tp_rxtimer() is waiting on active_session_list_lock:

CPU0 (j1939_tp_rxtimer)           CPU1 (j1939_session_cancel)
  state =3D=3D WAITING_ABORT -> false
                                    j1939_session_list_lock()
                                    j1939_tp_set_rxtimeout()
                                      hrtimer_start(&rxtimer, ...)
                                    __j1939_session_cancel()
                                      state =3D WAITING_ABORT
                                    j1939_session_list_unlock()
  j1939_session_list_lock()
  state < ACTIVE_MAX -> true
  j1939_session_get(session)
  hrtimer_start(&rxtimer, ...)      <-- overwrites timer, leaks ref
  __j1939_session_cancel(...)       <-- duplicate abort, clobbers err

Because J1939_SESSION_WAITING_ABORT is less than
J1939_SESSION_ACTIVE_MAX, j1939_tp_rxtimer() re-enters
__j1939_session_cancel(), leaking CPU1's session reference (pinning
priv->ndev), overwriting session->err, and sending a duplicate abort
frame.  Checking session->state < J1939_SESSION_WAITING_ABORT in
j1939_tp_rxtimer(), matching j1939_session_cancel(), would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/e1aa7e61-188d-47d0-=
b0bc-9213130fb187@I-love.SAKURA.ne.jp?part=3D1

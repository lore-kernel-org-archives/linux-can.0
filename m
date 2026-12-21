Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797865871;
	b=MPP0EV6wOY/H89kW1Os9vNYUgOEx7o0HKWiKG4QDfaHNxs4i1BnRP1xXxOdwfHyqqkBM
	 UunleRsfbsLIDY8a1RP17FBSy5M4pxsR02ZS1Qypjo0Sa9mrzM45DRk+CFepfChBg+iV3
	 YGRoayLQkqEqkpjgHrSfzSAlUtQKCVLaFr5iDlt/VwNwTfVPJdOyu1Wvt6p8mb4MUbl2F
	 wET612dRt8uLP2tlHgL/K+AhPbaLH0j7sEZjO4RBlQ/89MFRoFX6F3Ig00DJu8MxYHA6J
	 0Z3yPW5T57MqD8a0Oqv4DbZp4pXNfaFyxIN8AAfeOl0KNWYHlY+OgcdigW7rYADh/Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797865871;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=B6f5iSlcZKnKkc8EMeqRmv/kEtnT3URoIvPMu0xTnso=;
	b=bY9dY1xXsKRXfjX6ZODYKNZ1imKQVDFCNRmL+Odr9cNLzU2/nJcR1KzPtFT4K32jKJXM
	 vV7YctQfJkbhPvOpVb3H6Lj4GMelKjsM85H1aKAsIHaQQb+OHOwin3gBBqPjEjGhyJYNb
	 GxnhP8zrZJv9Tpo0J2JJnzwEDrake1O3GIDo93uDVwPq5CeaU1IegVawi3aEMVhBuA/Va
	 J6ItPNR8WBhcgVWe8j+GtSiq+ZYeWfoPWrHi8BgP4aEm0cK/zRWLdtqIabcHzlDtT8w7t
	 MyfORtu8ja+yBkGWDOrTN3+HcebOO/NXYy/eAWMsJct3QGMQ87N8piC92NwAYaFW3ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eiR0ViX5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D49B606A31A
	for <linux-can@vger.kernel.org>; Mon, 21 Dec 2026 15:11:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eiR0ViX5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 622BF1F000D9;
	Mon, 21 Dec 2026 15:11:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797865870;
	bh=B6f5iSlcZKnKkc8EMeqRmv/kEtnT3URoIvPMu0xTnso=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eiR0ViX5GI8LIjsqd0aHoKsBrs+cwDEIHfjbdz6my5kYF7Bd+O0bwBlCGHeQFm1Ne
	 yj46TGfryjs+j7Xe8XjDFadQtBZq6A/esS8EjF5USV4BRUPvXCOBFYo6clTqyWh921
	 K+K+bsfFyok4TMcjcdtGl9ottKIytMmOwk1BWAEYiK/JYxvtdB92jhYpiidKIeH++O
	 L9OHzRVarkUeGaezOFpEjORCw0AdC0sKxhMV1lfHdrgLYHVdGyC5Ia5/nJPZ49rotC
	 CMlEStbMU/wMBljLGNjBeW/GjnjA3TUKHrE3LZ1Njy6MjUGXtHYdvd0p2F8WBnQSmg
	 Q4w/SP4isRdWQ==
Message-ID: <sashiko-outbox-281869@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5] can: j1939: fix "struct j1939_session" refcount leak
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tetsuo Handa" <penguin-kernel@I-love.SAKURA.ne.jp>, linux-can@vger.kernel.org
Cc: "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <ac9afcc0-34af-42a2-9d94-5454fbb06c57@I-love.SAKURA.ne.jp>
References: <ac9afcc0-34af-42a2-9d94-5454fbb06c57@I-love.SAKURA.ne.jp>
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
Date: Mon, 21 Dec 2026 15:11:10 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] can: j1939: redundant timer_lock cancel-rearm bounce in RX
  path
- [Low] can: j1939: duplicated timer cancel and rxtimer start logic
--

commit b88c71a41ba128981848fdedd30e174e31e30828
Author: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>

can: j1939: fix "struct j1939_session" refcount leak

This commit tracks whether each session hrtimer holds a reference on
struct j1939_session using txtimer_has_ref and rxtimer_has_ref flags
protected by a new per-session timer_lock spinlock.

Link: https://lkml.kernel.org/r/e1aa7e61-188d-47d0-b0bc-9213130fb187@I-love=
.SAKURA.ne.jp

> diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
> index fa30273df3263..9167d87c8437c 100644
> --- a/net/can/j1939/transport.c
> +++ b/net/can/j1939/transport.c
> @@ -303,14 +303,47 @@ void j1939_session_put(struct j1939_session *sessio=
n)
> =20
>  static void j1939_session_txtimer_cancel(struct j1939_session *session)
>  {
[ ... ]
> +	if (hrtimer_cancel(&session->txtimer)) {
> +		bool put_ref =3D false;
> +
> +		spin_lock_bh(&session->timer_lock);
> +		if (session->txtimer_has_ref && !hrtimer_active(&session->txtimer)) {
> +			session->txtimer_has_ref =3D false;
> +			put_ref =3D true;
> +		}
> +		spin_unlock_bh(&session->timer_lock);
> +		if (put_ref)
> +			j1939_session_put(session);
> +	}
>  }
> =20
>  static void j1939_session_rxtimer_cancel(struct j1939_session *session)
>  {
> -	if (hrtimer_cancel(&session->rxtimer))
> -		j1939_session_put(session);
> +	if (hrtimer_cancel(&session->rxtimer)) {
> +		bool put_ref =3D false;
> +
> +		spin_lock_bh(&session->timer_lock);
> +		if (session->rxtimer_has_ref && !hrtimer_active(&session->rxtimer)) {
> +			session->rxtimer_has_ref =3D false;
> +			put_ref =3D true;
> +		}
> +		spin_unlock_bh(&session->timer_lock);
> +		if (put_ref)
> +			j1939_session_put(session);
> +	}
>  }

[Severity: Low]
Could j1939_session_txtimer_cancel() and j1939_session_rxtimer_cancel()
share a common helper instead of duplicating the cancel and ref-dropping
logic verbatim?

Similarly, j1939_tp_rxtimer() duplicates the rxtimer start block from
j1939_tp_set_rxtimeout() only because j1939_tp_set_rxtimeout() still
calls j1939_session_rxtimer_cancel(), which would deadlock if called from
the timer callback.  Dropping the redundant cancel in
j1939_tp_set_rxtimeout() would let j1939_tp_rxtimer() call it directly.

[ ... ]

> @@ -716,18 +749,28 @@ static int j1939_xtp_tx_abort(struct j1939_priv *pr=
iv,
[ ... ]
>  static inline void j1939_tp_set_rxtimeout(struct j1939_session *session,
>  					  int msec)
>  {
>  	j1939_session_rxtimer_cancel(session);
> -	j1939_session_get(session);
> +	spin_lock_bh(&session->timer_lock);
> +	if (!session->rxtimer_has_ref) {
> +		session->rxtimer_has_ref =3D true;
> +		j1939_session_get(session);
> +	}
>  	hrtimer_start(&session->rxtimer, ms_to_ktime(msec),
>  		      HRTIMER_MODE_REL_SOFT);
> +	spin_unlock_bh(&session->timer_lock);
>  }

[Severity: Medium]
Does keeping j1939_session_rxtimer_cancel() here add an unnecessary
cancel-and-rearm bounce on every received data packet?

j1939_xtp_rx_dat_one() calls j1939_tp_set_rxtimeout() on every non-final
7-byte data frame while rxtimer is already armed.  Each packet now cancels
rxtimer, locks session->timer_lock, and drops the ref, only to re-lock
session->timer_lock, retake the ref, and call hrtimer_start().

Since rxtimer_has_ref already prevents duplicate references on re-arming,
the preceding cancel is no longer needed.  Sharing one session->timer_lock
across both txtimer and rxtimer while holding it across hrtimer_start()
also serializes concurrent TX and RX timer updates on different CPUs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/ac9afcc0-34af-42a2-=
9d94-5454fbb06c57@I-love.SAKURA.ne.jp?part=3D1

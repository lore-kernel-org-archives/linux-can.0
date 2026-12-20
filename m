Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797748255;
	b=WUU3M7YzE38hQca4euHdAqPvaPRNWBpiNQBl569ktHeOBXyhTg3YGEbmPszzMuKsZKJe
	 P829j4l+6k0Yl1XCo34gJAT/vEDiOA6iW/B4kZrfI3THnRq0g3fa/GsaDHnwdjWsYq2tf
	 ruKDudy8POuaoL9ZotzmZovWct/pK4jFFoD3KsHIxNtPuXhQUScFdwmz/GzEHEhLergos
	 cOeA9AvuNhuNhFH8zpYVIWw1lUanOOjLSfPuMgXjdr+FFciPSePPZGXPvLehW9OUWaJVy
	 UQRcNpxRAy7hdIUb2QTDS7a/VI5QMWzkaBGLWhVsvgLff8Qrp5JcqtnfsW9QS/umzCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797748255;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=KEZRNGcDDKRHkPrIRJ35F0X7R3s8Q7sdoM7CTk2u8bw=;
	b=DBxBLBVfhpOMywIs5TzIdNF3jMKQytc4YKAXpb8eEtoeyhwUOp5d2jNLOTzkeZCTjceH
	 6va2/WwjYSkjY3mCe/JMonbzG/muR1ipZKZRdrZV/xHvwhhzzyr8uUFxygXAdDzGfqht2
	 1HAEs7eRKzkhvoRLwrIrI49MSxoJfz+PWtetF9ElnyN8CSxql1l00QebWV5I4gfD9fCan
	 Xvk8OUhOADGtYA9vZdOFxtAPnX/v2gFdRGcbuYeSjg3B6aryLapYEBILoUpdobPL2uks2
	 jJHgUfTjDHoXSRCH06Flfedu99/FAybDqdWKMIULE2A99fX2Oetvd0YXKCAu6HwAzOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EofGgo47;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB2E5606A31A
	for <linux-can@vger.kernel.org>; Sun, 20 Dec 2026 06:30:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EofGgo47
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27F451F000D9;
	Sun, 20 Dec 2026 06:30:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797748255;
	bh=KEZRNGcDDKRHkPrIRJ35F0X7R3s8Q7sdoM7CTk2u8bw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EofGgo47EGd0HSo3J/n1BqDDKZtaVYxLfCQH/sfzJqMXhOvh6EOr4fHhgW71nta5t
	 oURlrnW0dlkq+47AuDkdsDZuSxaNBWy1XP8yuSHhX7p/klYqejl3baItafJiNMrEl1
	 Hhou+vIhnpXjdJMCu2VOGOBGp1Ms5Jqa61wNvNbywKE8TiFuSwT438z4Nr8aeQFJbP
	 HMKJ3Nwt9daYeXp+XPZN5rQA1M8iwGhvF1WhA6QeBYWDjryW3cn5/4W8vYly+diB9B
	 GAdxrqi3v85D2b/FGc3durPOkhUDXKobry9CZrv0zcvZgHzMl+eBRj5JXdbilB1WsW
	 fdrEweoJ17r1w==
Message-ID: <sashiko-outbox-280135@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] can: j1939: fix "struct j1939_session" refcount leak
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tetsuo Handa" <penguin-kernel@I-love.SAKURA.ne.jp>, linux-can@vger.kernel.org
Cc: "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <e583117f-27ae-476c-a084-80264699aced@I-love.SAKURA.ne.jp>
References: <e583117f-27ae-476c-a084-80264699aced@I-love.SAKURA.ne.jp>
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
Date: Sun, 20 Dec 2026 06:30:54 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] can: j1939: redundant timer_lock cycles in
  j1939_tp_set_rxtimeout()
--

commit 589cd3d7edc8d73bc3d30a018b8120ee7b63d04c
Author: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>

can: j1939: fix "struct j1939_session" refcount leak

This commit adds per-timer reference tracking flags and a timer_lock
spinlock to struct j1939_session so that txtimer and rxtimer each take
at most one session reference and drop it only when not re-armed.

> diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
> index fa30273df3263..9167d87c8437c 100644
> --- a/net/can/j1939/transport.c
> +++ b/net/can/j1939/transport.c

[ ... ]

> @@ -716,18 +749,28 @@ static int j1939_xtp_tx_abort(struct j1939_priv *pr=
iv,
> =20
>  void j1939_tp_schedule_txtimer(struct j1939_session *session, int msec)
>  {
> -	j1939_session_get(session);
> +	spin_lock_bh(&session->timer_lock);
> +	if (!session->txtimer_has_ref) {
> +		session->txtimer_has_ref =3D true;
> +		j1939_session_get(session);
> +	}
>  	hrtimer_start(&session->txtimer, ms_to_ktime(msec),
>  		      HRTIMER_MODE_REL_SOFT);
> +	spin_unlock_bh(&session->timer_lock);
>  }
> =20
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
Does j1939_tp_set_rxtimeout() still need j1939_session_rxtimer_cancel()
before re-arming rxtimer under session->timer_lock?

j1939_xtp_rx_dat_one() calls j1939_tp_set_rxtimeout() on every 7-byte
TP/ETP data packet while rxtimer is already armed.  Each packet then takes
session->timer_lock twice, runs the hrtimer_active() seqcount check, and
does a kref put/get instead of re-arming directly via hrtimer_start().

Sharing one session->timer_lock between txtimer and rxtimer while holding
it across hrtimer_start() also serializes concurrent j1939_tp_txtimer()
and j1939_xtp_rx_dat_one() softirq paths on different CPUs, even though
the two timers are independent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/e583117f-27ae-476c-=
a084-80264699aced@I-love.SAKURA.ne.jp?part=3D1

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973726;
	b=mtUdHgED85K1NzXAYhGul/NN692GqtRtPxQgdHUKI7c467H+HRWd7bU+BhDucyZDqQMO
	 lrgALyLMW2wxgioffiFEPQEV51OVdVt0qMFe6ULZT0ITjmWgkJ49HbxZsisYIEAsDJHIT
	 gw2o55rnsQnUR52uXab/tBug1Ea65yknUW1QeHmC+ZYYeOrTNeQhgPSV9XzjVHh/e+Vj1
	 v5MXXCbQWry4KQ1n92FALFJ6G0joZ6R0XdPLy6A3p/555aYdydvNudr8U67FGIxBVGGVp
	 Xa/7NF1bmtmzIAO2YStxMjTpnevKbuowq+8+Zl6jSaNce+f0ppYkHh/yb99hdOBAlrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973726;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9O/otoevcEprJ+43EUE3x8UqpaAZGrxhNCPstQiWWGc=;
	b=0Kvu4rddkvWm2n5fnJAfcaNqeLubKqhKD7fRTDgLKx7bxH4oAh0oLkr7VshmfuENwTUC
	 z9mdu39MUwsCs0OjmNk7WDkPpUsxSaDVCUSN0Jsui7O69YQ7Af/SaJ/5BQfvpeIaDUChx
	 p5NcmhsuAyjeUhjTzGYeTD0O3xTJU0y0r+qAT/oXFTpZJCfjCcbqPD3hByJ5jhWyTuCtM
	 tRmGdpqabNLvHNBLyk0PbdThlBj6T5hJbm5d5A2kXUzMXyV0fVvmo5NXdwlO8Gd/EyfTM
	 zHh47w/zBMoY9bG08M46e2XfIGKeccQvKf3uodiqIv4RgO92F+C4rdxRLJ3Qfgug4Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hSi/Ruho";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74346606A334
	for <linux-can@vger.kernel.org>; Tue, 22 Dec 2026 21:08:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hSi/Ruho
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D75DC1F000D9;
	Tue, 22 Dec 2026 21:08:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797973726;
	bh=9O/otoevcEprJ+43EUE3x8UqpaAZGrxhNCPstQiWWGc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hSi/RuhoEo4CnSaI1VmkyMsx+9s+ec+k69cJqmDckZg9FTC1p1Yl91dDVdiapqETl
	 jkTTzemsSJqoMRl/Irptxk460fC4p/fomXtjJOC+R8sFnVSjJD//KW8CbcBMLdVugn
	 s83YaWl0bDm5ajQpfdz5lqV9KQ97ThlDWD2OOuTyzPPqX3tq4/atwuvm57hHZjFd7y
	 KMMmE4JdDfQjOgUloeGpsSM41dZoGLkFcndYM8800PYJhUfWpJYtreUpuBYjUklA6x
	 G7Jwx6vvzuZQ1nsi6f+PawCUqHNUIsArnRT+dv9ILwqyQu46t9thRN2HLlpuKDvvvG
	 q4OkwNgVdgEIw==
Message-ID: <sashiko-outbox-285009@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can-next v2 02/14] can: j1939: annotate the locks for
 context analysis
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oleksij Rempel" <o.rempel@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>
In-Reply-To: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-2-e3a5f622780f@pengutronix.de>
References: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de>
 <20261222-ore-j1939-rx-fixes-2026-12-13-v2-2-e3a5f622780f@pengutronix.de>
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
Date: Tue, 22 Dec 2026 21:08:45 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] can: j1939: rwlock_init guards collide priv->lock and
  j1939_socks_lock classes
- [Medium] can: j1939: lockdep inversion between j1939_socks_lock and
  session->lock
--

commit 49cffa1ccee43ed0d15f7ac1d2dd24d1cbe351a6
Author: Oleksij Rempel <o.rempel@pengutronix.de>

can: j1939: annotate the locks for context analysis

This commit adds __guarded_by(), __acquires(), and __releases() lock
annotations, converts several lock initializations to init guards or
context_unsafe(), and enables context analysis for net/can/j1939.

[ ... ]

> diff --git a/net/can/j1939/j1939-priv.h b/net/can/j1939/j1939-priv.h
> index 455f3a4e51bd2..d74d896b5cacf 100644
> --- a/net/can/j1939/j1939-priv.h
> +++ b/net/can/j1939/j1939-priv.h

[ ... ]

> @@ -90,7 +90,7 @@ struct j1939_priv {
> =20
>  	/* lock for j1939_socks list */
>  	rwlock_t j1939_socks_lock;
> -	struct list_head j1939_socks;
> +	struct list_head j1939_socks __guarded_by(&j1939_socks_lock);

[Severity: Medium]
Can j1939_socks_lock and session->lock trigger a lockdep circular
dependency warning?

Commit "can: j1939: transport: serialize a session's state with a lock"
initializes session->lock once in j1939_session_new(), giving TX and RX
sessions one lockdep class.  Under CONFIG_PROVE_LOCKING, NETDEV_DOWN with
queued TX sessions and an RX transport session hit opposite lock orders:

CPU0                              CPU1
----                              ----
lock(&priv->j1939_socks_lock)
                                  lock(&session->lock)
lock(&jsk->sk_session_queue_lock)
lock(&session->lock)
                                  lock(&priv->j1939_socks_lock)

 *** DEADLOCK ***

CPU0: j1939_sk_netdev_event_netdown() -> j1939_sk_queue_drop_all()
CPU1: j1939_xtp_rx_dpo_one() -> j1939_sk_errqueue()

Because j1939_jsk_add() and j1939_jsk_del() take write_lock_bh() on
j1939_socks_lock, lockdep flags a cycle and disables itself for the rest
of boot, even though TX and RX sessions are distinct objects at runtime.

Assigning separate lockdep classes for TX and RX sessions, or dropping
session->lock before calling into the socket paths, would avoid this.

[ ... ]

> diff --git a/net/can/j1939/main.c b/net/can/j1939/main.c
> index 77adb817b36c8..6d09954a3fb5c 100644
> --- a/net/can/j1939/main.c
> +++ b/net/can/j1939/main.c
> @@ -132,7 +132,7 @@ static struct j1939_priv *j1939_priv_create(struct ne=
t_device *ndev)
>  	if (!priv)
>  		return NULL;
> =20
> -	rwlock_init(&priv->lock);
> +	guard(rwlock_init)(&priv->lock);
>  	INIT_LIST_HEAD(&priv->ecus);
>  	priv->ndev =3D ndev;
>  	kref_init(&priv->kref);

[ ... ]

> @@ -270,8 +271,8 @@ struct j1939_priv *j1939_netdev_start(struct net_devi=
ce *ndev)
>  		return ERR_PTR(-ENOMEM);
> =20
>  	j1939_tp_init(priv);
> -	rwlock_init(&priv->j1939_socks_lock);
> -	INIT_LIST_HEAD(&priv->j1939_socks);
> +	scoped_guard(rwlock_init, &priv->j1939_socks_lock)
> +		INIT_LIST_HEAD(&priv->j1939_socks);

[Severity: Medium]
Does using guard(rwlock_init) and scoped_guard(rwlock_init, ...) in
main.c merge priv->lock and priv->j1939_socks_lock into one lockdep
class?

DEFINE_LOCK_GUARD_1(rwlock_init, ...) expands rwlock_init(_T->lock) in
one static inline constructor per translation unit.  Because rwlock_init()
declares a static struct lock_class_key, both priv->lock and
priv->j1939_socks_lock share one lockdep key and the name _T->lock.

Under CONFIG_PROVE_LOCKING, a NETDEV_DOWN event with queued TX sessions
together with a TX timer running address-claim fixup then triggers a
lockdep circular dependency splat and disables lockdep for the rest of
boot:

CPU0                              CPU1
----                              ----
lock(_T->lock)
                                  lock(&session->lock)
lock(&jsk->sk_session_queue_lock)
lock(&session->lock)
                                  lock(_T->lock)

 *** DEADLOCK ***

CPU0: j1939_sk_netdev_event_netdown() -> j1939_sk_queue_drop_all()
CPU1: j1939_tp_txtimer() -> ... -> j1939_ac_fixup() -> j1939_name_to_addr()

In addition, all four locks converted to init guards (priv->lock,
priv->j1939_socks_lock, jsk->sk_session_queue_lock, and
priv->active_session_list_lock) lose their field names in lockdep output
and report as _T->lock.

Keeping rwlock_init() and spin_lock_init() directly and wrapping the
INIT_LIST_HEAD() calls in context_unsafe() would preserve separate
lockdep classes and field names.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-ore-j1939-=
rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de?part=3D2

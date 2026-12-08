Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737397;
	b=XYk2ugcGF9YA6+C/NvEoqbRzbVGn0zVXwSVi547ubbTcAchz6tCHmuinyFnJhYH4RYwC
	 HPn62raowNzZjtSlq0ZWKwwdfqfrrXJnXeB6IQCYyafIBKG9Wq3ONQ8V0AFDbXgI8F6ag
	 AfrOHoIMINI3MD2RcaxpBFPvW2leqfZZ+cSaTJz4YWVYX0HYWgGMwo3GlImnEXYhgJ3w8
	 g4sg3n0xqn12kj7BOn608lfXJUHH5tb73oOyJx7cJZm9ePF7XlIQy2PseyKINaecbAY/X
	 0y+aGAC6oqOz+FF7kqjYbDIr1ib0/e0Y5LJrxrrrAg81MucDwgfAJ6hksYH0QkCZQXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737397;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JtJo+UDkWDJ64bYBYoNlSE634zrlJ9p5BPkUyy0rKIE=;
	b=zDhYAWSpydJBOTHggDfS1UH1dC7R8WjXIjr6QHhuJmCKUF6n0vfDca25POYGRnkFSgWY
	 eVmkpQ8mlDPdELlB9OZ83543CpvSPF6Tk4wrF54iJOAl+hW66kVmMipxnQKSUw3rT34us
	 UH6EADTHNeqqyaK617t011+MUaEE+WMj6WDm1H06Fqbl8C0aWmi+EMxE0rrlMsjMee7Mc
	 AArR3qFprcnQHNJiMAuDHZm89g+83imW/te0ZXsDRhUvdF1XNHZ22pqSI0jAo0KUizVN8
	 Ge79XSuuAqUf3RTADksyz56lJXfgUwHVX9i+L+gKNg+u9Ul6xq3hxh/9Zt9JjXAAmhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z2A0R6rq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 459D9606A31D
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 13:43:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z2A0R6rq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A22371F00936;
	Tue,  8 Dec 2026 13:43:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796737396;
	bh=JtJo+UDkWDJ64bYBYoNlSE634zrlJ9p5BPkUyy0rKIE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Z2A0R6rqXHBAfdVpczW8a3MDPzfEC3a6rXqQTMBZN5jVH2oMfGOPV67Qw12Vu1jpA
	 m1IP1livNFYSBLhAQexeX6B5z/c0/gkNaq6BO2Jj/ZyiIdiQ7V472Ebnr4bv/eyPZh
	 IDyE9l/dIv/ecoyl3ImPvHWCFGXoIqFgjZjO5A0jR3xpq22zKRtKMtGuXe/E9dExH3
	 oGbCCGKdbRzTj8emY9gYhIvmSBn8m2BgAOWZbTkQalm3L0Z+56QIUkLnFtGCCJbmHt
	 9vct6XcOqV1fZd0tW1eshDRBX6CNSeStSh8aSg5+eqkai4AMntXyATsYTUpbok2w7e
	 ZW0LnG4Of4mvg==
Message-ID: <sashiko-outbox-256650@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v19] can: j1939: fix "struct j1939_ecu" refcount leak
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tetsuo Handa" <penguin-kernel@I-love.SAKURA.ne.jp>, linux-can@vger.kernel.org
Cc: "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <92bcfe6b-e058-495c-a5ec-9e6956a68ed4@I-love.SAKURA.ne.jp>
References: <92bcfe6b-e058-495c-a5ec-9e6956a68ed4@I-love.SAKURA.ne.jp>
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
Date: Tue, 08 Dec 2026 13:43:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] can: j1939: unnecessary RCU deferral in __j1939_ecu_release()
--

commit 2913811311dada30e33ed7ee1be590f716a32df2
Author: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>

can: j1939: fix "struct j1939_ecu" refcount leak

This commit makes j1939_ecu_map_locked() return early when priv->rx_kref
is zero and defers ECU teardown in __j1939_ecu_release() via call_rcu()
with an rcu_barrier() on module exit.

Link: https://lore.kernel.org/all/ffdcdd9a-408b-40a0-bbb6-652900766b26@I-lo=
ve.SAKURA.ne.jp/2-repro.c [1]
Link: https://lore.kernel.org/all/aa93c245-399c-499b-a89e-dddefbf42fcb@I-lo=
ve.SAKURA.ne.jp/4-repro.c [2]
Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/02d9f333-d774-4ce=
c-9d12-cb181395fd8a@I-love.SAKURA.ne.jp [3]

> diff --git a/net/can/j1939/bus.c b/net/can/j1939/bus.c
> index eb9a3fd847f42..7f4f854e30296 100644
> --- a/net/can/j1939/bus.c
> +++ b/net/can/j1939/bus.c
> @@ -23,17 +23,24 @@
>   */
>  #define J1939_ECU_TIMER_RETRY_WARN 5
> =20
> -static void __j1939_ecu_release(struct kref *kref)
> +static void __j1939_ecu_release_rcu(struct rcu_head *rcu)
>  {
> -	struct j1939_ecu *ecu =3D container_of(kref, struct j1939_ecu, kref);
> +	struct j1939_ecu *ecu =3D container_of(rcu, struct j1939_ecu, rcu);
>  	struct j1939_priv *priv =3D ecu->priv;
> =20
> -	list_del(&ecu->list);
>  	netdev_put(priv->ndev, &ecu->priv_dev_tracker);
>  	kfree(ecu);
>  	j1939_priv_put(priv);
>  }
> =20
> +static void __j1939_ecu_release(struct kref *kref)
> +{
> +	struct j1939_ecu *ecu =3D container_of(kref, struct j1939_ecu, kref);
> +
> +	list_del(&ecu->list);
> +	call_rcu(&ecu->rcu, __j1939_ecu_release_rcu);
> +}
> +
>  void j1939_ecu_put(struct j1939_ecu *ecu)
>  {
>  	kref_put(&ecu->kref, __j1939_ecu_release);

[Severity: Low]
Is the call_rcu() deferral in __j1939_ecu_release() needed to avoid the
use-after-free on priv in j1939_ecu_timer_handler()?

j1939_ecu_timer_handler() is the only caller holding priv->lock across
j1939_ecu_put() without its own priv reference.  Taking a temporary
reference with j1939_priv_get(priv) before j1939_ecu_put(ecu) and dropping
it after write_unlock(&priv->lock) keeps priv alive across the unlock.

Freeing ecu synchronously inside an HRTIMER_NORESTART callback is safe in
__run_hrtimer(), and j1939_tp_txtimer() and j1939_tp_rxtimer() already do
this for j1939_session.

Holding a local priv reference avoids enlarging struct j1939_ecu with
struct rcu_head, adding rcu_barrier() to j1939_module_exit(), and
introducing asynchronous teardown when Problem 4 notes that synchronous
destruction is needed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/92bcfe6b-e058-495c-=
a5ec-9e6956a68ed4@I-love.SAKURA.ne.jp?part=3D1

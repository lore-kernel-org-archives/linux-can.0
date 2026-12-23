Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798055633;
	b=wPy3qaUbpPSlxDzetSd2lzy0I5SpuHuDAdEexrVqaMq4qq0CChq2Lxlo44qtu1nfsmh6
	 0PTXqaY3niXSefqA/I1tcOmMpouBf2x+9ZBkK0dO+0dUNvjHIQ3BfcZmHr9OWSBPjlK/M
	 D5E+AwmRp0SXfmO1zhz0WUwvh8ZHZqclf2fSIcijHSQMG5/pZw6NeFpK2GyaaC6RyIWg8
	 tIvQeA/12WY2xSmezcXeIjdS6UrRoZ31se/ok8nZH2Ifn0ppSSbL/xoAMKhLOv8avJgvq
	 cWE7aT+Ahr2nzjKFA/aEL/6Tz4u6UBBHRDxze35E/PpZ8jNtn2kEW129FKek3kVhOdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798055633;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=s2HeTIQiv2Lta+fc132cguo+c2zg3zOpihphFJrPjG0=;
	b=eYLLNKC0VxgQOACUBPUnI/PTubuvfEYogZfL4x+uq3OnCKUipbbCpeCmfkF6egPW8Vjh
	 HOeNLAbsRGyAFqtnx+ClwGCqVcU9g4xWQFVJndCU/x1Z0knDPV+wDkZD7QlV9sS3GyqFX
	 qL5NIFO/1neox1GP6F6SFt2DbL/GpVKdlVknQiuFiYUVoGKUUWafvzrG2aqwGh24W+z/s
	 mGiVztzGmPGEIffgFFVwBsoQyC23cYwWnnKlmOPXfObwiDLrsneW+Gr7y5ToqDo1aaL0o
	 0GRsnqOs02nfOpPq1eHECxLyNVDL4xSvbrdTVUqHDMZUQgadBCJ2pP+mcW1Ph/7EN2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e8a5ES3E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3B72606A31A
	for <linux-can@vger.kernel.org>; Wed, 23 Dec 2026 19:53:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e8a5ES3E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BD041F000D9;
	Wed, 23 Dec 2026 19:53:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798055632;
	bh=s2HeTIQiv2Lta+fc132cguo+c2zg3zOpihphFJrPjG0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e8a5ES3EJONC15pFSlOLcKSTME3ChuLG3aQo5CJgkE5QyWwTucUhv8A6UmLHpT3HA
	 J1tMtctfRTRuzaswmVA0Y8ptQD+OrnDHMqU+yJ/s/weNvgNjmrojhK7cgDuJV3A69/
	 PWBGC0qPORRXtkRfbjY8P2z4vPb+dp1zzI7VrtAJGB81kARbFRotoMpMLAl+reVnOm
	 Gl5ud0ugsfKZnKGQhRwP6f3+TXgbTtCZ5F9dpmcPSyclSWUw6dNzSqjeK1tZN8e1cQ
	 4TfsY63XwZ3IcoN+/fuR/XgXyqLxTB8fWbUpR338g2LIK1KeTUqORekqOHzPViz9Jv
	 Dg6ZG2R81felg==
Message-ID: <sashiko-outbox-286554@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] can: j1939: cancel ECU timers in j1939_ecu_unmap_all()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tristan Madani" <tristmd@gmail.com>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261223194332.3608401-1-tristan@talencesecurity.com>
References: <20261223194332.3608401-1-tristan@talencesecurity.com>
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
Date: Wed, 23 Dec 2026 19:53:51 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] can: j1939: j1939_ecu_unmap_all() misses pending timers on
  priv->ecus
- [Low] can: j1939: commit message leak claim contradicts
  j1939_ecu_map_locked()
- [Low] can: j1939: Fixes trailer cites 93a27b5891b8 instead of
  9d71dd0c7009
--

commit 150b57d49988097d1931fd11cfb4f246eaa29ece
Author: Tristan Madani <tristmd@gmail.com>

> can: j1939: cancel ECU timers in j1939_ecu_unmap_all()
>
> j1939_ecu_unmap_all() removes ECUs from the address table but does
> not cancel their address claim timer. If the 250 ms timer fires after
> unmapping, j1939_ecu_timer_handler() re-maps the ECU into priv->ents[],
> creating a stale reference that keeps priv and ndev pinned.  Repeated
> interface creation and removal leaks network namespaces.

[Severity: Low]
Is the network namespace leak description still accurate?  Commit
9b66149381eb ("can: j1939: fix "struct j1939_ecu" refcount leak") already
makes j1939_ecu_map_locked() return early when priv->rx_kref is zero, so
j1939_ecu_timer_handler() drops its references cleanly on teardown.

Uncancelled timers still matter for NETDEV_DOWN while sockets remain
bound and for delaying release by up to 250 ms, rather than permanently
leaking namespaces.

> Cancel each ECU timer before unmapping so the reference held by
> j1939_ecu_timer_start() is released synchronously.
>
> Fixes: 93a27b5891b8 ("can: j1939: add missing calls in NETDEV_UNREGISTER =
notification handler")
> Signed-off-by: Tristan Madani <tristan@talencesecurity.com>

[Severity: Low]
Commit 93a27b5891b8 ("can: j1939: add missing calls in NETDEV_UNREGISTER
notification handler") only touched j1939_netdev_notify() in main.c.
Should this instead be:

  Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")

> diff --git a/net/can/j1939/bus.c b/net/can/j1939/bus.c
> index b045d5c177e37..d6d14e44919ae 100644
> --- a/net/can/j1939/bus.c
> +++ b/net/can/j1939/bus.c
> @@ -112,9 +112,12 @@ void j1939_ecu_unmap_all(struct j1939_priv *priv)
>  	int i;
> =20
>  	write_lock_bh(&priv->lock);
> -	for (i =3D 0; i < ARRAY_SIZE(priv->ents); i++)
> -		if (priv->ents[i].ecu)
> +	for (i =3D 0; i < ARRAY_SIZE(priv->ents); i++) {
> +		if (priv->ents[i].ecu) {
> +			j1939_ecu_timer_cancel(priv->ents[i].ecu);
>  			j1939_ecu_unmap_locked(priv->ents[i].ecu);
> +		}
> +	}
>  	write_unlock_bh(&priv->lock);
>  }

[Severity: High]
Can this loop ever cancel a pending address-claim timer?

j1939_ac_process() only calls j1939_ecu_timer_start() on ECUs that are
not in priv->ents[]: new ECUs only live on priv->ecus, and existing ECUs
claiming a new address are unmapped first.  ECUs are only inserted into
priv->ents[] by j1939_ecu_timer_handler() after the timer has expired.

Because priv->ents[] and ECUs with an active ac_timer are disjoint,
pending timers on priv->ecus stay armed.  They still map stale ECUs
after NETDEV_DOWN while sockets remain bound, and after
__j1939_rx_release() they can fire into unloaded module text.

Walking priv->ecus with list_for_each_entry_safe() and unmapping before
calling j1939_ecu_timer_cancel() (since it can drop the final reference)
would cover pending timers as well.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223194332.3608=
401-1-tristan@talencesecurity.com?part=3D1

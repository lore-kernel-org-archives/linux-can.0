Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798131524;
	b=pagKXkXdUPOYL4zXjHv1cwq10PPs05dzOOmrqjE6Ju9asMj5+XFLXwDb1unOGXopks5m
	 HdOfMvNgYidhBos0CiQhP3/K8eKNbTHPY9h8cWCoVarKMUQPZzm7EO/5yIOVhQA67v96q
	 9wLtedi0s8eUqcXg3ADaakqPjcQdZrAIazZMj4ZBWwTBJryuBB0OkeH1tIX8H8itClnVp
	 MfN2rI/hcmiRd9KAmRPRnaFzSfSOrGNxs51E8pdaele6ZZfUjsvn0so5RFToEAMA0xBva
	 srsSydFul83fXO+us58dG/i/oTnz4/0Yat8hm/dd/+drZ1++e62AvNULckYFVlzsNNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798131524;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xZhe6izhemLNftkJf/0AveUFkSozA0eOaBoKF0p7VVE=;
	b=QFpeE5Mb9M7eROaYh3sEwR17zLzjY/ybA+vQX4H57I+K1SUUdAI8QPoYcuhDFi2cFuO+
	 xZ3+quWv1qwFLzqhlXDVX3hD6OCYySwvw144lXgxvtiVVSFA7g48nvZsRRD6JsTO8Kfix
	 hcsJJrT45l6lvc3XYcMYsxwM22MXKhVTIOyxj+ACQB1npqQnGjK8Q+KE5zQM4XOHdVEPp
	 ZiofW36Lvhpyzq1IOjivzoLxSAscPIiCIzd+UyJ4Ey+nNjXbsmSnGTxQm3+uVGCUV1MmF
	 AP1FJ6Yn29XDO2LN3tVZxboyadaU+a6GCrE8RIPQ8zAL6nwpso0XLphEGF50WuugAmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h5M+5tO8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1B53606A31A
	for <linux-can@vger.kernel.org>; Thu, 24 Dec 2026 16:58:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h5M+5tO8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D89C1F000D9;
	Thu, 24 Dec 2026 16:58:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798131524;
	bh=xZhe6izhemLNftkJf/0AveUFkSozA0eOaBoKF0p7VVE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=h5M+5tO8rCT/0Yk2jYG756kMQDNk6FrCaGSLLaexNLL57BnlqKpAnUdx8gINHodKX
	 PoPBREN2EkhH57saetKUH0a8BGyzRO93VJmFIVD2Y+pj271G5YDR2LK70OOFJVjGIf
	 aEIt4gPWJ+pVO1H6K/PrD0YXPsDO3SluaqoMKBgOgl6+6jyJKE17NyMuCT9gB85xK9
	 7KQKQfHvTP7txp7Ko91ELKD7N0G0NfxezcY6rcI3koNzFVvmTH3R0AyXgoxn8aoPPI
	 4Mh+EWxw1gzW4Uux1JY5YxE6VKbyjqnttNHMLiHS4WsMW5oe5o7e7MzXY9EbkZecp1
	 Ied7b7ZhMrINg==
Message-ID: <sashiko-outbox-287540@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3] can: j1939: cancel ECU timers in
 j1939_ecu_unmap_all()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tristan Madani" <tristmd@gmail.com>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261224164315.1910684-1-tristmd@gmail.com>
References: <20261224164315.1910684-1-tristmd@gmail.com>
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
Date: Thu, 24 Dec 2026 16:58:43 +0000

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] can: j1939: hrtimer_cancel() under priv->lock in
  j1939_ecu_unmap_all()
- [Medium] can: j1939: stale ecu->addr after timer cancel blocks
  re-claim on NETDEV_DOWN
- [Low] can: j1939: commit message contradicts j1939_ecu_map_locked()
  rx_kref guard
- [Low] can: j1939: Fixes trailer cites 93a27b5891b8 instead of
  9d71dd0c7009
--

commit de503aaad3d4382f0cd5fb474724915d1eb2d560
Author: Tristan Madani <tristan@talencesecurity.com>

> can: j1939: cancel ECU timers in j1939_ecu_unmap_all()
>
> j1939_ecu_unmap_all() iterates priv->ents[] to unmap ECUs during
> NETDEV_UNREGISTER, but does not cancel the address-claim timers on those
> ECUs.  Additionally, ECUs that have started an address claim but whose
> timer has not yet fired are only on the priv->ecus list, not yet in
> priv->ents[], so they are missed entirely.
>
> If a pending timer fires after the network device is unregistered,
> j1939_ecu_timer_handler() re-maps the ECU into priv->ents[], creating a
> stale reference that leaks the ndev and priv structures when teardown
> resumes.

[Severity: Low]
Is this description accurate after commit 9b66149381eb ("can: j1939: fix
"struct j1939_ecu" refcount leak")?

On NETDEV_UNREGISTER, j1939_ecu_unmap_all() runs from __j1939_rx_release()
after priv->rx_kref has reached zero, so j1939_ecu_map_locked() already
returns early without re-mapping the ECU into priv->ents[].  A pending
timer therefore only keeps ecu, priv, and ndev pinned until expiry rather
than leaking them.

The commit message also omits the NETDEV_DOWN caller in
j1939_netdev_notify(), where priv->rx_kref stays non-zero and bound local
sockets remain active.

> Cancel the address-claim timers for all ECUs on the priv->ecus list
> before unmapping.  Use list_for_each_entry_safe() because
> j1939_ecu_timer_cancel() drops the timer's kref on the ECU, which may
> free and unlink it from the list.
>
> Fixes: 93a27b5891b8 ("can: j1939: add missing calls in NETDEV_UNREGISTER =
notification handler")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tristan Madani <tristan@talencesecurity.com>

[Severity: Low]
Commit 93a27b5891b8 ("can: j1939: add missing calls in NETDEV_UNREGISTER
notification handler") only modified j1939_netdev_notify() in main.c and
did not introduce j1939_ecu_unmap_all().  Should this instead be:

  Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")

Also, with Cc: stable@vger.kernel.org, calling j1939_ecu_timer_cancel()
under priv->lock depends on commit 32ef7b4de77b ("can: j1939: avoid
address-claim timer deadlock"); backporting without it causes an ABBA
deadlock on non-RT kernels as well.

> diff --git a/net/can/j1939/bus.c b/net/can/j1939/bus.c
> index b045d5c177e37..8140562eb9467 100644
> --- a/net/can/j1939/bus.c
> +++ b/net/can/j1939/bus.c
> @@ -109,9 +109,13 @@ void j1939_ecu_unmap(struct j1939_ecu *ecu)
> =20
>  void j1939_ecu_unmap_all(struct j1939_priv *priv)
>  {
> +	struct j1939_ecu *ecu, *tmp;
>  	int i;
> =20
>  	write_lock_bh(&priv->lock);
> +	list_for_each_entry_safe(ecu, tmp, &priv->ecus, list)
> +		j1939_ecu_timer_cancel(ecu);

[Severity: High]
Can calling j1939_ecu_timer_cancel() under priv->lock cause an ABBA
deadlock on CONFIG_PREEMPT_RT?

ecu->ac_timer is a soft hrtimer (HRTIMER_MODE_REL_SOFT), so
hrtimer_cancel_wait_running() acquires cpu_base->softirq_expiry_lock when
the callback is running.  Meanwhile, hrtimer_run_softirq() holds
softirq_expiry_lock across all expired soft hrtimers on that CPU,
including j1939_tp_txtimer(), which blocks on priv->lock via
j1939_ac_fixup():

CPU0                              CPU1
----                              ----
lock(&priv->lock)
                                  lock(&cpu_base->softirq_expiry_lock)
lock(&cpu_base->softirq_expiry_lock)
                                  lock(&priv->lock)

 *** DEADLOCK ***

CPU0: j1939_ecu_unmap_all() -> j1939_ecu_timer_cancel()
      -> hrtimer_cancel_wait_running()
CPU1: hrtimer_run_softirq() -> j1939_tp_txtimer() -> j1939_send_one()
      -> j1939_ac_fixup() -> j1939_name_to_addr()

write_trylock(&priv->lock) in j1939_ecu_timer_handler() does not prevent
this.  If the handler fails the trylock and returns HRTIMER_RESTART before
CPU0 increments timer_waiters, CPU1 keeps softirq_expiry_lock and runs the
next expired soft hrtimer (j1939_tp_txtimer()), permanently wedging both
the teardown path and soft hrtimer expiry on CPU1.

[Severity: Medium]
Does canceling ac_timer without resetting ecu->addr to J1939_IDLE_ADDR
prevent a local ECU from re-claiming its address after NETDEV_DOWN?

When NETDEV_DOWN arrives during the 250 ms address-claim window, a bound
local socket keeps its ECU pinned on priv->ecus, so
j1939_ecu_timer_cancel() stops ac_timer while leaving ecu->addr set to the
claimed address and priv->ents[sa].ecu NULL.

After NETDEV_UP, a new Address Claim for the same address hits the
ecu->addr =3D=3D skcb->addr.sa early return in j1939_ac_process() without
restarting ac_timer, leaving the ECU unmapped and causing j1939_ac_fixup()
to reject subsequent transmissions with -EADDRNOTAVAIL.  Resetting
ecu->addr =3D J1939_IDLE_ADDR before j1939_ecu_timer_cancel() would avoid
this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224164315.1910=
684-1-tristmd@gmail.com?part=3D1

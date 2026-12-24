Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798134442;
	b=I3RQaVO0x4kf+k70wYVtTqHKb44ZRBkm8pCw2WlHsrMo+H1aUuQYT+zm6oPjwGKRhnpt
	 fTGp15p99AMvhbEUxv0Z2qFeNyEn3SeRrgRt+Cvkb1UPPBoaFvPACKh8HgGyvSEwpBSOV
	 58+tm2MYKfys5HSNSPsfIGcDYcsQc+KaN9PZZzXcH0fWmumGZYX3SvzPT8ayQscoNoU6q
	 NIT7UBG29qtLTiOkdbIqSkFZlXUanXjSj/YJNob+3DFRPC94qZvymKj50w3B7kNdApjSH
	 9bHSYlmYM9nTx2xRpvJZMAtoFhUiHoMB6unPrARlIOHidcMJt6+xwzROlwFxAylc99g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798134442;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tgzFv6Emh711x8BRRwQZ0li5MVJ9iAxRE8sKkvMP9VI=;
	b=CFSlOZZubIvbBHF7RFe+bmXCbdpBvUS7piTMiAa/Zgm9qpdE7wX6mrGeOFZRxTTRvQmO
	 0fkaBYzKy7opmJJzrsFeS3T5JDIjqm6F4rzIgRK1cdc6XMBctDFtixhBPaOjVLtuodDIC
	 3Hc6Rs8ETXQFNl266rugsEdf8MrhqQvy3slR8+R6vPiCBGNPbKSqrwyYafirxpO5deb9s
	 D0Jo4wnQo4OUVcUWdg95nNb2v/67nT51Fc6Lc9/a20W3ugs9LtR94qEftPhPPXDDf9s0c
	 6u1FGrrSye5cV+5D1n5rksGAyVKiahCZhZv0An2XVEXRjJZx7EmSlLpbg67i1NQlhvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RE52CucS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDF53606A31A;
	Thu, 24 Dec 2026 17:47:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RE52CucS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55FE91F000DA;
	Thu, 24 Dec 2026 17:47:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798134442;
	bh=tgzFv6Emh711x8BRRwQZ0li5MVJ9iAxRE8sKkvMP9VI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=RE52CucSBFpMW06XLNYsJnQFlyLOeUn0M5G6kgzHhfecrND4GkwDsWKh35yuw97Li
	 KYPHIqs11zn5r+XZqbHd1BpFO1j8o5Q8Gm3ZdZSB6cfoJRnZ/66glHfQ6x7E+0hAKB
	 FbPadcSuD8+TM062Jd+90RZ1ki/TYRxQCuOniJzp83ikjTInQ756allDTCsQ/bp/ud
	 jSmBuvo1ac9StGORjpBSHLybn5XArSGY2zn7FtjY3ISnqJeFerPWR6Iw48vP5dEd9r
	 VKHMxjhUVNQIiY4umw/GQpalJ03OBd3NFa/l0iU4O6tvsS/aU0l8v9GX88fONJBkG0
	 O1ONh0/jLuKtg==
Message-ID: <sashiko-outbox-287571@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4] can: j1939: cancel ECU timers in
 j1939_ecu_unmap_all()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tristan Madani" <tristmd@gmail.com>
Cc: linux-can@vger.kernel.org, linux-rt-devel@lists.linux.dev, "Marc
 Kleine-Budde" <mkl@pengutronix.de>, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>, linux-kernel@vger.kernel.org
In-Reply-To: <20261224173604.2361657-1-tristmd@gmail.com>
References: <20261224173604.2361657-1-tristmd@gmail.com>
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
Date: Thu, 24 Dec 2026 17:47:21 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Critical] can: j1939: resetting ecu->addr breaks
  j1939_ecu_unmap_locked()
- [Critical] can: j1939: lockless ecus walk and put loop race in
  j1939_ecu_unmap_all()
- [Low] can: j1939: commit message and comment contradict NETDEV_DOWN
  caller
--

commit 805509cfedf410df5083a612a11dffc1f3b30e00
Author: Tristan Madani <tristan@talencesecurity.com>

can: j1939: cancel ECU timers in j1939_ecu_unmap_all()

This patch pins all ECUs on priv->ecus, resets their addresses to
J1939_IDLE_ADDR, cancels their address-claim timers outside priv->lock,
and then releases the extra references before unmapping priv->ents[].

> j1939_ecu_unmap_all() iterates priv->ents[] to unmap ECUs during
> NETDEV_UNREGISTER, but does not cancel the address-claim timers.

[Severity: Low]
Is this description accurate about when j1939_ecu_unmap_all() runs?

j1939_netdev_notify() calls j1939_ecu_unmap_all() directly on
NETDEV_DOWN, while NETDEV_UNREGISTER only reaches it through
__j1939_rx_release().  The new comment claiming rx_kref is zero also
contradicts NETDEV_DOWN, where sockets stay bound and rx_kref is live.

> diff --git a/net/can/j1939/bus.c b/net/can/j1939/bus.c
> index b045d5c177e37..b21c504abb50b 100644
> --- a/net/can/j1939/bus.c
> +++ b/net/can/j1939/bus.c
> @@ -109,9 +109,40 @@ void j1939_ecu_unmap(struct j1939_ecu *ecu)
> =20
>  void j1939_ecu_unmap_all(struct j1939_priv *priv)
>  {
> +	struct j1939_ecu *ecu, *tmp;
>  	int i;
> =20
> +	/*
> +	 * Pin each ECU and reset its address under the lock.  The extra
> +	 * kref prevents j1939_ecu_timer_cancel() -> j1939_ecu_put() from
> +	 * freeing or unlinking the ECU while we iterate locklessly below.
> +	 */
>  	write_lock_bh(&priv->lock);
> +	list_for_each_entry(ecu, &priv->ecus, list) {
> +		ecu->addr =3D J1939_IDLE_ADDR;
> +		j1939_ecu_get(ecu);
> +	}
> +	write_unlock_bh(&priv->lock);

[Severity: Critical]
Does setting ecu->addr to J1939_IDLE_ADDR here leak every mapped ECU?

The unmap loop at the end of j1939_ecu_unmap_all() calls
j1939_ecu_unmap_locked(), which returns early when
!j1939_address_is_unicast(ecu->addr).  Because J1939_IDLE_ADDR (0xfe) is
not unicast, ent->ecu is never cleared and the mapping kref is never put.

That permanently leaks struct j1939_ecu, its j1939_priv reference, and
its netdev_hold() on priv->ndev, causing unregister_netdevice() to hang.
On NETDEV_DOWN followed by NETDEV_UP, stale priv->ents[] entries also
block future claims for those addresses.

Unmapping priv->ents[] before resetting ecu->addr would avoid this.

> +	/*
> +	 * Cancel address-claim timers without holding priv->lock.
> +	 * hrtimer_cancel() may wait for a running callback, and on
> +	 * PREEMPT_RT that blocks on softirq_expiry_lock.  If another
> +	 * soft hrtimer callback (e.g. j1939_tp_txtimer) tries to
> +	 * acquire priv->lock from under the same softirq_expiry_lock,
> +	 * holding priv->lock here would cause an ABBA deadlock.
> +	 *
> +	 * The list is stable during this traversal: rx_kref is zero,
> +	 * so no new ECUs can be mapped, and the extra kref above
> +	 * prevents any ECU from being freed and unlinked.
> +	 */
> +	list_for_each_entry(ecu, &priv->ecus, list)
> +		j1939_ecu_timer_cancel(ecu);
> +
> +	write_lock_bh(&priv->lock);
> +	list_for_each_entry_safe(ecu, tmp, &priv->ecus, list)
> +		j1939_ecu_put(ecu);

[Severity: Critical]
Can a concurrent address claim cause a use-after-free or kref underflow
on priv->ecus during the unlocked window?

priv->ecus is not stable here: on NETDEV_DOWN, CAN RX stays registered
and sockets remain bound, and even in __j1939_rx_release(),
can_rx_unregister() uses call_rcu() without synchronize_rcu() so an
in-flight j1939_can_recv() can still run.

CPU0                               CPU1
j1939_ecu_unmap_all()
  write_lock_bh(&priv->lock)
  /* pins existing ECUs */
  write_unlock_bh(&priv->lock)
                                   j1939_can_recv()
                                     j1939_ac_process()
                                       write_lock_bh(&priv->lock)
                                       j1939_ecu_create_locked()
                                       j1939_ecu_timer_start(new_ecu)
                                       write_unlock_bh(&priv->lock)
  list_for_each_entry(ecu, ...)
    j1939_ecu_timer_cancel(new_ecu)
      j1939_ecu_put(new_ecu)
        __j1939_ecu_release()      <-- unlocked list_del(), kfree(new_ecu)
    /* reads new_ecu->list.next */ <-- use-after-free

Even if the timer is not cancelled mid-walk, list_for_each_entry_safe()
calls j1939_ecu_put() on every ECU currently in priv->ecus, including
new ECUs that never received the extra j1939_ecu_get().  That drops the
reference owned by an armed ac_timer or a bound socket.

A concurrent j1939_ac_process() can also re-arm ac_timer after the
cancellation loop passes an ECU.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224173604.2361=
657-1-tristmd@gmail.com?part=3D1

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121844;
	b=tayldWl3Lez5IOwg+tkiOMi1iTaiFpUh2s2NBGLcYkI8bRpMn8GtCQQMhxRP+kp6xNwL
	 ghc/MBIxv623kXi6qDSg+MCyIAWUckQjaVuyuOuujXNSkAOHA+QfyjksYtnT/DKdd9Olf
	 DO4txrs72U+HoLUdphkzoyDyogO/K8x29Zf49vMdVvW+E14WZ0jRfdXWBTJeH1C+Zz33v
	 Ue5c6hG2rsvZzXYUby2BXBxVq+6hHUr3xwSeNp/xxgwUE2j0Bx9nCsW4vL5MDFcj2NyR4
	 AEJHYcX7bh0LhGPQ8vOhV4yKIO3hMXznvxp75tMb3/k6Cg7s8vDUCZqtgRp1wPiLnew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121844;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pQG+PE3aRC2DOZ4RF0hhBL/B73tELsl+cmn2xGYtVEw=;
	b=RM5EP+2gx4H1IzGA38vVq34CId0fTeyPtU0m+MHZB+a+62RdjFaMVKclvTKRiWxylJW/
	 ePm3aKEQe6wOKq1d6pNRm4ZsnB7fe4sjVRdgvQjK2nlkw3mw8OUAKMNhWWvUEwc5lrmrz
	 n2pgFlGcuEnUeanLht3OCIDrHJgr4GN6s7Sao1Gs+Ju43+BpqPeHFUJC9DALOZ8H5mZpy
	 3tJidBDP2UmSy2kIGLBrotSPHKuQViAuXHveh+qhq4No4XLtjJ1/LUk5vuHfcOdjwxae2
	 Z+wa25wiGIRjl2TRpIgu5pfUrQ2/9pOPkEEBFs8QgihP0f29v9iXbQq1jnWI4RScJZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M4bRmUFl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60FEF606A31A
	for <linux-can@vger.kernel.org>; Thu, 24 Dec 2026 14:17:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M4bRmUFl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A57241F000D9;
	Thu, 24 Dec 2026 14:17:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798121844;
	bh=pQG+PE3aRC2DOZ4RF0hhBL/B73tELsl+cmn2xGYtVEw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=M4bRmUFlmuexoWrwN3sD8djjqjQa1zl40inqTAFexseyrpslbMFidnzBnLX25Qmk8
	 cFEKHQktKi+wAz+jwDFBcV/j56JC1lZYczNI2JuP6dELsNaFbxfzAmWutXktdOTv+b
	 riHZp8uQj0dBa+WIjMm37z+rloDxhR7H/3vUznP0D3+GM5noAfmp/x0L7IE39n5JTJ
	 HChvZD994xWXtiFdu2A4F6pCYgOzrJ1nE1SCqGGs3NaQIOkEHXAk80FRl69GRSuk3M
	 3jpts199sdbnv/eljlE8++KfkmAn28lLChJIMTIauwt5nPz1KM7RX64gHBZTmqoH4O
	 kn/U0somLMKTA==
Message-ID: <sashiko-outbox-287415@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] can: j1939: cancel ECU timers in
 j1939_ecu_unmap_all()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tristan Madani" <tristmd@gmail.com>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261224140405.549609-1-tristmd@gmail.com>
References: <20261224140405.549609-1-tristmd@gmail.com>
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
Date: Thu, 24 Dec 2026 14:17:23 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Critical] can: j1939: UAF from unsafe list_for_each_entry() in
  j1939_ecu_unmap_all()
- [High] can: j1939: PREEMPT_RT lock inversion in j1939_ecu_unmap_all()
- [Medium] can: j1939: stale ecu->addr blocks re-claim after NETDEV_DOWN
  timer cancel
- [Low] can: j1939: commit message contradicts j1939_ecu_map_locked()
  and ndev refs
- [Low] can: j1939: Fixes trailer cites 93a27b5891b8 instead of
  9d71dd0c7009
--

commit e4082889a7431dd42e6d90659cb9542f57c3f8de
Author: Tristan Madani <tristan@talencesecurity.com>

> can: j1939: cancel ECU timers in j1939_ecu_unmap_all()
>
> j1939_ecu_unmap_all() iterates priv->ents[] to unmap ECUs during
> NETDEV_UNREGISTER, but does not cancel the address-claim timers on those
> ECUs. Additionally, ECUs that have started an address claim but whose
> timer has not yet fired are only on the priv->ecus list, not yet in
> priv->ents[], so they are missed entirely.
>
> If a pending timer fires after the network device is unregistered,
> j1939_ecu_timer_handler() calls j1939_ecu_map_locked() which re-maps
> the ECU into priv->ents[]. This creates a stale reference to a freed
> ndev, leading to a resource leak and potential further issues when
> the priv structure is later torn down.

[Severity: Low]
Is this description accurate for the current tree?

Commit 9b66149381eb ("can: j1939: fix "struct j1939_ecu" refcount leak")
already makes j1939_ecu_map_locked() return early when priv->rx_kref is
zero, as happens during NETDEV_UNREGISTER via __j1939_rx_release().
Each ECU also holds a netdev_hold() reference on priv->ndev until
__j1939_ecu_release(), so ndev cannot be freed while a timer is pending.

Cancelling pending timers on priv->ecus instead prevents a timer from
mapping a stale ECU after NETDEV_DOWN (where priv->rx_kref stays
non-zero) and avoids pinning ecu, priv, and ndev for up to 250 ms on
unregister.

> Cancel the address-claim timers for all ECUs on the priv->ecus list
> before unmapping. This covers both mapped ECUs (already in priv->ents[])
> and unmapped ECUs with pending address claims.
>
> Fixes: 93a27b5891b8 ("can: j1939: add missing calls in NETDEV_UNREGISTER =
notification handler")
> Cc: stable@vger.kernel.org
> Signed-off-by: Tristan Madani <tristan@talencesecurity.com>

[Severity: Low]
Should the Fixes tag cite commit 9d71dd0c7009 ("can: add support of SAE
J1939 protocol") instead?

The cited commit only added session and socket cleanup in
net/can/j1939/main.c, while j1939_ecu_unmap_all() was introduced in the
initial J1939 commit.

Note also for stable backports that calling hrtimer_cancel() under
write_lock_bh(&priv->lock) depends on commit 32ef7b4de77b ("can: j1939:
avoid address-claim timer deadlock") to avoid a deadlock with
j1939_ecu_timer_handler().

> diff --git a/net/can/j1939/bus.c b/net/can/j1939/bus.c
> index b045d5c177e37..d857e93140c8e 100644
> --- a/net/can/j1939/bus.c
> +++ b/net/can/j1939/bus.c
> @@ -109,9 +109,13 @@ void j1939_ecu_unmap(struct j1939_ecu *ecu)
> =20
>  void j1939_ecu_unmap_all(struct j1939_priv *priv)
>  {
> +	struct j1939_ecu *ecu;
>  	int i;
> =20
>  	write_lock_bh(&priv->lock);
> +	list_for_each_entry(ecu, &priv->ecus, list)
> +		j1939_ecu_timer_cancel(ecu);
> +
>  	for (i =3D 0; i < ARRAY_SIZE(priv->ents); i++)
>  		if (priv->ents[i].ecu)
>  			j1939_ecu_unmap_locked(priv->ents[i].ecu);

[Severity: Critical]
Can this cause a use-after-free when j1939_ecu_timer_cancel() drops the
last reference on ecu?

When an unmapped ECU has a pending address claim from j1939_ac_process(),
its only kref is held by ac_timer.  If j1939_ecu_unmap_all() runs during
that 250 ms window (for example via j1939_sk_release() ->
j1939_netdev_stop() -> __j1939_rx_release()), j1939_ecu_timer_cancel()
cancels the timer and calls j1939_ecu_put(ecu).

That synchronously invokes __j1939_ecu_release(), which unlinks ecu from
priv->ecus and frees it, so the next step of list_for_each_entry() reads
freed memory and follows LIST_POISON1.  Using list_for_each_entry_safe()
avoids reading the freed cursor.

[Severity: High]
Does calling j1939_ecu_timer_cancel() under write_lock_bh(&priv->lock)
introduce an ABBA deadlock on CONFIG_PREEMPT_RT?

ecu->ac_timer is a soft hrtimer, so on CONFIG_PREEMPT_RT
hrtimer_cancel_wait_running() acquires cpu_base->softirq_expiry_lock.
Meanwhile, hrtimer_run_softirq() holds softirq_expiry_lock across soft
hrtimer callbacks such as j1939_tp_txtimer(), which takes priv->lock:

CPU0                              CPU1
----                              ----
lock(&priv->lock)
                                  lock(&cpu_base->softirq_expiry_lock)
lock(&cpu_base->softirq_expiry_lock)
                                  lock(&priv->lock)

 *** DEADLOCK ***

CPU0: j1939_ecu_unmap_all() -> j1939_ecu_timer_cancel() ->
      hrtimer_cancel_wait_running()
CPU1: hrtimer_run_softirq() -> j1939_tp_txtimer() -> j1939_send_one() ->
      j1939_ac_fixup()

If j1939_ecu_timer_handler() fails write_trylock() and returns
HRTIMER_RESTART before CPU0 increments timer_waiters, CPU1 keeps holding
softirq_expiry_lock into j1939_tp_txtimer() and deadlocks with CPU0.

[Severity: Medium]
Does cancelling ac_timer without resetting ecu->addr to J1939_IDLE_ADDR
prevent a local ECU from re-claiming its address after NETDEV_DOWN?

A bound local socket holds a kref on its ECU, keeping it on priv->ecus
across NETDEV_DOWN.  If NETDEV_DOWN happens during the 250 ms claim
window, j1939_ecu_unmap_all() cancels ac_timer while ecu is still
unmapped in priv->ents[] with ecu->addr unchanged.

After NETDEV_UP, a new address claim for the same address hits the early
exit in j1939_ac_process() (if (ecu && ecu->addr =3D=3D skcb->addr.sa)) and
never restarts ac_timer, leaving the ECU unmapped and outgoing sends
failing with -EADDRNOTAVAIL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224140405.5496=
09-1-tristmd@gmail.com?part=3D1

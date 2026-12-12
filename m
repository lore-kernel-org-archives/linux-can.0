Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797093496;
	b=RpfVBtjT4BvN/LR9U3VkylPlAcWvTYfoS1OHlhB/tC7Liwe6acbymxZ9mJap7OLu9mFq
	 oDEHj3Oqaz4WPSMbkJeuSNaujZ4fQL+nNkOyog4v3PdCroOyUvlMTHB3P1S9m3RN0lSLK
	 i4ybOPOHPVlOtIpvKY7bAoWAQr2YCL9dvlbcuMAED+t5WE569jRIBxR2kC6IF1LPXUC1Q
	 Dn2FoSwFAwKdiJ8S40SSzStj+gMBlTukuYxQoyONEZtRCmdNQsNOgiN4hAGduPqpJN2zG
	 lN8koRckEfAN722ulBcSHsQX1vt925HVU1ee/iXrqHaOTGwqaVC57iT/uz9B/zlklIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093496;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=FgXK9vzxr9I3xIegfjIjERxuReyPP2gVfeA/gKDHwVo=;
	b=Ub6ktyODKmDITalW97xW/QBfGok+eVdcGxO2QLc8e6ROOM6FuQzemJWmNU8AqW5mD+Yi
	 wIYmGgBCjv8x8OIDZ6fEgnVToxGYEKo9FT/SXZhwihXzs41TKpA1E8TWceJxaYxb2BL/N
	 Z0/FftsDXTpwTsPE4+luHNDScIpEDtycUOOAlRZ6P201XMGzsL+flXdoJMfqYB3V5yY8g
	 ZijCM+hRN/zRpk7t7dHCOBUG13RRhxmqIFfsH4RwYOc+EwnJgu69EzaxV2qxT6sSdNs0r
	 RuXhLR84GfrwgtuYzSohz9HjL13ljm/1xDAEixFTeQpJx+pjbeozxi12xmsUfJmMiGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oIHhmqPN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B54A9606A31A
	for <linux-can@vger.kernel.org>; Sat, 12 Dec 2026 16:38:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oIHhmqPN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BC9C1F00936;
	Sat, 12 Dec 2026 16:38:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797093496;
	bh=FgXK9vzxr9I3xIegfjIjERxuReyPP2gVfeA/gKDHwVo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oIHhmqPNym0RLseFTjbVaJyVojqC0/4yZlLQrqPgeDI+FpKg5GipMv+uA3ORRlFDF
	 MrQsoYCVy8J0aZTa3cb+Bms+WzmWCsVRWN/p5uMDmB82oHnIfk5s3JFdSY+oGU7Fz6
	 PeKgoG+jTR3wpwHP0sJiVvBD1g+POaqS4YL9HfbB4LQcfc5a5aF81awUGpEowAXCU7
	 s01x2QS2aH4dDDXcTrlC1b9/B4kX2x/+XY5swBkY8trfquhWQ3zGIr0Ol1FUhHiypR
	 bdNGwDPpYz6ITxJtx2gbVESK7EJpBvx59W8qrEX4KB6toMpnCJ9hQJH6MSSua+eBVP
	 VETp0QG+xXjgg==
Message-ID: <sashiko-outbox-265787@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [can-next] can: bcm: add TX_TIMER_FORWARD for phase stable
 cyclic transmissions
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oliver Hartkopp" <socketcan@hartkopp.net>, linux-can@vger.kernel.org
Cc: "Marc Kleine-Budde" <mkl@pengutronix.de>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261212162836.115647-1-socketcan@hartkopp.net>
References: <20261212162836.115647-1-socketcan@hartkopp.net>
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
Date: Sat, 12 Dec 2026 16:38:15 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] can: bcm: split-lock TOCTOU on TX_TIMER_FORWARD in
  bcm_tx_timeout_handler()
- [Low] can: bcm: unlocked plain read of op->flags in bcm_proc_show()
--

commit 0a85ae9ae92f638920ffd4dd9619da9ad6e70caf
Author: Oliver Hartkopp <socketcan@hartkopp.net>

can: bcm: add TX_TIMER_FORWARD for phase stable cyclic transmissions

This commit adds the TX_TIMER_FORWARD flag for BCM TX_SETUP to advance
the cyclic transmission timer with hrtimer_forward_now() from the
previous expiry instead of the current time, and marks such operations
with "fwd" in /proc/net/can-bcm/.

> diff --git a/net/can/bcm.c b/net/can/bcm.c
> index f3d93a203071d..b0a9ad891961d 100644
> --- a/net/can/bcm.c
> +++ b/net/can/bcm.c
> @@ -290,6 +290,9 @@ static int bcm_proc_show(struct seq_file *m, void *v)
>  			seq_printf(m, "t2=3D%lld ",
>  				   (long long)ktime_to_us(op->kt_ival2));
> =20
> +		if (op->flags & TX_TIMER_FORWARD)
> +			seq_puts(m, "fwd ");
> +
>  		seq_printf(m, "# sent %ld\n",
>  			   atomic_long_read(&op->frames_abs));
>  	}

[Severity: Low]
Is this unlocked plain read of op->flags a data race with bcm_tx_setup()?

bcm_proc_show() walks bo->tx_ops under rcu_read_lock() without holding
bo->conf_lock or op->bcm_tx_lock, while a concurrent runtime TX_SETUP
writes op->flags directly in bcm_tx_setup().  Because TX_TIMER_FORWARD can
be toggled on an active tx_op, a concurrent procfs read triggers a KCSAN
data race warning.  Using READ_ONCE()/WRITE_ONCE() on op->flags would
prevent it.

[ ... ]

> @@ -507,7 +513,8 @@ static enum hrtimer_restart bcm_tx_timeout_handler(st=
ruct hrtimer *hrtimer)
>  {
>  	struct bcm_op *op =3D container_of(hrtimer, struct bcm_op, timer);
>  	struct bcm_msg_head msg_head;
> -	bool tx_ival1, tx_ival2;
> +	bool tx_ival1, tx_ival2, forward;
> +	ktime_t ival;
> =20
>  	/* snapshot kt_ival1/kt_ival2/count under lock to avoid torn
>  	 * ktime_t reads racing with concurrent bcm_tx_setup() updates
> @@ -515,6 +522,7 @@ static enum hrtimer_restart bcm_tx_timeout_handler(st=
ruct hrtimer *hrtimer)
>  	spin_lock_bh(&op->bcm_tx_lock);
>  	tx_ival1 =3D op->kt_ival1 && (op->count > 0);
>  	tx_ival2 =3D !!op->kt_ival2;
> +	forward =3D op->flags & TX_TIMER_FORWARD;
>  	spin_unlock_bh(&op->bcm_tx_lock);
> =20
>  	if (tx_ival1) {
> @@ -551,8 +559,19 @@ static enum hrtimer_restart bcm_tx_timeout_handler(s=
truct hrtimer *hrtimer)
>  		bcm_can_tx(op, NULL);
>  	}
> =20
> -	return bcm_tx_set_expiry(op, &op->timer) ?
> -		HRTIMER_RESTART : HRTIMER_NORESTART;
> +	if (!bcm_tx_get_ival(op, &ival))
> +		return HRTIMER_NORESTART;
> +
> +	/* TX_TIMER_FORWARD: next expiry from the previous expiry (no drift by
> +	 * callback latency), missed periods are skipped, not sent as a burst.
> +	 * Default: next expiry relative to the current time.
> +	 */
> +	if (forward)
> +		hrtimer_forward_now(hrtimer, ival);
> +	else
> +		hrtimer_set_expires(hrtimer, ktime_add(ktime_get(), ival));
> +
> +	return HRTIMER_RESTART;
>  }

[Severity: Low]
Can forward go stale between the first lock acquisition and
bcm_tx_get_ival()?

A runtime TX_SETUP with SETTIMER and a non-zero interval (without
STARTTIMER) updates op->flags and the intervals without cancelling
op->timer, so it can interleave while bcm_can_tx() runs:

CPU0 (<softirq>)                    CPU1
bcm_tx_timeout_handler()
  spin_lock_bh(&op->bcm_tx_lock)
  forward =3D op->flags & ...
  spin_unlock_bh(&op->bcm_tx_lock)
  bcm_can_tx(op, NULL)
                                    bcm_tx_setup()
                                      spin_lock_bh(&op->bcm_tx_lock)
                                      op->flags =3D msg_head->flags
                                      spin_unlock_bh(&op->bcm_tx_lock)
                                      ...
                                      spin_lock_bh(&op->bcm_tx_lock)
                                      op->kt_ival2 =3D ...
                                      spin_unlock_bh(&op->bcm_tx_lock)
  bcm_tx_get_ival(op, &ival)
  if (forward)                      <-- uses stale TX_TIMER_FORWARD

This pairs the new interval with the old TX_TIMER_FORWARD setting for one
period, either violating the default one-interval gap after transmission
when clearing the flag or introducing a one-time phase shift when enabling
it.  Reading forward under the same op->bcm_tx_lock acquisition in
bcm_tx_get_ival() would avoid the mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261212162836.1156=
47-1-socketcan@hartkopp.net?part=3D1

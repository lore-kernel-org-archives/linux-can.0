Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798442859;
	b=rN9QRkYEkqzFgP2QNQMAQq4Ivm3OOXi4euMUWpA4V9T/2Zox35Fa6IGtdtys24SjcpqH
	 kxdxolvAYlUcBVYkHGgf6v4/N22VRyG1OyAqIEDsYG4LPGzAF5eLIGo0/o3SKgqnAx3pJ
	 rWHtAW/0G6Vm+ZNQ0j3itzU1qTdQdHdt9JHlNEsRK/+bHafUKS/3dtiYEVf1nv1Y9EbiY
	 zTJvP8THlK5f3/6UUAUUP0TEMRNprTD5KKL5Ajicws/cUoc8rd0Uxca2ehtDrEHmVI3Qg
	 m2rYncBZp82h6kbpX8MuLjxqFtDgD8XpWNYwow2RMegQMuC2UPf5Hxzelm3LTl1qlAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798442859;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0bJE8myR2rQQCBeJvRxB4NO9kv44WWWryOdLJCPMtpg=;
	b=wxUlsDVeXAMJZ8xfMfNu4g0jVE1SSEuE/SeQzM8JneQF3xpsOfVkI+sV2h11oBjmoOr+
	 5r+2MZgRyn9e0+h2kqNzqR9BDOeQrez6DtwKiAs/gChNw7LVztOE1wjkL6k6nkb7KFcT3
	 O1Fi025iyIxV4L+fYAdHhILULHTMJ6n/k64f6GXia8aX+LmvYmFAtNyov0GCYBlP+iO9R
	 tHEFTJxxdJ28XQJJFnmRHSw13dhKDgA4ibcyb4fPQQUpsrhjm3qC9AOrNYcPztKcmOsf4
	 EX+N6XFX+YecnFRFUzGzPYCtsKqDoql+hzZGC4Rfn6qaqWvQ1PgxPpTxHV8pjLlNlDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JRel4SOn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A53C6606A31F
	for <linux-can@vger.kernel.org>; Mon, 28 Dec 2026 07:27:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JRel4SOn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34E0F1F000D9;
	Mon, 28 Dec 2026 07:27:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798442859;
	bh=0bJE8myR2rQQCBeJvRxB4NO9kv44WWWryOdLJCPMtpg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=JRel4SOn2a4ir0S46QuecgxgXhjUlApfmjRwmT+235tCEq5cP3JSiLav6DfKi13d+
	 GyYea84tWGk64OAIVz1yhZcuKWbd9YrpEoaXclxYl6yjOtjqKvSGP4r5vOoEP6iDGP
	 IgUAWfpKS7XzbkW1BGp0uUq64BGHF3Cyv9SOLe2dXISm/9RA9Q3CUvBCTs6++rNM+e
	 E9b4Hk6EsSy8PW0L+am9p4RSZGwHL33zhdIeR5hg/oLjG/U2AMrMwTe4xN323Tdkgj
	 2scBDMZgi+UuHgjZMEb7Q9tuM1miBDt3FA/14eFvxDRkm7hIqnIfpT7GWzlhP+5tpm
	 P8zKyHyyDHPMA==
Message-ID: <sashiko-outbox-290113@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] can: j1939: transport: fix session leak when a timer is
 rescheduled
Reply-To: sashiko-reviews@lists.linux.dev
To: "Minjun Choi" <sbfmt06@gmail.com>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261228071354.239-1-sbfmt06@gmail.com>
References: <20261228071354.239-1-sbfmt06@gmail.com>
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
Date: Mon, 28 Dec 2026 07:27:38 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] can: j1939: AB-BA deadlock on PREEMPT_RT in
  j1939_tp_set_rxtimeout()
- [Medium] can: j1939: per-packet spinlock and hrtimer_cancel() wait
  latency
--

commit 4aec1d952c9655ff1071061ce775a7d808b968eb
Author: Minjun Choi <sbfmt06@gmail.com>

can: j1939: transport: fix session leak when a timer is rescheduled

This commit adds per-session txtimer_lock and rxtimer_lock spinlocks to
serialize hrtimer cancel and restart operations, and switches the data
packet receive path to cancel txtimer before rescheduling it.

> diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
> index fa30273df3263..f28204d17fb39 100644
> --- a/net/can/j1939/transport.c
> +++ b/net/can/j1939/transport.c
> @@ -721,13 +721,25 @@ void j1939_tp_schedule_txtimer(struct j1939_session=
 *session, int msec)
>  		      HRTIMER_MODE_REL_SOFT);
>  }
> =20
> -static inline void j1939_tp_set_rxtimeout(struct j1939_session *session,
> -					  int msec)
> +/* Received frames can be processed on several CPUs at once. Cancel and =
start
> + * have to be one step, or the reference of a queued timer is lost.
> + */
> +static void j1939_tp_reschedule_txtimer(struct j1939_session *session, i=
nt msec)
>  {
> +	spin_lock_bh(&session->txtimer_lock);
> +	j1939_session_txtimer_cancel(session);
> +	j1939_tp_schedule_txtimer(session, msec);
> +	spin_unlock_bh(&session->txtimer_lock);
> +}
> +
> +static void j1939_tp_set_rxtimeout(struct j1939_session *session, int ms=
ec)
> +{
> +	spin_lock_bh(&session->rxtimer_lock);
>  	j1939_session_rxtimer_cancel(session);
>  	j1939_session_get(session);
>  	hrtimer_start(&session->rxtimer, ms_to_ktime(msec),
>  		      HRTIMER_MODE_REL_SOFT);
> +	spin_unlock_bh(&session->rxtimer_lock);
>  }

[Severity: High]
Can this cause an ABBA deadlock on CONFIG_PREEMPT_RT?

Both session->txtimer and session->rxtimer use HRTIMER_MODE_REL_SOFT, so
on CONFIG_PREEMPT_RT they share cpu_base->softirq_expiry_lock held by
hrtimer_run_softirq().  Splitting into txtimer_lock and rxtimer_lock does
not avoid the inversion:

CPU0                              CPU1
----                              ----
lock(&cpu_base->softirq_expiry_lock)
                                  lock(&session->rxtimer_lock)
lock(&session->rxtimer_lock)
                                  lock(&cpu_base->softirq_expiry_lock)

 *** DEADLOCK ***

CPU0: hrtimer_run_softirq() -> j1939_tp_txtimer() ->
      j1939_session_tx_rts() -> j1939_tp_set_rxtimeout()
CPU1: j1939_tp_set_rxtimeout() -> j1939_session_rxtimer_cancel() ->
      hrtimer_cancel() -> hrtimer_cancel_wait_running()

On CONFIG_PREEMPT_RT this triggers a lockdep circular dependency splat
and can deadlock both CPUs if rxtimer finishes before CPU1 increments
timer_waiters and CPU0 runs txtimer next, stalling soft hrtimers on CPU0.

[ ... ]

> @@ -1972,7 +1983,7 @@ static void j1939_xtp_rx_dat_one(struct j1939_sessi=
on *session,
>  	} else if (do_cts_eoma) {
>  		j1939_tp_set_rxtimeout(session, 1250);
>  		if (!session->transmission)
> -			j1939_tp_schedule_txtimer(session, 0);
> +			j1939_tp_reschedule_txtimer(session, 0);
>  	} else {
>  		j1939_tp_set_rxtimeout(session, 750);
>  	}

[Severity: Medium]
Does holding rxtimer_lock and txtimer_lock across hrtimer_cancel() add
avoidable spin-wait latency on the per-packet softirq path?

j1939_xtp_rx_dat_one() calls j1939_tp_set_rxtimeout() on every non-final
frame and j1939_tp_reschedule_txtimer() at every CTS block boundary.
Holding the lock across hrtimer_cancel() stalls concurrent CPUs for the
entire running callback, such as j1939_session_tx_dat() sending a burst.

This adds lock contention and degrades softirq throughput and latency on
multi-CPU workloads.  For the coarse 250 ms to 10000 ms rxtimer, using
timer_list with mod_timer() would atomically update expiry and report
prior pending state without a per-session spinlock or cancel spin-wait.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228071354.239-=
1-sbfmt06@gmail.com?part=3D1

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876457;
	b=o7DTp3QeyhGCGsdRaJYeLevQA/A6q5VFCYpmwKNWCiMgTJohaNAgUReW06IMsAEVs7D3
	 9tfkMSAfkjtdnJxKVcGrmVtMMQ6fYD1aoj/GU2tx05CqMUU1ffWMxp0khuac3m7RC0fXd
	 Dt9wwbP7x0tHWfXxSA9ChROa8gjGuvWz+WoPC+0K7b+nvM1cz7Oz8gKWqc1CMl9Fxa0/O
	 goCBd8ld5AGNq3Q7VUCEvx/EenvRbH6kQu/IhHvyeWsinsitnEQUAhOpzK9yZGqzEc9ov
	 4NmxkUyUjYIVRbbauFznDy6UhDHooBwKOawujk1S3HOfxpgttg68zKxVyEk7wHGEcCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876457;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/+rYlRGa80jmdy6Pn5Ym++gMQrkiQqRtLpxpzAioim8=;
	b=t7cWPg3IWpYD+pmNU8+C/NOnnfOp/Qhwx23hvodEZC4cMY4nXzIalbxUGjib3UxfaNgw
	 tR8cqnwH5doQpaKiQreF9Na4N8upmeuezILNHPCHYqNdgWj/g0nirze5IVLGpPThRLkLQ
	 Rkuud1ua+rPegy0PtwU/FuYMydJcjZiBw+SbA2heJMMZYHrxn6DaF0zYNXKYog6/0ViTK
	 /2+BlUUEwtwtnZ2m4UsxwuVjv6pLqMZ4G792HtgECEqRSMtzimGHb9MZFNv++C181XEhb
	 RsJbPlMhdMTkp7o8RQuWgfa6FbISfXlgURV7QHvMlCzAXxoUCabZpSSalcNjWr+/Okw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nhFTXXr8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97CB8606A64E
	for <linux-can@vger.kernel.org>; Mon, 21 Dec 2026 18:07:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nhFTXXr8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CF291F000DC;
	Mon, 21 Dec 2026 18:07:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797876457;
	bh=/+rYlRGa80jmdy6Pn5Ym++gMQrkiQqRtLpxpzAioim8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=nhFTXXr87T/IVjKm+JWg5jr3u9MbOtt/UbSpE6wAaRKXV+cWz5t8+WjH+z5F7p62W
	 OLcJpt+0Jpf02yAskK4xu64Jy9Ca20/jN0q1hQarotvkL58Dp57C60905o5b+bmJaO
	 VT18EDoD3LseuAETPSlxwwFnoF/1DKnyADGQNNds2f1gdtjG7cdggNlCDyg0Fn5gnF
	 100fV4yakxs4eaxHc2WyxP3I0cXFq+Oal4ORCelVafM1xqle+J/M+QTUAz/Z8XXxlf
	 MbByquBuVxPDB6NjYgfx/fxzpASeKq6sCoa6Me8wV2pKDCBXZmlB26c1hBqMHOBcbj
	 y4MLVlMc4U5UA==
Subject: Re: [PATCH v3] can: j1939: fix "struct j1939_session" refcount leak
From: netdev-bot+sashiko@kernel.org
To: penguin-kernel@I-love.SAKURA.ne.jp
Cc: linux-can@vger.kernel.org, kuba@kernel.org
Date: Mon, 21 Dec 2026 18:07:36 +0000
Message-ID: <179787645684.3144.9209227092700192628@kernel.org>
In-Reply-To: <6e43fb1d-8e88-4590-8c0d-8467d7cdcc80@I-love.SAKURA.ne.jp>
References: <6e43fb1d-8e88-4590-8c0d-8467d7cdcc80@I-love.SAKURA.ne.jp>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new batch-consume refcount protocol lets a running timer
  callback take the reference that belongs to a later arming of the same…
- [Low] The new block comment in j1939_session_txtimer_cancel()
  (net/can/j1939/transport.c, lines 311-324) names a non-existent…

--

can: j1939: fix "struct j1939_session" refcount leak

This patch adds per-session counters (txtimer_refs and rxtimer_refs),
protected by global spinlocks. They count how many j1939_session_get()
calls were made for each hrtimer. The timer callbacks and successful
cancellations then drop all of the accumulated references in one batch,
which addresses a refcount leak in the do_cts_eoma path of
j1939_xtp_rx_dat_one().

Closes: https://lkml.kernel.org/r/179653427229.3144.15628492792888012475@kernel.org

> diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
> index fa30273df3263..26ca413ed9a17 100644
> --- a/net/can/j1939/transport.c
> +++ b/net/can/j1939/transport.c
> @@ -301,16 +301,55 @@ void j1939_session_put(struct j1939_session *session)
>  	kref_put(&session->kref, __j1939_session_release);
>  }
>  
> +/* Lock for protecting session->txtimer_refs. */
> +static DEFINE_SPINLOCK(txtimer_refs_lock);
> +/* Lock for protecting session->rxtimer_refs. */
> +static DEFINE_SPINLOCK(rxtimer_refs_lock);
> +
>  static void j1939_session_txtimer_cancel(struct j1939_session *session)
>  {
> -	if (hrtimer_cancel(&session->txtimer))
> -		j1939_session_put(session);
> +	/* Wait until this timer stops. Whether to consume refcounts for this timer depends on
> +	 * "whether this timer was active" and "whether this timer became active again".
> +	 *
> +	 * Case 1: If this timer was not active, the callback function or previous cancel
> +	 *         attempt already consumed refcounts. Therefore, this function does not
> +	 *         consume refcounts.
> +	 *
> +	 * Case 2: If this timer was active, and start_hrtimer() is not called again before
> +	 *         holding the lock, this function consumes refcounts.
> +	 *
> +	 * Case 3: If this timer was active, and start_hrtimer() is already called again before
> +	 *         holding the lock, the callback function or next cancel attempt will consume
> +	 *         refcounts. Therefore, this function does not consume refcounts.
> +	 */

[Severity: Low]
This isn't a bug, but the kernel has no start_hrtimer(). Should Case 2
and Case 3 refer to hrtimer_start()? That is what
j1939_tp_schedule_txtimer(), j1939_tp_set_rxtimeout() and
j1939_tp_rxtimer() call.

Case 3 also says the restart happened "before holding the lock", but the
code tests !hrtimer_active() under txtimer_refs_lock. If the timer was
re-armed and its callback had already finished before the lock was taken,
the consume branch runs with refs == 0. The comment doesn't cover that
case.

j1939_session_rxtimer_cancel() uses the same protocol but has no comment.

> +	if (hrtimer_cancel(&session->txtimer)) {
> +		int refs = 0;
> +
> +		spin_lock_bh(&txtimer_refs_lock);
> +		if (!hrtimer_active(&session->txtimer)) {
> +			refs = session->txtimer_refs;
> +			session->txtimer_refs = 0;
> +		}
> +		spin_unlock_bh(&txtimer_refs_lock);
> +		while (refs--)
> +			j1939_session_put(session);
> +	}
>  }

[ ... ]

> @@ -717,8 +756,11 @@ static int j1939_xtp_tx_abort(struct j1939_priv *priv,
>  void j1939_tp_schedule_txtimer(struct j1939_session *session, int msec)
>  {
>  	j1939_session_get(session);
> +	spin_lock_bh(&txtimer_refs_lock);
>  	hrtimer_start(&session->txtimer, ms_to_ktime(msec),
>  		      HRTIMER_MODE_REL_SOFT);
> +	session->txtimer_refs++;
> +	spin_unlock_bh(&txtimer_refs_lock);
>  }

[ ... ]

> @@ -1181,7 +1226,15 @@ static enum hrtimer_restart j1939_tp_txtimer(struct hrtimer *hrtimer)
>  		container_of(hrtimer, struct j1939_session, txtimer);
>  	struct j1939_priv *priv = session->priv;
>  	int ret = 0;
> +	int refs;
>  
> +	spin_lock_bh(&txtimer_refs_lock);
> +	refs = session->txtimer_refs;
> +	session->txtimer_refs = 0;
> +	spin_unlock_bh(&txtimer_refs_lock);
> +
> +	if (!refs)
> +		return HRTIMER_NORESTART;

[Severity: High]
Can this callback take the reference that belongs to a later arming of
the same txtimer?

__run_hrtimer() drops cpu_base->lock before it calls the callback, and
hrtimer_start() can enqueue the timer again while the callback is running.
j1939_xtp_rx_dat_one() re-arms txtimer from the CAN RX softirq without
cancelling it first:

	} else if (do_cts_eoma) {
		j1939_tp_set_rxtimeout(session, 1250);
		if (!session->transmission)
			j1939_tp_schedule_txtimer(session, 0);

That seems to allow this sequence:

CPU A (timer softirq)
__run_hrtimer()
  dequeues txtimer, base->running = txtimer
  j1939_tp_txtimer()
    (has not yet taken txtimer_refs_lock)

CPU B (CAN RX softirq)
j1939_xtp_rx_dat_one()
  j1939_tp_schedule_txtimer()
    j1939_session_get()
    hrtimer_start()            /* timer is queued again */
    session->txtimer_refs++    /* now 2 */

CPU A
    refs = session->txtimer_refs;   /* 2 */
    session->txtimer_refs = 0;
    ...
    j1939_session_put() twice
  return HRTIMER_NORESTART          /* timer stays queued */

After this, txtimer is queued with txtimer_refs == 0 and holds no session
reference.

j1939_session_destroy() frees the session with kfree() and never cancels
either hrtimer. Some paths also drop the remaining references without
cancelling txtimer, for example the WAITING_ABORT and J1939_SIMPLE
branches of j1939_tp_rxtimer().

If the session is freed on one of those paths, could the still-queued
txtimer fire on freed memory in __run_hrtimer() and j1939_tp_txtimer()?

Even without a free, the callback does the new arming's work early and
ignores the requested delay. The later expiry then returns early through
the !refs check.

The same window exists in the cancel-then-schedule sequences in
j1939_xtp_rx_cts_one() and j1939_xtp_rx_rts(), because the cancel and the
hrtimer_start() are not atomic.

j1939_tp_rxtimer() uses the same take-all logic. It is harder to hit
there because j1939_tp_set_rxtimeout() cancels first, but that cancel and
the following hrtimer_start() are not atomic either.

The cancel helpers check hrtimer_active() under the lock (Case 3 in the
comment above), but the callback does not. Should the callback leave the
refs of a re-queued timer for the next expiry or cancel? Checking
hrtimer_is_queued() under txtimer_refs_lock is one way to do that.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/6e43fb1d-8e88-4590-8c0d-8467d7cdcc80%40I-love.SAKURA.ne.jp

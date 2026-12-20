Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797754182;
	b=RZm0XX7pOF7yVm76J0PO6V58WVXiCkbIjhuc87b9Hrb6DKHwUPtY9Mc1JSsQRS5Ikavr
	 Ejb4ngIYY3isP3//vmGdSRchRhHRgittnOx4hkHIVAipnKC6v+Sg3ij0Vp8RO3Spy6gli
	 Kik6f5rQcAfPYZ9bp2mvuwVF3bbxKyZ8SkOS0jAPQympafw33OL5eLu2EmrOQKd4t8qUx
	 /unylRgegcuYQPoxx/j+31gO+nFbGjjpbeQEVl2XzWFOkWOwVHnONOOHMZr7GXadWB69e
	 B9knN18Sfma17y7ZCKlDCCemIRAjUrnMbNwhVowqDAuy2o8FqetbYeo0uqASLvqRTzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797754182;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=EbnboIBjpVCOgKl3Szm4aLqb5FWVWgWajOq1gEDAtSE=;
	b=PT6qiH7XJS8d2qDvl2cbMHqy8VPp1PjerZMzKMN6lYX+fBLT+PYDf+rjLwAugyz70676
	 yFJXLIMAWLBYRRloNtClWYTh6TcZ2HpHSjh9gcAT4H8qUFS0jJiY+DVWhKt3tAfirs9Ft
	 kIe6NCL8iuDd2etrs+UlybqwdIw0T5WbfZqdw7/P9CgSrpYd0g2PY9kfMV8qbGmRlWzz3
	 LlBEdAO285iqH/VYGl3a8h4JNfQ4Fmj4VcTcK7ZvzRZAE0eTVukrLBmXm4lxiDomCtHgk
	 6B4DXTlm42aD5irkKw7tOzr0AS26cWrBwB4Fi3Ql60ZPNOgZ8qD/CCzmhwVr+kPVJuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMthZH2T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDE69606A31A
	for <linux-can@vger.kernel.org>; Sun, 20 Dec 2026 08:09:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JMthZH2T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 470BA1F000D9;
	Sun, 20 Dec 2026 08:09:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797754182;
	bh=EbnboIBjpVCOgKl3Szm4aLqb5FWVWgWajOq1gEDAtSE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=JMthZH2THoTP3SbfEx3SJV3wBSctvRPf7pH+zJhd33Y+D7tJSu5Kt/nhzLYf9sanl
	 yTw5xczHi68/kTa2LuohNrrr1e3QbYMFryRQi7aPmKh/hwsgL94ILwV0mKOsfxTpxH
	 XYjMwU1YZq5WPAlilohUBYGXfbbvMd7wu5LTPpWvcwV19mVfvyZdAkTJUOH5MfEdBm
	 39XH/ocTUGDsC60kJxVMtx81JUGIqSEn4pJgF+Lv5Z8P6lqupyrQVkhuJiteXyTqaC
	 zoalz6rDXUlB0B8w7DRhG76SJB2mkbuXKuIBJ3TNnabH6O/wwUHbAasxBBg9vrMb8E
	 dPO6XJdQed6sg==
Subject: Re: [PATCH] can: j1939: fix "struct j1939_session" refcount leak
From: netdev-bot+sashiko@kernel.org
To: penguin-kernel@I-love.SAKURA.ne.jp
Cc: linux-can@vger.kernel.org, kuba@kernel.org
Date: Sun, 20 Dec 2026 08:09:41 +0000
Message-ID: <179775418177.3144.12389894397183612933@kernel.org>
In-Reply-To: <e1aa7e61-188d-47d0-b0bc-9213130fb187@I-love.SAKURA.ne.jp>
References: <e1aa7e61-188d-47d0-b0bc-9213130fb187@I-love.SAKURA.ne.jp>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 3 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new sequence in j1939_tp_schedule_txtimer()
  (net/can/j1939/transport.c:717-727) and j1939_tp_set_rxtimeout()…
- [High] This patch adds a new refcount leak when hrtimer_try_to_cancel()
  returns -1.
- [High] can: j1939: j1939_tp_rxtimer() double-cancels WAITING_ABORT
  session

--

can: j1939: fix "struct j1939_session" refcount leak

This commit fixes a j1939_session refcount leak in the do_cts_eoma path of
j1939_xtp_rx_dat_one(). The open-coded cancel-then-schedule pattern is
replaced by a get ref, hrtimer_try_to_cancel(), hrtimer_start(),
put-if-cancelled sequence inside j1939_tp_schedule_txtimer().
j1939_tp_set_rxtimeout() is changed to the same pattern.

Closes: https://lkml.kernel.org/r/179653427229.3144.15628492792888012475@kernel.org

> diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
> index fa30273df3263..d040138fdaf3c 100644
> --- a/net/can/j1939/transport.c
> +++ b/net/can/j1939/transport.c
> @@ -716,18 +716,27 @@ static int j1939_xtp_tx_abort(struct j1939_priv *priv,
>  
>  void j1939_tp_schedule_txtimer(struct j1939_session *session, int msec)
>  {
> +	int ret;
> +
>  	j1939_session_get(session);
> +	ret = hrtimer_try_to_cancel(&session->txtimer);
>  	hrtimer_start(&session->txtimer, ms_to_ktime(msec),
>  		      HRTIMER_MODE_REL_SOFT);
> +	if (ret == 1)
> +		j1939_session_put(session);
>  }

[Severity: High]
Can this still leak a session reference when two CPUs call
j1939_tp_schedule_txtimer() for the same session at the same time?

The commit message says the new sequence is needed "for we need to protect
from concurrent execution because this path is called with only RCU read
lock held". Nothing serializes the window between hrtimer_try_to_cancel()
and hrtimer_start(), though.

hrtimer_try_to_cancel() returns 0 without taking a lock when the timer is
not active. hrtimer_start() silently removes and re-enqueues a timer that
is already queued. With the txtimer inactive:

CPU0                                CPU1
j1939_session_get()
hrtimer_try_to_cancel() == 0
                                    j1939_session_get()
                                    hrtimer_try_to_cancel() == 0
hrtimer_start()
                                    hrtimer_start()
                                      /* displaces CPU0's enqueue */

Neither CPU sees ret == 1, so neither one puts. The single expiry in
j1939_tp_txtimer() drops only one of the two references taken.

The same thing happens if the timer was already pending with one
reference. CPU0 sees 1, CPU1 sees 0, both start the timer, and only the
original reference is dropped.

The do_cts_eoma path in j1939_xtp_rx_dat_one() that the commit message
names still runs both helpers under rcu_read_lock() only:

	} else if (do_cts_eoma) {
		j1939_tp_set_rxtimeout(session, 1250);
		if (!session->transmission)
			j1939_tp_schedule_txtimer(session, 0);

So two DT frames for one session handled on two CPUs (the fork() variant
described below the commit message) look like they can still leak a
reference. That reference pins the netdev through priv_dev_tracker, and
unregister_netdevice() keeps waiting on vcan0.

j1939_xtp_rx_cts_one() and j1939_xtp_rx_rts() reach this helper the same
way. Would this need real per-session serialization, rather than a new
order of the cancel and start calls?

>  
>  static inline void j1939_tp_set_rxtimeout(struct j1939_session *session,
>  					  int msec)
>  {
> -	j1939_session_rxtimer_cancel(session);
> +	int ret;
> +
>  	j1939_session_get(session);
> +	ret = hrtimer_try_to_cancel(&session->rxtimer);
>  	hrtimer_start(&session->rxtimer, ms_to_ktime(msec),
>  		      HRTIMER_MODE_REL_SOFT);
> +	if (ret == 1)
> +		j1939_session_put(session);
>  }

[Severity: High]
Does switching j1939_tp_set_rxtimeout() to hrtimer_try_to_cancel()
open a race between j1939_session_cancel() and a j1939_tp_rxtimer()
callback that is already running?

j1939_session_cancel() calls this helper with active_session_list_lock
held, and then moves the session to J1939_SESSION_WAITING_ABORT:

	if (session->state >= J1939_SESSION_ACTIVE &&
	    session->state < J1939_SESSION_WAITING_ABORT) {
		j1939_tp_set_rxtimeout(session,
				       J1939_XTP_ABORT_TIMEOUT_MS);
		__j1939_session_cancel(session, err);
	}

Before this patch, the rxtimer cancel here used hrtimer_cancel(). So
j1939_session_cancel() could not set J1939_SESSION_WAITING_ABORT and
drop the lock while j1939_tp_rxtimer() was still executing. Now the
helper returns at once with -1 from hrtimer_try_to_cancel().

j1939_tp_rxtimer() checks for J1939_SESSION_WAITING_ABORT without the
lock. It then takes active_session_list_lock and re-checks against a
different upper bound:

	if (session->state >= J1939_SESSION_ACTIVE &&
	    session->state < J1939_SESSION_ACTIVE_MAX) {
		...
		j1939_session_get(session);
		hrtimer_start(&session->rxtimer, ...);
		__j1939_session_cancel(session,
				       J1939_XTP_ABORT_TIMEOUT);
	}

J1939_SESSION_WAITING_ABORT sorts below J1939_SESSION_ACTIVE_MAX in
enum j1939_session_state, so this interleaving looks possible:

CPU0                                CPU1
j1939_tp_rxtimer()
  state == WAITING_ABORT? no
                                    j1939_session_cancel()
                                      list lock
                                      j1939_tp_set_rxtimeout()
                                        get, try_to_cancel() == -1
                                        hrtimer_start()
                                      __j1939_session_cancel()
                                        state = WAITING_ABORT
                                      list unlock
  list lock
  state < ACTIVE_MAX? yes
  j1939_session_get()
  hrtimer_start()
    /* displaces CPU1's enqueue */
  __j1939_session_cancel()

Nothing ever drops the reference CPU1 took. That reference pins
priv->ndev through priv_dev_tracker, so unregister_netdevice() keeps
waiting.

On top of the leak, session->err is overwritten with the timeout
error, a second abort frame goes out on the bus, and
j1939_sk_send_loop_abort() runs twice for the same session.

A remote CAN peer, or an unprivileged user on vcan, can drive this by
sending a frame that triggers j1939_session_cancel() while the rx
timeout is firing.

Should the locked re-check in j1939_tp_rxtimer() use
session->state < J1939_SESSION_WAITING_ABORT, to match
j1939_session_cancel()? Or should this be handled together with the
per-session serialization question raised for
j1939_tp_schedule_txtimer()?

[Severity: High]
What happens to the session reference when hrtimer_try_to_cancel() returns
-1 here?

hrtimer_try_to_cancel() returns -1 whenever the callback is running, even
if the callback has already re-enqueued the timer:

kernel/time/hrtimer.c:hrtimer_try_to_cancel() {
    ...
	if (!hrtimer_callback_running(timer)) {
		ret = remove_hrtimer(timer, base, HRTIMER_STATE_INACTIVE);
    ...
}

j1939_tp_rxtimer() re-arms the rxtimer while it is still running:

net/can/j1939/transport.c:j1939_tp_rxtimer() {
    ...
			j1939_session_get(session);
			hrtimer_start(&session->rxtimer,
				      ms_to_ktime(J1939_XTP_ABORT_TIMEOUT_MS),
				      HRTIMER_MODE_REL_SOFT);
    ...
}

Suppose an RX path such as j1939_xtp_rx_cts_one() or
j1939_xtp_rx_dat_one() calls j1939_tp_set_rxtimeout() on another CPU at
that moment. It takes a reference and sees -1. Its hrtimer_start() then
displaces the instance the callback enqueued, and nobody drops the
reference that instance owned. Two references end up held for one pending
timer.

The reverse order also leaks. The RX path enqueues while the callback is
running, and the callback's re-arm then displaces it.

Before this patch, j1939_session_rxtimer_cancel() used hrtimer_cancel().
That waits for the callback to finish, then removes the re-armed instance,
returns 1, and puts. Was this interleaving balanced before, and is it now
unbalanced?

The txtimer has the same problem. j1939_tp_txtimer() re-arms on -ENOBUFS
via j1939_tp_schedule_txtimer(session, 10 + get_random_u32_below(16)).
j1939_session_tx_dat() re-arms via j1939_tp_schedule_txtimer(session,
pdelay). Both run while the txtimer callback is executing.

A concurrent j1939_tp_schedule_txtimer() from j1939_xtp_rx_cts_one(),
j1939_xtp_rx_rts() or j1939_xtp_rx_dat_one() would see -1 in that state.
In j1939_xtp_rx_cts_one() and j1939_xtp_rx_rts(), the
j1939_session_txtimer_cancel() calls removed further down in this patch
used hrtimer_cancel(), which covered this case.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/e1aa7e61-188d-47d0-b0bc-9213130fb187%40I-love.SAKURA.ne.jp

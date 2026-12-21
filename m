Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797821272;
	b=vQIv7qUcyo4VjyKN42qmVSeflb7hiwoMHL2KLvxxnjpFnLyvXlGPRe8rrCP3fZpH30ds
	 ez9/s/8iMuPKq5mYDAWx7UHrk+ueU6YwPUXeQYe8zZSUWh+anWAIL7MtujURqyofF/jmK
	 x55C/LFmxNBVzMg6huwhZWsH4VjKSqglbCrRNQk0kjacCdzoYymhJS5jJ+FxUrP2qybCp
	 yszDUpWUGS4RUGlREvwxtQEoCPHNgdf4ZTgwRUlfRhf5WTOgkVGd5JSm7oKU4LeYcijFt
	 nRhEWKOlG61Sqn0yDgcAVn6I/HUKyEZx+4lSP2Aq/PfgcqZ4gnLLLhaNi/cM/ll149Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797821272;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=JZabZOHCDHHoo3Bur+/rSRGCGxuK1zjWv7Wc2nvF4Ls=;
	b=3fucS5kfIJS8SDUYwbGgdFkOM5Q0G0EJUSOqB7QnJp3ILiMM724Mnj4OSYWhTXbWBsDn
	 IOX7EitU8CPWemtg7TSRrWry+d8SvSS2agZHXeJ8ZzGxiUaxyaHc21r6By+lG6Vwz6YkA
	 lCUAhW8DyLQ7h21L07l7nz89MU+8CzscQj22R4aFqvXSRCUIRCW1pTZ5oqzRVwJ7rtgSG
	 hRw0ufrYRTIxvmvos5K/+Vl6wOWBpDM7RVV+7vwcUaoqJzJXaS8fYgYUvvPTHjOG/RG9+
	 UBdHo3FfHbQHZLrJOeT+pVRgjobUnVF4lNENZk+299De8ZRApjK7j+/dwVNIe4dk/mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JpVxSSMV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DB32606A31A
	for <linux-can@vger.kernel.org>; Mon, 21 Dec 2026 02:47:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JpVxSSMV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3FC61F000D9;
	Mon, 21 Dec 2026 02:47:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797821271;
	bh=JZabZOHCDHHoo3Bur+/rSRGCGxuK1zjWv7Wc2nvF4Ls=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=JpVxSSMV6cmAxG8qD76/mywzEGGuVEJlCVqzoBCFZHsm7U44tn92zccUGTwidabBJ
	 nc2sv05762qbPNmlvbTvoFJW7sAJfGeHv6XvF7F/kuD0gkBqqbW0a+yo4+LBriiSlM
	 liSsveF3CBzqgEJaH0bGt9i8yVujTgavCPPOD5FkuxCHAaDFNLg5ji/aUHoRPOOUPd
	 JJtH7lLuFz8PQgDxYKXuwJz8UUP5e1hXJ2uJcxdQSXoYt7bnaw3242zFs5DQv4X8F8
	 mJXRbj+GLH2RXXVlhWpKHeeXVi5qjrqpTE7fkU2G31h6vKGB8Il+Y2o25akg6w/VDi
	 hj1W8Gs8ygOuw==
Subject: Re: [PATCH v2] can: j1939: fix "struct j1939_session" refcount leak
From: netdev-bot+sashiko@kernel.org
To: penguin-kernel@I-love.SAKURA.ne.jp
Cc: linux-can@vger.kernel.org, kuba@kernel.org
Date: Mon, 21 Dec 2026 02:47:51 +0000
Message-ID: <179782127118.3144.8897299059859783079@kernel.org>
In-Reply-To: <27ef274e-456e-4634-ad20-20238313d831@I-love.SAKURA.ne.jp>
References: <27ef274e-456e-4634-ad20-20238313d831@I-love.SAKURA.ne.jp>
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

Critical: 0 · High: 1 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new re-arm helpers j1939_tp_schedule_txtimer() and
  j1939_tp_set_rxtimeout() in net/can/j1939/transport.c take a session…
- [Medium] can: j1939: rxtimer state race and duplicate RX_ABORT on
  session cancel

--

can: j1939: fix "struct j1939_session" refcount leak

This patch adds a per-session timer_lock. With it,
j1939_tp_schedule_txtimer() and j1939_tp_set_rxtimeout() take a session
reference only when hrtimer_try_to_cancel() did not cancel a pending
timer. The synchronous txtimer/rxtimer cancels in the RX paths are
dropped. j1939_tp_rxtimer() also no longer re-sends an abort for sessions
already in J1939_SESSION_WAITING_ABORT.

Closes: https://lkml.kernel.org/r/179653427229.3144.15628492792888012475@kernel.org

> diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
> index fa30273df3263..03e903966fcd0 100644
> --- a/net/can/j1939/transport.c
> +++ b/net/can/j1939/transport.c
> @@ -716,18 +716,23 @@ static int j1939_xtp_tx_abort(struct j1939_priv *priv,
>  
>  void j1939_tp_schedule_txtimer(struct j1939_session *session, int msec)
>  {
> -	j1939_session_get(session);
> +	spin_lock_bh(&session->timer_lock);
> +	if (hrtimer_try_to_cancel(&session->txtimer) != 1)
> +		j1939_session_get(session);
>  	hrtimer_start(&session->txtimer, ms_to_ktime(msec),
>  		      HRTIMER_MODE_REL_SOFT);
> +	spin_unlock_bh(&session->timer_lock);
>  }
>  
>  static inline void j1939_tp_set_rxtimeout(struct j1939_session *session,
>  					  int msec)
>  {
> -	j1939_session_rxtimer_cancel(session);
> -	j1939_session_get(session);
> +	spin_lock_bh(&session->timer_lock);
> +	if (hrtimer_try_to_cancel(&session->rxtimer) != 1)
> +		j1939_session_get(session);
>  	hrtimer_start(&session->rxtimer, ms_to_ktime(msec),
>  		      HRTIMER_MODE_REL_SOFT);
> +	spin_unlock_bh(&session->timer_lock);
>  }

[Severity: High]

Can these helpers still leak a session reference while the timer
callback is running?

hrtimer_try_to_cancel() returns -1 whenever the callback is running. That
includes the case where the callback has already re-queued the timer, and
then the queued instance is not removed:

kernel/time/hrtimer.c:hrtimer_try_to_cancel() {
    ...
	if (!hrtimer_callback_running(timer)) {
		ret = remove_hrtimer(timer, base, HRTIMER_STATE_INACTIVE);
    ...
}

__run_hrtimer() keeps base->running set for the whole fn() call, so -1
is returned for the full duration of the callback.

Both timers re-arm themselves from inside their own callbacks:

  - txtimer: j1939_tp_txtimer() on -ENOBUFS, and j1939_session_tx_dat()
    with pdelay.
  - rxtimer: j1939_tp_rxtimer() calls j1939_tp_set_rxtimeout(session,
    J1939_XTP_ABORT_TIMEOUT_MS). It then keeps running through
    __j1939_session_cancel(), the list unlock and j1939_sk_errqueue().

Consider this interleaving:

CPU A (rxtimer callback)
j1939_tp_rxtimer()
  j1939_tp_set_rxtimeout()
    hrtimer_try_to_cancel() == -1
    j1939_session_get()            <- ref A
    hrtimer_start()                <- timer queued
  __j1939_session_cancel()
  ...

CPU B (RX softirq, CTS/RTS/DAT frame from the peer)
j1939_xtp_rx_dat_one()
  j1939_tp_set_rxtimeout()
    hrtimer_try_to_cancel() == -1  <- callback still running on CPU A
    j1939_session_get()            <- ref B
    hrtimer_start()                <- replaces the queued instance

Only one expiry runs, and it drops only one of the two references.
Wouldn't the leftover reference keep the netdev_hold() tracker and the
j1939_priv alive? That gives the same "unregister_netdevice: waiting for
vcan0 to become free" hang this patch is meant to fix.

The reverse order leaks as well. If CPU B re-arms first while the
callback is running but has not re-armed yet, the callback's own re-arm
also gets -1 and takes another reference.

The RX callers are j1939_xtp_rx_cts_one(), j1939_xtp_rx_rts() and
j1939_xtp_rx_dat_one(), which includes the do_cts_eoma path named in the
commit message. A DAT frame for a session in WAITING_ABORT also reaches
j1939_tp_set_rxtimeout(), since the RX path does not check session
state.

Before this patch, j1939_tp_set_rxtimeout() called
j1939_session_rxtimer_cancel(), and j1939_xtp_rx_cts_one() and
j1939_xtp_rx_rts() called j1939_session_txtimer_cancel(). Both use
hrtimer_cancel(), which waits for the running callback and then returns
1 for the self-armed instance, so its reference was dropped.

Does removing those synchronous cancels make the CTS, RTS and rx-timeout
paths newly unbalanced in these interleavings?

timer_lock is not held while the callback runs, so a -1 return still
can't tell the two cases apart. Would this need, for example, a
hrtimer_is_queued() check under timer_lock after a -1 return, to tell
"running and already queued" (no new reference needed) from "running
and not queued"? Or does it need a different reference ownership scheme
than the != 1 check?

[ ... ]

> @@ -1284,13 +1289,10 @@ static enum hrtimer_restart j1939_tp_rxtimer(struct hrtimer *hrtimer)
>  	} else {
>  		j1939_session_list_lock(session->priv);
>  		if (session->state >= J1939_SESSION_ACTIVE &&
> -		    session->state < J1939_SESSION_ACTIVE_MAX) {
> +		    session->state < J1939_SESSION_WAITING_ABORT) {
>  			netdev_alert(priv->ndev, "%s: 0x%p: rx timeout, send abort\n",
>  				     __func__, session);
> -			j1939_session_get(session);
> -			hrtimer_start(&session->rxtimer,
> -				      ms_to_ktime(J1939_XTP_ABORT_TIMEOUT_MS),
> -				      HRTIMER_MODE_REL_SOFT);
> +			j1939_tp_set_rxtimeout(session, J1939_XTP_ABORT_TIMEOUT_MS);
>  			__j1939_session_cancel(session, J1939_XTP_ABORT_TIMEOUT);
>  		}
>  		j1939_session_list_unlock(session->priv);

[Severity: Medium]
Can j1939_session_cancel() now race with an rxtimer callback that has
already started, outside the window this new state check covers?
j1939_tp_set_rxtimeout() now uses hrtimer_try_to_cancel() instead of
waiting.

Before this patch, j1939_tp_set_rxtimeout() went through
j1939_session_rxtimer_cancel(). So j1939_session_cancel() waited for a
running j1939_tp_rxtimer() before it armed the
J1939_XTP_ABORT_TIMEOUT_MS timer and moved the session to
J1939_SESSION_WAITING_ABORT. Now nothing waits.

j1939_tp_txtimer() calls j1939_session_cancel() on its -EOVERFLOW and
default error paths without cancelling rxtimer first.

The narrowed < J1939_SESSION_WAITING_ABORT check only helps once the
callback is past the unlocked WAITING_ABORT test at the top of
j1939_tp_rxtimer(). Consider a normal rx timeout racing with the
txtimer error path:

CPU A (rxtimer callback, session ACTIVE)
j1939_tp_rxtimer()
  <not yet at the session->state == WAITING_ABORT test>

CPU B (txtimer callback, error path)
j1939_tp_txtimer()
  j1939_session_cancel()
    j1939_session_list_lock()
    j1939_tp_set_rxtimeout(session, J1939_XTP_ABORT_TIMEOUT_MS)
      hrtimer_try_to_cancel() == -1
      j1939_session_get(), hrtimer_start()
    __j1939_session_cancel()
      session->state = J1939_SESSION_WAITING_ABORT
    j1939_session_list_unlock()

CPU A
  session->state == J1939_SESSION_WAITING_ABORT   <- now true
  j1939_session_deactivate_activate_next()

The stale normal timeout is then handled as if the abort timeout had
expired:

  - "abort rx timeout" is logged.
  - The session is deactivated and the next queued session is
    activated right after the abort frame went out, not after
    J1939_XTP_ABORT_TIMEOUT_MS.
  - The abort rxtimer that CPU B just armed stays pending on a session
    that is now J1939_SESSION_DONE.

The window the patch does handle has a second problem. There CPU A
spins on active_session_list_lock while CPU B cancels. j1939_tp_rxtimer()
skips __j1939_session_cancel(), but after the unlock it still reaches
the unconditional j1939_sk_errqueue(session, J1939_ERRQUEUE_RX_ABORT).
j1939_session_cancel() has already queued J1939_ERRQUEUE_RX_ABORT for
the same session. Receivers of a session without session->sk therefore
get the notification twice.

The orphaned abort timer from the first case fires 500ms later with the
session in J1939_SESSION_DONE rather than WAITING_ABORT. For a TP/ETP
session it takes the same else branch and emits another spurious
RX_ABORT.

Moving the WAITING_ABORT test under active_session_list_lock alone does
not seem enough, since CPU B can finish before CPU A takes the lock. Is
there a way for j1939_tp_rxtimer() to detect that a newer arming has
superseded this expiry? For example, it could check hrtimer_is_queued()
under active_session_list_lock, which j1939_session_cancel() holds
while re-arming. A stale expiry would then just drop its reference.
And should J1939_ERRQUEUE_RX_ABORT only be queued when this callback
actually performed the cancel?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/27ef274e-456e-4634-ad20-20238313d831%40I-love.SAKURA.ne.jp

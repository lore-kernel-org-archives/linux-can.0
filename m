Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798836780;
	b=Itou9ied5mHBXN6gNQ0gvVK2MocwjBAMmXe1wZyxFbSG9DYjgusI9v8VusTU30LY1X+4
	 vqwGnXF8vTbWFpG2DxDW//KQVQF7eRCWy/BkYQm1IEHW6Wpv3CqVlNoW4SC3XjlxtYa7q
	 4c8r16raxy9TN6fs0DR54MlKlca5Bb1Cs6Mdf0FTORvJ6XDubL7ikHgofZJAbqebBoi4y
	 pYZSPozLqeCrRRAY1z/nBa/n0zmHcl8GLLv/+j+a42iFLNzeKwekuDhbDZaAeoHkgVRfd
	 cFxDHmmKr01oCZNadLb26AqQ/PcLXZ8HrDQ0Dlii9QInsvncmH7HumBjJVF1LWbfqbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798836780;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=S45vA2bhSuKRdjba/7jKop3l4XAeAZUh6v1gwBuCQcE=;
	b=WXKjRtsqSikFsQeKY5XJG6WU6A917KNPvr5V2JAreTfFD9gBaDyJBRzuE5bfwr5pxyG9
	 /EFvVAE7EjtXbGOwbrnDYiKPQC8Je1FLbQHqXEdS7RHLlUhN+OfPU9KYnSr+vSywDtDhR
	 jz1LinLOhL0X9eW5Fgx9Pp7xi+iB3hqv7wD/PyDaUtKYfwxyDLxo+5RZsXYHDlj9qEuuX
	 9uPaRxCg+c0X5+oEXreaglXdyEDBb6AjRM6E+K1HvK4VgdYtAotW0hk9BjEcUrxL2eD9v
	 3kAbNGSqabNgnWwHmg6IcghHu6jqvAm/48JFfx28pEwbzIb+rkRLqxgceHvmL5pWiZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fxoNEcbw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F21FE606A683
	for <linux-can@vger.kernel.org>; Fri,  1 Jan 2027 20:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fxoNEcbw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CD2E1F000C4;
	Fri,  1 Jan 2027 20:52:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798836779;
	bh=S45vA2bhSuKRdjba/7jKop3l4XAeAZUh6v1gwBuCQcE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fxoNEcbwtVote6hz8vw0XEha+IIUxSGQkow0Ey4iZe+pzZmWZ5p1XVgOQptR/3U53
	 IowW6B+z2xKID3DCF2EOTcACRFSXaMO/fxxyS3i+Z5KKOi3k5bKdd2ep1Pv8l8hZCG
	 QGnrFmrxW8Ta6yzmFmC9lf+Nh0wuW5O9IfAh4g2zfYX0QN/VN/ih2bL4Ql3a38pOSb
	 Knx3Th3zNOrEZkG7+mdLy1A+8he5HR4GvkqKjowgtuCKnpnc3g12C2NpIKpK/q9v+B
	 RvVIL0ZfRbNrkeguGL1QAEj0qEnHTzkAicPTeryGj5Nh/Si6X0CgRKZXpAACDmdtbI
	 YYiVRxRHnc2eQ==
Subject:
 Re: [PATCH v21 2/4] can: j1939: fix "struct j1939_session" refcount leak
From: netdev-bot+sashiko@kernel.org
To: penguin-kernel@I-love.SAKURA.ne.jp
Cc: robin@protonic.nl, o.rempel@pengutronix.de, kernel@pengutronix.de,
 socketcan@hartkopp.net, mkl@pengutronix.de, dev.kurt@vandijck-laurijssen.be,
 linux-can@vger.kernel.org, kuba@kernel.org
Date: Fri, 01 Jan 2027 20:52:58 +0000
Message-ID: <179883677895.3130.6558414257828514489@kernel.org>
In-Reply-To: <1ba6759c-77fa-4136-a61d-f8aed83d50f0@I-love.SAKURA.ne.jp>
References: <1ba6759c-77fa-4136-a61d-f8aed83d50f0@I-love.SAKURA.ne.jp>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] The three-case comment added in j1939_session_txtimer_cancel()
  (net/can/j1939/transport.c) makes ownership claims the code does not…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but a second error
  frame on a session already in J1939_SESSION_WAITING_ABORT strands that…
- [High] This problem wasn't introduced by this patch, but
  j1939_session_tx_dat() (net/can/j1939/transport.c) can send 7 bytes of…

--

can: j1939: fix "struct j1939_session" refcount leak

This commit makes txtimer and rxtimer in struct j1939_session hold at most
one session reference each, tracked by the new txtimer_has_ref and
rxtimer_has_ref flags. A per-session timer_lock serializes timer start and
cancel with updates to those flags. j1939_cancel_active_session() now also
deactivates the session before dropping its timer references.

Closes: https://lkml.kernel.org/r/179653427229.3144.15628492792888012475@kernel.org
Link: https://lkml.kernel.org/r/e1aa7e61-188d-47d0-b0bc-9213130fb187@I-love.SAKURA.ne.jp [1]

> diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
> index fa30273df3263..9167d87c8437c 100644
> --- a/net/can/j1939/transport.c
> +++ b/net/can/j1939/transport.c
> @@ -303,14 +303,47 @@ void j1939_session_put(struct j1939_session *session)
>  
>  static void j1939_session_txtimer_cancel(struct j1939_session *session)
>  {
> -	if (hrtimer_cancel(&session->txtimer))
> -		j1939_session_put(session);
> +	/* Wait until this timer stops. Whether to drop ref for this timer depends on
> +	 * "whether this timer was active" and "whether this timer became active again".
> +	 *
> +	 * Case 1: If this timer was not active, the callback function or previous cancel
> +	 *         attempt already dropped ref. Therefore, this function does not drop ref.
> +	 *
> +	 * Case 2: If this timer was active, and hrtimer_start() is not called again before
> +	 *         holding the lock, this function drops ref.
> +	 *
> +	 * Case 3: If this timer was active, and hrtimer_start() is already called again before
> +	 *         holding the lock, the callback function or next cancel attempt will drop ref.
> +	 *         Therefore, this function does not drop ref.
> +	 */
> +	if (hrtimer_cancel(&session->txtimer)) {
> +		bool put_ref = false;
> +
> +		spin_lock_bh(&session->timer_lock);
> +		if (session->txtimer_has_ref && !hrtimer_active(&session->txtimer)) {

[Severity: Low]
This isn't a functional problem, since the reference counting stays balanced,
but are Case 1 and Case 3 in this comment in j1939_session_txtimer_cancel()
(net/can/j1939/transport.c) accurate?

Case 1 says the reference was "already dropped" if the timer was not active.
A timer that was never armed had no reference to drop. The reference can also
still be held while another canceller is between hrtimer_cancel() and
timer_lock:

CPU A                               CPU B
hrtimer_cancel() returns 1
                                    hrtimer_cancel() returns 0
                                    txtimer_has_ref is still true
spin_lock_bh(&session->timer_lock)
drops the reference

Case 3 says this function does not drop the reference if hrtimer_start() was
called again before the lock is taken. With a second canceller it can:

CPU A                               CPU B
hrtimer_cancel() returns 1
                                    timer is restarted
                                    hrtimer_cancel() returns 1
spin_lock_bh(&session->timer_lock)
txtimer_has_ref is true and
hrtimer_active() is false
drops the reference

Could the comment instead say that, once hrtimer_cancel() has returned 1, the
reference is dropped if txtimer_has_ref is still set and the timer is inactive
when checked under timer_lock?

> +			session->txtimer_has_ref = false;
> +			put_ref = true;
> +		}
> +		spin_unlock_bh(&session->timer_lock);
> +		if (put_ref)
> +			j1939_session_put(session);
> +	}
>  }

[ ... ]

>  void j1939_session_timers_cancel(struct j1939_session *session)

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but can a
second bad frame on a session already in J1939_SESSION_WAITING_ABORT leave
that session on priv->active_session_list with no timer to deactivate it?

The error paths in j1939_xtp_rx_dat_one() and j1939_xtp_rx_cts_one()
(net/can/j1939/transport.c) both do this:

 out_session_cancel:
	...
	j1939_session_timers_cancel(session);
	j1939_session_cancel(session, ...);

The first call stops the pending abort rxtimer. j1939_session_cancel() then
re-arms it only if the session is not yet waiting for the abort:

	if (session->state >= J1939_SESSION_ACTIVE &&
	    session->state < J1939_SESSION_WAITING_ABORT) {
		j1939_tp_set_rxtimeout(session, J1939_XTP_ABORT_TIMEOUT_MS);
		__j1939_session_cancel(session, err);
	}

For a received BAM session, where session->sk is NULL, the sequence would be:

  1. A bad DAT frame, for example with skb->len != 8, arms rxtimer for the
     abort timeout and sets J1939_SESSION_WAITING_ABORT. No abort is sent for
     broadcasts, so no looped back abort can finish the session.

  2. Another bad DAT frame arrives before the timeout.
     j1939_session_get_by_addr_locked() does not filter on state, so it finds
     the same session. rxtimer is cancelled and not re-armed.

  3. The last J1939 socket is closed. __j1939_rx_release() in
     net/can/j1939/main.c unregisters the CAN receiver and calls
     j1939_priv_set(priv->ndev, NULL), so the netdev notifier can no longer
     reach j1939_cancel_active_session() for this session.

Would the session, j1939_priv and net_device references then never be
released, so that unregistering the interface waits forever with the same
"waiting for vcan0 to become free" message as in the commit message?

For a transmit session whose abort echo never arrives, can the same sequence
through j1939_xtp_rx_cts_one() stall the socket queue and make close() block
until a signal arrives?

j1939_xtp_rx_rts_session_active() already has a comment describing this lost
timer and forces deactivation there:

		} else if (session->state == J1939_SESSION_WAITING_ABORT) {
			/* Force deactivation for the receiver.
			...
			j1939_session_deactivate_activate_next(session);
		}

Do the DAT and CTS error paths need similar handling?

[ ... ]

> @@ -1181,6 +1224,7 @@ static enum hrtimer_restart j1939_tp_txtimer(struct hrtimer *hrtimer)
>  		container_of(hrtimer, struct j1939_session, txtimer);
>  	struct j1939_priv *priv = session->priv;
>  	int ret = 0;
> +	bool put_ref;
>  
>  	if (session->skcb.addr.type == J1939_SIMPLE) {
>  		ret = j1939_simple_txnext(session);

[Severity: High]
This isn't a bug introduced by this patch, but can j1939_session_tx_dat()
(net/can/j1939/transport.c), when run from this callback, send 7 bytes of
uninitialized heap memory onto the CAN bus?

It looks up se_skb once, then re-reads session->pkt.tx on every iteration:

	while (session->pkt.tx < pkt_end) {
		...
		offset = (session->pkt.tx * 7) - se_skcb->offset;
		len =  se_skb->len - offset;
		if (len > 7)
			len = 7;

		if (offset + len > se_skb->len) {
		...
		memcpy(&dat[1], &tpdat[offset], len);

Meanwhile j1939_xtp_rx_cts_one() on another CPU can overwrite pkt.tx with a
value taken from the peer's CTS, before it stops txtimer:

	/* TODO: do not set tx here, do it in txtimer */
	session->pkt.tx = session->pkt.tx_acked;
	...
		j1939_session_txtimer_cancel(session);
		j1939_tp_schedule_txtimer(session, 0);

Suppose the callback is sending from the second or a later skb of an ETP
message, and the CTS leaves pkt.tx one packet before the start of that skb at
the top of the loop. Then offset is -7 and len is clamped to 7.

Since len is unsigned, offset + len wraps to 0 and the bounds check passes.
Would memcpy() then read the 7 bytes in front of skb->data?

Those bytes are in the headroom reserved by j1939_sk_alloc_skb() in
net/can/j1939/socket.c, which is never initialized:

	skb_reserve(skb, offsetof(struct can_frame, data));

Would it help to read pkt.tx once per iteration and reject a negative offset,
or to stop txtimer before j1939_xtp_rx_cts_one() updates pkt.tx?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/0416ef03-7d6c-40bc-9c78-d83b57a9ded7%40I-love.SAKURA.ne.jp

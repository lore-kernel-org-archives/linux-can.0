Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109840;
	b=BHad0dor9sd0Pd7/DZiKsyNbx83Oq1EA97f+RPaGBLqbOVTiDKPisU0GLgR2ZVrF9tHQ
	 dbdwTH2b0FKAC1JstLYG5lbG3FKMwfV3XzbFaT5oef52D45pV4q11As/iCDv2yMrzR+jP
	 s4JreXlldjyD9SD7rxl0IIjXUmgI1qTXCjzZI+Trqv/E5wVSxncu5GRpG41zYQN6s5crO
	 WwMnda8NdtqPv3MA4rtSfDWF37bL5lbRWUPk1vNhiYho2Zbx+PuKwWD9wY1xLG8qfD7tJ
	 CRkwcYWmosaXAKPrdPDr95zgvYMiY0ccLhJeF5Sn0HS8dOjEDDa4eAB3BWnK+KosNbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109840;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=rvOLpJwGUKPvii5sErhPNWHPGcQroCtzumSVZxMhEBU=;
	b=2D3eY85n1lpMxCwx7NBLpVPaKYLRXzsRWCA/OUgCnFLNOjLRMSqLf7JhHn0dCgWI6IEo
	 VD+MVXHYmCYJBqJYE9BX6+SV/5uKp12KJLk9cxwzIU/F9O0iwqo02Mfcs1lq4A9FldHuT
	 1vntzHCtqS5PMoRd7jBlaEahsRljcmHF4xrIjLxWSgDAlsFSdyaAx6RNEJYDXyEjkLajw
	 lkEqZHVpr8G2oK37qMNEd4u1qQHTLETWb6kicgtzmqG3/FjZ+AX6MTFjF07ZjEpuVMZ2M
	 gaA6o98AThWoLxbIQiJxy5j8u/qkz5JdmZSHekRQW6G+0UCfY+OHSZtHo55MG5l0Jsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TDMOQZS4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60984606A31A;
	Thu, 24 Dec 2026 10:57:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TDMOQZS4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 678F61F000DD;
	Thu, 24 Dec 2026 10:57:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798109839;
	bh=rvOLpJwGUKPvii5sErhPNWHPGcQroCtzumSVZxMhEBU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TDMOQZS4OZZFFdSz8wY8LB8pT2fyP75B7Gbpk7a3p7QYrE0GjvvbNATJruKJKhtuy
	 8O3xJrRfvHVe6Bv92PA+d5rKsF50eRM7QDF8qagxx1kkT94T3FbWlYqMzLmdYqbk1v
	 Rq97HYmodte4ZiRZKbPZ1wFELiNM2MN7vHl9V27ulAM9xr3DIk4mOuIj7uctiTaPh9
	 1ym+n6lClwfkZFLOcH8tC6+RoV/m9nawe9sPdqzrJO2tChWQ1bTMdV2jXrDv4yLwGk
	 s1t7iJ3FDJmtjitAOxHitx0dFQskV5e6bDMFD9Jb5LFR3p8Mi9+j+ggSlu9NcMvRAP
	 rNvJ6zNQFmmcA==
Subject: Re: [PATCH can-next v2 04/14] can: j1939: socket: keep the result of
 a completed session
From: netdev-bot+sashiko@kernel.org
To: o.rempel@pengutronix.de
Cc: mkl@pengutronix.de, socketcan@hartkopp.net, robin@protonic.nl,
 shuah@kernel.org, penguin-kernel@I-love.SAKURA.ne.jp,
 linux-can@vger.kernel.org, linux-kselftest@vger.kernel.org,
 kernel@pengutronix.de, kuba@kernel.org
Date: Thu, 24 Dec 2026 10:57:18 +0000
Message-ID: <179810983899.3130.16241110648418051254@kernel.org>
In-Reply-To: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-4-e3a5f622780f@pengutronix.de>
References: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-4-e3a5f622780f@pengutronix.de>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 1 (2) · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] j1939_sk_queue_drop_all() (net/can/j1939/socket.c:146-147)
  keeps the result only of sessions that are DONE with err == 0.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but netdev down
  can leave a J1939 send session stuck as ACTIVE with no timer running.
- [Medium] This problem wasn't introduced by this patch, but a simple (<=
  8 byte) send session that is waiting for its echo when the interface…
- [Medium] This problem wasn't introduced by this patch, but the writers
  of session->err disagree on its sign.
- [Low] This problem wasn't introduced by this patch, but
  Documentation/networking/j1939.rst says in three places (lines 756,…

--

can: j1939: socket: keep the result of a completed session

This commit stops j1939_sk_queue_drop_all() from setting an error on a send
session that already completed without error but is still first in the socket
queue. Sessions that are not done, or that already carry an error, still get
the new error.

> diff --git a/net/can/j1939/socket.c b/net/can/j1939/socket.c
> index fafa9cd7902c2..a36030340ffd2 100644
> --- a/net/can/j1939/socket.c
> +++ b/net/can/j1939/socket.c
> @@ -143,7 +143,8 @@ static void j1939_sk_queue_drop_all(struct j1939_priv *priv,
>  				 sk_session_queue_entry) {
>  		list_del_init(&session->sk_session_queue_entry);
>  		spin_lock_bh(&session->lock);
> -		session->err = err;
> +		if (session->state != J1939_SESSION_DONE || session->err)
> +			session->err = err;

[Severity: Medium]
Can this replace the real abort reason of a session that had already failed
before the netdev went down?

The commit message says:

    An aborted session still gets the new error, so netdev down reports
    ENETDOWN.

That fits sessions aborted by the netdev going down. The session->err test
in j1939_sk_queue_drop_all() can't tell the ESHUTDOWN placeholder set by
j1939_cancel_active_session() from an earlier, genuine abort reason.

For example, when a peer abort arrives, j1939_xtp_rx_abort_one() in
net/can/j1939/transport.c does:

	session->err = j1939_xtp_abort_to_errno(priv, abort);
	...
	next = j1939_session_deactivate(session);

abort_unlock:
	spin_unlock_bh(&session->lock);
	if (next)
		j1939_sk_queue_activate_next(session);

If NETDEV_DOWN runs j1939_sk_queue_drop_all() after the unlock and before
j1939_sk_queue_activate_next(), the session is done with a non-zero err, so
the mapped errno becomes ENETDOWN. This is the same window the patch closes
for successful sessions. An interrupted j1939_sk_release() would replace the
errno with ESHUTDOWN instead.

A session in J1939_SESSION_WAITING_ABORT is also affected. After a protocol
timeout it stays queued for J1939_XTP_ABORT_TIMEOUT_MS with EHOSTUNREACH in
session->err. On NETDEV_DOWN, j1939_cancel_active_session() overwrites that
first:

		if (j1939_session_deactivate(session))
			session->err = ESHUTDOWN;

and j1939_sk_queue_drop_all() then turns it into ENETDOWN.

Documentation/networking/j1939.rst describes session->err as "the specific
reason for the abort" for J1939_EE_INFO_TX_ABORT. Should an existing abort
reason be kept both here and in j1939_cancel_active_session()?

[Severity: High]
This is a pre-existing issue, but can this loop in j1939_sk_queue_drop_all()
unlink a session that is still active and leave it with no timer running?

j1939_netdev_notify() in net/can/j1939/main.c uses two separate steps, with
no lock held across both:

	case NETDEV_DOWN:
		j1939_cancel_active_session(priv, NULL);
		j1939_sk_netdev_event_netdown(priv);

With session A finishing and a TP or ETP session B queued behind it on the
same socket:

CPU1
j1939_xtp_rx_eoma_one()
   A is deactivated, session->lock is dropped

CPU0
j1939_netdev_notify()
   j1939_cancel_active_session()
      finds nothing, A is off the active list and B is still new

CPU1
j1939_sk_queue_activate_next()
   j1939_session_activate(B)
   j1939_tp_schedule_txtimer(B)

CPU0
j1939_sk_netdev_event_netdown()
   j1939_sk_queue_drop_all()
      B is unlinked and gets ENETDOWN, but stays on active_session_list

When the txtimer of B fires, can_send() returns -ENETDOWN.
j1939_session_tx_rts() then returns before it starts the rxtimer:

	ret = j1939_tp_tx_ctl(session, false, dat);
	if (ret < 0)
		return ret;

j1939_tp_txtimer() only breaks out of the switch for -ENETDOWN, because it
relies on j1939_cancel_active_session() for the cleanup. In this
interleaving, that call has already run.

Session B then keeps skb_pending non-zero, so close() blocks in
j1939_sk_release():

	if (wait_event_interruptible(jsk->waitq,
				     !j1939_sock_pending_get(&jsk->sk))) {

The leaked session also blocks new TP/ETP sends between the same addresses.
This lasts until another NETDEV_DOWN or NETDEV_UNREGISTER event, or until a
signal interrupts the release.

If the interface comes back up before the txtimer fires, B can instead
complete and still be reported as aborted with ENETDOWN. The new
J1939_SESSION_DONE check doesn't cover that, because B was active when the
queue was drained.

Would it make sense to deactivate still-active sessions while draining the
queue, or to cancel active sessions again after the queues are drained?

[Severity: Medium]
This isn't a bug introduced by this patch, but is ENETDOWN also expected for
a simple (<= 8 byte) session that is waiting for its echo when the interface
goes down?

After a successful send, j1939_simple_txnext() in net/can/j1939/transport.c
requests activation of the next session:

	j1939_sk_errqueue(session, J1939_ERRQUEUE_TX_SCHED);
	*next = true;

j1939_tp_txtimer() then calls j1939_sk_queue_activate_next(), which unlinks
the simple session from sk_session_queue. The session stays on the active
list until the echo arrives.

If NETDEV_DOWN comes before the echo, j1939_cancel_active_session() sets
ESHUTDOWN. j1939_sk_queue_drop_all() is the only place that converts this to
ENETDOWN, and it never visits the session. The sender gets a TX_ABORT with
ee_errno set to ESHUTDOWN.

The error code section of Documentation/networking/j1939.rst maps interface
down to ENETDOWN. It says it lists all potential error codes, but ESHUTDOWN
isn't there.

Could the netdev down path report ENETDOWN for these sessions as well?

[Severity: Medium]
This is a pre-existing issue, but should all writers of session->err agree on
its sign?

j1939_sk_queue_drop_all(), j1939_cancel_active_session() and
j1939_xtp_abort_to_errno() use positive values. These places store negative
ones:

net/can/j1939/transport.c:j1939_tp_rxtimer()
	session->err = -ETIME;

net/can/j1939/transport.c:j1939_tp_txtimer()
	session->err = -ENETUNREACH;
	...
	session->err = ret;

net/can/j1939/socket.c:j1939_sk_queue_activate_next_locked()
	first->err = -EBUSY;

__j1939_sk_errqueue() in net/can/j1939/socket.c copies the value unchanged
into the __u32 uAPI field:

	serr->ee.ee_errno = session->err;

When a simple session gets no echo within the echo timeout, user space reads
(__u32)-ETIME, and a check such as ee_errno == ETIME fails. The -ENETUNREACH
and -EBUSY cases reach the same assignment.

Can the sign be normalized, either in these writers or in
__j1939_sk_errqueue()?

[Severity: Low]
This isn't a bug introduced by this patch, but the documentation names the
wrong field for the session->err value that is set here.

Documentation/networking/j1939.rst says this for both J1939_EE_INFO_TX_ABORT
and J1939_EE_INFO_RX_ABORT:

    The corresponding error code is stored in ``serr->ee_data``

and repeats it further down:

    kernel sets ``serr->ee_data`` to the error stored in ``session->err``.

__j1939_sk_errqueue() in net/can/j1939/socket.c stores the error in ee_errno
for both abort types, and uses ee_data only for the session key:

	serr->ee.ee_errno = session->err;
	...
	if (tsflags & SOF_TIMESTAMPING_OPT_ID)
		serr->ee.ee_data = session->tskey;

A program written from this text would read the session key, or zero, as the
abort reason. Should these three places say serr->ee_errno instead?

>  		spin_unlock_bh(&session->lock);
>  		j1939_session_put(session);
>  	}

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f%40pengutronix.de

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798836781;
	b=R1wtZXnb4udyvvniwmdcGbwDMK7whN7DS2oifF9XCDd5GQxWydVTH8taEtsysJcyE1/e
	 xxW3rEamsrqZehJN2bdmMTxvUcapEM00dbFhWJnHbIQx42rBWwTIN+5ArP/VMyppVPGvD
	 aDeh2prEiTXhar0IpMMqMx8b5R9dg7haRcn/wJUWXqbJ0gjxVTpLeM3up/mgj3/tTCxEd
	 LhD0NXLpVUzmgG+UfF6T54XOZpIcKLY13qEIpV3jGkninxFqpQDhVUtI5G+VC1V1gm5S4
	 NmbjiqVuUvsnVeE/NFgis/4owKwy/JTsJPAwjqxti1lurVUzkzb+BgMSxHF8PBlcyVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798836781;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Q5arOlTlxyv8OoWxW//DQhfm/Skajn24R4mxpyKNry4=;
	b=wou23HGQA247ADcv8VWlKFhofUSa9m0BU26XCnOZPcDVjCYSA7DlwQhxUq+yjAORvA/v
	 XZPT7rrzlSBr92aMH8+hbFYzR8V5ccTpWFfoL1p+zEXn/B5Z7AeIFqmtdF3aBGiOXlqen
	 L+3CCuCI83H8kDP8/lxgbfp4MpRHbWmZAn2OVCRKgyzuXDkXKJkI4+pQUAgtDUCNNgcWw
	 LoW1BvLj5i608hqpKKCA9y6cYLHUbiltem4EiZqUltWrlKCvrc7SlF0J77uugowrb+ZsV
	 5MUahKl+Wqn9/cWx8GoAsl/J+JFPetcA2/Rk8v3jYmRLKghuK6hnxFHRre3UuM4MakA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TSHCCYeh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 508CD606A689
	for <linux-can@vger.kernel.org>; Fri,  1 Jan 2027 20:53:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TSHCCYeh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 687B91F000CA;
	Fri,  1 Jan 2027 20:53:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798836780;
	bh=Q5arOlTlxyv8OoWxW//DQhfm/Skajn24R4mxpyKNry4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TSHCCYehpdXgT8+zqZ3/0uzDiZv2QOvVlL/LHyoKrbMEGw2wvoKaPWpJcABwG6cle
	 82wkxsRMb094k2CWngphRqVsLxAcHM0a68gUQXb/QnjPHKRcIkjnJ6mdG5Y4yW+xz1
	 s/O8Cw96MHYMpcseMCK5rwEwDNXs/7pxWmiglIhnj8nICTRS+DffXurgZt7G23GL36
	 SFBQMzQyR6ZgE8zDCDMACoyDlubBBfG5P713QsuUAOEsDP+WNEEWvSI5q78k0cTATf
	 oSxI0aa044tcqyT50BQuEmELhf5JZeyyFedxFC6lvYAWGxvfhQ3xEYrCKl+ua1pwfw
	 GsTUB4p2rIRkQ==
Subject: Re: [PATCH v21 4/4] can: j1939: fix possibility of deadlock in
 j1939_tp_set_rxtimeout()
From: netdev-bot+sashiko@kernel.org
To: penguin-kernel@I-love.SAKURA.ne.jp
Cc: robin@protonic.nl, o.rempel@pengutronix.de, kernel@pengutronix.de,
 socketcan@hartkopp.net, mkl@pengutronix.de, dev.kurt@vandijck-laurijssen.be,
 linux-can@vger.kernel.org, kuba@kernel.org
Date: Fri, 01 Jan 2027 20:53:00 +0000
Message-ID: <179883678001.3130.9101441416274096352@kernel.org>
In-Reply-To: <f62b39df-19a2-4c16-bcfc-9668d74055db@I-love.SAKURA.ne.jp>
References: <f62b39df-19a2-4c16-bcfc-9668d74055db@I-love.SAKURA.ne.jp>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 (1) · Medium: 1 · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] With j1939_session_rxtimer_cancel() removed from
  j1939_tp_set_rxtimeout() (net/can/j1939/transport.c),…
- [Low] j1939_tp_rxtimer() (net/can/j1939/transport.c) now skips the
  abort when another context has already moved the session to…
- [Low] can: j1939: j1939_tp_rxtimer() open-codes
  j1939_tp_set_rxtimeout()

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but a node on the
  CAN bus can strand a J1939 session in J1939_SESSION_WAITING_ABORT with…

--

can: j1939: fix possibility of deadlock in j1939_tp_set_rxtimeout()

This commit removes the j1939_session_rxtimer_cancel() call from
j1939_tp_set_rxtimeout(), so that hrtimer_cancel() is no longer called with
active_session_list_lock held while j1939_tp_rxtimer() waits for that lock.
It also narrows the state check in j1939_tp_rxtimer() to match
j1939_session_cancel(), so that the abort message is sent only once.

Link: https://netdev-ai.bots.linux.dev/sashiko/#/patchset/ac9afcc0-34af-42a2-9d94-5454fbb06c57@I-love.SAKURA.ne.jp

> diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
> index 9167d87c8437c..842717246e1d1 100644
> --- a/net/can/j1939/transport.c
> +++ b/net/can/j1939/transport.c
> @@ -762,7 +762,6 @@ void j1939_tp_schedule_txtimer(struct j1939_session *session, int msec)
>  static inline void j1939_tp_set_rxtimeout(struct j1939_session *session,
>  					  int msec)
>  {
> -	j1939_session_rxtimer_cancel(session);

[Severity: Medium]
With this cancel removed, can j1939_session_cancel() set
J1939_SESSION_WAITING_ABORT while an older j1939_tp_rxtimer() callback is
still running for the ordinary rx timeout?

The first check in j1939_tp_rxtimer() is done without a lock, and it assumes
that the current expiry belongs to the abort timer:

net/can/j1939/transport.c:j1939_tp_rxtimer() {
    ...
	if (session->state == J1939_SESSION_WAITING_ABORT) {
		netdev_alert(priv->ndev, "%s: 0x%p: abort rx timeout. Force session deactivation\n",
			     __func__, session);

		j1939_session_deactivate_activate_next(session);
    ...
}

j1939_tp_txtimer() calls j1939_session_cancel() without cancelling rxtimer
first, both for -EOVERFLOW and for the default error case (for example
-ENOMEM). That seems to allow this sequence:

CPU0                                CPU1
j1939_tp_rxtimer()
  /* ordinary rx timeout,
     state not read yet */
                                    j1939_tp_txtimer()
                                      j1939_session_cancel()
                                        j1939_tp_set_rxtimeout()
                                          hrtimer_start(500 ms)
                                        __j1939_session_cancel()
                                          state = WAITING_ABORT
  state == WAITING_ABORT
  j1939_session_deactivate_activate_next()

In this case the session is deactivated without the
J1939_XTP_ABORT_TIMEOUT_MS wait, and the next queued session of the same
socket is activated early.

Could a late echo of the abort frame then match that new session by address,
direction and PGN in j1939_xtp_rx_abort_one(), and abort an unrelated
transfer?

The newly armed rxtimer also stays queued on a session that is already done,
which delays its release by up to 500 ms.

Before this patch the same interleaving ended in the deadlock being fixed
here. Would it work to make the WAITING_ABORT decision under
active_session_list_lock and timer_lock, and skip the forced deactivation if
rxtimer has been queued again?

>  	spin_lock_bh(&session->timer_lock);
>  	if (!session->rxtimer_has_ref) {
>  		session->rxtimer_has_ref = true;
> @@ -1336,7 +1335,7 @@ static enum hrtimer_restart j1939_tp_rxtimer(struct hrtimer *hrtimer)
>  	} else {
>  		j1939_session_list_lock(session->priv);
>  		if (session->state >= J1939_SESSION_ACTIVE &&
> -		    session->state < J1939_SESSION_ACTIVE_MAX) {
> +		    session->state < J1939_SESSION_WAITING_ABORT) {

[Severity: Low]
This isn't a bug, but can the open-coded timer start in this block now
be replaced by a call to j1939_tp_set_rxtimeout()?

Before this patch, j1939_tp_rxtimer() could not use that helper, because
j1939_tp_set_rxtimeout() called j1939_session_rxtimer_cancel(), and the
resulting hrtimer_cancel() on rxtimer would have waited for its own
callback to finish.

With that call removed, the helper does exactly what is open-coded here:

net/can/j1939/transport.c:j1939_tp_rxtimer() {
    ...
			spin_lock_bh(&session->timer_lock);
			if (!session->rxtimer_has_ref) {
				session->rxtimer_has_ref = true;
				j1939_session_get(session);
			}
			hrtimer_start(&session->rxtimer,
				      ms_to_ktime(J1939_XTP_ABORT_TIMEOUT_MS),
				      HRTIMER_MODE_REL_SOFT);
			spin_unlock_bh(&session->timer_lock);
    ...
}

Keeping two copies of the rxtimer_has_ref and timer_lock handling means
that a later change to the refcounting rules has to be made in both
places, and missing one of them could leak or underflow the session
reference.

Could this become the following, which would also match what
j1939_session_cancel() already does under the same state check?

			j1939_tp_set_rxtimeout(session,
					       J1939_XTP_ABORT_TIMEOUT_MS);
			__j1939_session_cancel(session, J1939_XTP_ABORT_TIMEOUT);

[Severity: Low]
Should the userspace notification in j1939_tp_rxtimer() follow the same
condition? The abort is now skipped when another context has already moved
the session to WAITING_ABORT, but the code after the unlock still reports it:

net/can/j1939/transport.c:j1939_tp_rxtimer() {
    ...
		j1939_session_list_unlock(session->priv);

		if (!session->sk)
			j1939_sk_errqueue(session, J1939_ERRQUEUE_RX_ABORT);
    ...
}

If this callback loses the race for active_session_list_lock against
j1939_session_cancel() on a receiver session, for example one called from
j1939_tp_txtimer() after -ENOMEM, both contexts queue
J1939_EE_INFO_RX_ABORT for the same abort.

The callback also reports the abort when it fires on a session that is
already done.

j1939_session_cancel() has the same ungated notification outside its own
state check. Could the decision made under the lock be kept in a local flag
and used to gate the notification in both functions?

>  			netdev_alert(priv->ndev, "%s: 0x%p: rx timeout, send abort\n",
>  				     __func__, session);
>  			spin_lock_bh(&session->timer_lock);

[Severity: High]
This is a pre-existing issue and was not introduced by this patch, but can a
node on the CAN bus leave a session in J1939_SESSION_WAITING_ABORT with no
timer pending, by sending two malformed frames within the 500 ms abort
window?

The error paths in j1939_xtp_rx_dat_one() and j1939_xtp_rx_cts_one() cancel
both timers unconditionally:

net/can/j1939/transport.c:j1939_xtp_rx_dat_one() {
    ...
 out_session_cancel:
	kfree_skb(se_skb);
	j1939_session_timers_cancel(session);
	j1939_session_cancel(session, abort);
	j1939_session_put(session);
}

while j1939_session_cancel() arms rxtimer again only if the session is not
yet waiting for the abort:

net/can/j1939/transport.c:j1939_session_cancel() {
    ...
	if (session->state >= J1939_SESSION_ACTIVE &&
	    session->state < J1939_SESSION_WAITING_ABORT) {
		j1939_tp_set_rxtimeout(session, J1939_XTP_ABORT_TIMEOUT_MS);
		__j1939_session_cancel(session, err);
	}
    ...
}

For a broadcast receiver session, two consecutive TP.DT frames with a length
other than 8 appear to be enough:

first short TP.DT
  j1939_session_timers_cancel()
  j1939_session_cancel()
    arms the 500 ms abort timer, state = WAITING_ABORT

second short TP.DT within 500 ms
  j1939_session_timers_cancel()
    removes the abort timer
  j1939_session_cancel()
    state is already WAITING_ABORT, timer is not armed again

__j1939_session_cancel() sends no abort for broadcast sessions, so no echoed
abort can clean up the session either.

The session then stays on priv->active_session_list and keeps its references
on j1939_priv and the net_device. While it is stuck, a BAM or RTS with a
different PGN from the same address pair is rejected with -EBUSY.

If the last J1939 socket on the interface closes in this state,
__j1939_rx_release() in net/can/j1939/main.c clears the j1939_priv pointer of
the ndev without cancelling active sessions:

	j1939_can_rx_unregister(priv);
	j1939_ecu_unmap_all(priv);
	j1939_priv_set(priv->ndev, NULL);

Do later NETDEV_DOWN and NETDEV_UNREGISTER events then find no priv, so that
the session is never released and unregister_netdevice() waits forever?

The comment in j1939_xtp_rx_rts_session_active() describes this same lost
timer, but the workaround there covers only the RTS/BAM path.

Could the timers be cancelled only when the session actually transitions to
WAITING_ABORT, or could deactivation be forced when it is already in that
state, as j1939_xtp_rx_rts_session_active() does?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/0416ef03-7d6c-40bc-9c78-d83b57a9ded7%40I-love.SAKURA.ne.jp

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797314270;
	b=X0+0e2yDPf0NUYAa3Qd6MzW1eNZTH1KOvjrsgL9xytEmQO6zQWLjXG/4B58R1OVm59xm
	 i2nDGdBFd+g9ShzBWaDb9xgy2m+Chc8aXwGX7yNGDFmrrUu6O/7skysrmhb/QVTmBwxgW
	 dQianr1JjGEh0sTea0uApUSkum1zDtrpqB2MfRAXW6Tau5ny4Tf+8RM9wzoADuA+Xmsia
	 uitFO83dTUyjBpZrBwf5P6QSn+KB8sJyvGlF8CP8l2bKNjhBrc9yR4FFSZTMZ8U8xaamU
	 /Lb8pnCpF3gG1WYCMAFaY8aNcIJEfbgGkkTISU9jsFK1pdZ51kMIXKRHvXeijGNhP2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797314270;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=2pxdtV+ufB3Ki+uGmswGYDpVyPgvgXL6XgFOmX7yvcQ=;
	b=1iLjC/UGeFUGPR/uldKaezHurC/6j9cv7Eocw8RZXVgLye4mvTVbBBijzuTXu+YTWqVS
	 H/LvbvLoF9sNzfAi1APIz2Nsru0x6Iqi1O9vw5Zqn3FIrhmfTyoWvGHSa2sBj89ks+5jX
	 Gn9MxU9vtqi7mF8h/+cpIlZTTlZxgjFj6T8tiAoCUclvssr8zBW6dhHxxTZG2Gnjq8DI3
	 ne+nr9f/M77vS7ynDiGyzbN03H38z/2fnDWVYZ/StBDj6pm5X0OXu2INrES2B7KP+sl9r
	 /MHxBFjl6VXs9QOWDmFiBvxX/Z9TXmIASrgX+Wr0Bp6qYA/Q0YFkYvVX8HxnBmp04FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R64VjddS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EB93606A31D
	for <linux-can@vger.kernel.org>; Tue, 15 Dec 2026 05:57:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R64VjddS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD8151F00936;
	Tue, 15 Dec 2026 05:57:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797314270;
	bh=2pxdtV+ufB3Ki+uGmswGYDpVyPgvgXL6XgFOmX7yvcQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=R64VjddSpK5MTAaW/TW2kF25FPMw96F0Ua0+tQteknR8sseHo34T6YqzismMOnbjW
	 R/xDi2FsWGgOV0GhsNu6v9b8IaZqHH77NlkIpClSQT7/SZE7RDyX8xawMSxchcu2Sr
	 vwB/eGL3k93yl1uRQKLbcgEuG1PKvnvK73tUpqdrGjFtj4d9CpAHGaaMYsPFFWj3lr
	 nRDEveTMOJdQCMh0XW5KJuKebns3EQxEG7MTDJigyeg/l6vy9vkuf+Zx+H0p4gWm7/
	 u5R0ppW1neHyQhfMjzJ6cpAmFuPUm1xsCJgLWe5nXmJVIngUtej8Q042Y27osbG1Nr
	 zSjYvv9nTatnA==
Message-ID: <sashiko-outbox-270029@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can 1/4] can: j1939: transport: do not complete a
 receive session before the data
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oleksij Rempel" <o.rempel@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>
In-Reply-To: <20261215-ore-j1939-rx-fixes-2026-12-13-v1-1-aff464566204@pengutronix.de>
References: <20261215-ore-j1939-rx-fixes-2026-12-13-v1-0-aff464566204@pengutronix.de>
 <20261215-ore-j1939-rx-fixes-2026-12-13-v1-1-aff464566204@pengutronix.de>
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
Date: Tue, 15 Dec 2026 05:57:48 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] can: j1939: data race and ordering bug on pkt.rx in
  j1939_xtp_rx_eoma_one()
--

commit 92f0065476520c07c99a384b602eef3366d73adb
Author: Oleksij Rempel <o.rempel@pengutronix.de>

can: j1939: transport: do not complete a receive session before the data

This commit adds a check in j1939_xtp_rx_eoma_one() to ignore EOMA frames
for receiving sessions until all expected data packets have been received.

> diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
> index fa30273df3263..fc9316a16f98c 100644
> --- a/net/can/j1939/transport.c
> +++ b/net/can/j1939/transport.c
> @@ -1426,6 +1426,18 @@ j1939_xtp_rx_eoma_one(struct j1939_session *sessio=
n, struct sk_buff *skb)
> =20
>  	netdev_dbg(session->priv->ndev, "%s: 0x%p\n", __func__, session);
> =20
> +	/* The kernel sends its own EOMA only after every packet has
> +	 * arrived (j1939_xtp_txnext_receiver()). A receiving session
> +	 * completes on the loopback copy of it, but a bus frame with a
> +	 * local source address also reaches this code.
> +	 */
> +	if (!session->transmission && session->pkt.rx < session->pkt.total) {
> +		netdev_warn_once(session->priv->ndev, "%s: 0x%p: EOMA after %u of %u p=
ackets, ignored\n",
> +				 __func__, session, session->pkt.rx,
> +				 session->pkt.total);
> +		return;
> +	}
> +
>  	session->pkt.tx_acked =3D session->pkt.total;
>  	j1939_session_timers_cancel(session);
>  	/* transmitted without problems */

[Severity: Medium]
Can reading session->pkt.rx without synchronization race with
j1939_xtp_rx_dat_one()?

can_receive() only holds rcu_read_lock(), so j1939_can_recv() can run
concurrently on multiple CPUs for the same device (for example on vcan
or loopback racing with hardware RX).  Neither j1939_xtp_rx_dat_one()
nor j1939_xtp_rx_eoma_one() holds a lock protecting session->pkt.rx:

CPU0                                  CPU1
j1939_xtp_rx_dat_one()                j1939_xtp_rx_eoma_one()
  memcpy(&tpdat[offset], ...)
  session->pkt.rx++
                                        if (session->pkt.rx < ...)
                                        j1939_session_timers_cancel()
                                        j1939_session_completed()
                                          j1939_sk_recv() <-- stale data
  j1939_tp_set_rxtimeout(...)  <-- re-arms timer on completed session
  j1939_tp_schedule_txtimer(...)

Without a per-session lock or release/acquire ordering on pkt.rx, a
weakly-ordered CPU can observe pkt.rx =3D=3D pkt.total and queue the cloned
skb via j1939_sk_recv() before the memcpy() into se_skb->data is
visible, delivering partially zeroed trailing bytes to userspace.

Even on strongly-ordered CPUs, completing the session right after
session->pkt.rx++ lets j1939_xtp_rx_dat_one() re-arm rxtimer and
txtimer on the J1939_SESSION_DONE session, sending a spurious EOMA and
later emitting a spurious J1939_ERRQUEUE_RX_ABORT.

Reading session->pkt.rx twice across the condition and
netdev_warn_once() can also log an inconsistent count if pkt.rx
advances in between.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-ore-j1939-=
rx-fixes-2026-12-13-v1-0-aff464566204@pengutronix.de?part=3D1

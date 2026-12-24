Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109842;
	b=MzV575rox5Ba9pMWH7FsRkQFmgnOrSKy0rqibe/334exe9kcYX9xbipERFBhRQTl9jlI
	 GhBMmsqsCA/V3eh6i2YZcrXupZlX/avvJ1VXUOUo3GdAHW9FnYVSOPbPeZOv8kr4WPyIX
	 ckJVHsc1sv78koGCgY8528fSTTtZE7x8kyCzK2OAxJG4fJQhSWB2JejU5MKuVYn/w/RwM
	 Sf5v50K+mDDWxEJQKs2Sihubx6m5+lCI7uO/3b9EEtxnIUeMEH/QKOVn1T+ymTwE5GpOY
	 HFxdEoshIkbuuVHibPYq7nMXgyHmge5VqoezpknLRZJvVlhuz7Ja1+WDyuTrgnxGJkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109842;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ZB8LCAaF016dAmnccTIvEL8D3Y12sdIPqlio1tzyg24=;
	b=rEeeFIrC+NPo3Kxy1TGP/kykrmKszu4ooTNY7WCc5PkRMbCgRT9uakuyS/50RRYr8PUP
	 NohlyKzg0RWD9iF/1qjYjH1n7jogp5Lb5LK0y8FZ3RoD6pzF23i8VzfBHK3ITwwPYiEiI
	 YO3624qVRbtPjKqTN5Vx+ElMLQeDxz0uXF7ZQNiSQswzOnrhvG4j9pe6BRc/UzCyWxGsz
	 WUcwC7ikXfzhl1oweJfKtnARoA9DIxgaF2xWv0xRhCpIwRhIUXmDsmnVveZ4JL2F3wbBW
	 a5k7pXA+NgX7Yqas/jpMmeaOtUfIedH6EQyFjNothhznBxePMmqXSNB2tbIkJgYX3/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Clp4/kWt";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 355AE606A31A;
	Thu, 24 Dec 2026 10:57:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Clp4/kWt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E9041F000E8;
	Thu, 24 Dec 2026 10:57:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798109842;
	bh=ZB8LCAaF016dAmnccTIvEL8D3Y12sdIPqlio1tzyg24=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Clp4/kWtaBKM6AOefo+q6kdhPSGmWwflzwfmk5/WgpOdZi9qkeiWYbmsnL0qQgna9
	 h/SkJz8QDv083c7+FQJy2HAyhFYHnKj5f35UWfMxS2MF1JlhtufwxnOQcd+MxS9G7g
	 Y3pBybhvIXE0gwLaVhHm6Cuej8pTv5RJ+Mp3WnjDWR6IHehqs8k0nv6r2KvUHgzvTU
	 JWvt2s2Wmu/w1quvY3MrhtyvcFlmkUn9y55uonexR4ZoZA4WXLibnOSyjBJ19ccUnE
	 +Xqtcwuf43ebxPhvV/AzXlUUQ7KCGNvxERDZaJdG5LcKsU3CqIfSGzJk6nMUKnjSRG
	 BtfN4azfvR//w==
Subject: Re: [PATCH can-next v2 09/14] can: j1939: transport: set up the
 receive block when the CTS is sent
From: netdev-bot+sashiko@kernel.org
To: o.rempel@pengutronix.de
Cc: mkl@pengutronix.de, socketcan@hartkopp.net, robin@protonic.nl,
 shuah@kernel.org, penguin-kernel@I-love.SAKURA.ne.jp,
 linux-can@vger.kernel.org, linux-kselftest@vger.kernel.org,
 kernel@pengutronix.de, kuba@kernel.org
Date: Thu, 24 Dec 2026 10:57:21 +0000
Message-ID: <179810984116.3130.18302471764400935264@kernel.org>
In-Reply-To: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-9-e3a5f622780f@pengutronix.de>
References: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-9-e3a5f622780f@pengutronix.de>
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

- [Low] The new receiver branch in j1939_xtp_rx_cts_one()
  (net/can/j1939/transport.c, lines 1584-1589) restarts T2 for any CTS…
- [Low] The patch drops the separate CTS(0) handling for receive
  sessions.

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the
  transmitting side of net/can/j1939/transport.c still depends on its…
- [High] This problem wasn't introduced by this patch, but a unicast
  receive session still depends on the order of its own EOMA echo.
- [High] This problem wasn't introduced by this patch, but a transmitting
  session in j1939_xtp_rx_cts_one() rejects valid consecutive CTS frames…
- [Low] This problem wasn't introduced by this patch, but
  Documentation/networking/j1939.rst does not match…
- [Low] This problem wasn't introduced by this patch, but the comment
  'set packet counters only when not CTS(0)' in j1939_xtp_rx_cts_one()…

--

can: j1939: transport: set up the receive block when the CTS is sent

This patch sets up the next receive block when the CTS is sent instead of
when its echo comes back. The echo then only restarts the T2 timer, so a CTS
echo delivered after later frames no longer aborts a receive session.

> diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
> index c220f27a97637..abf01db7a7da1 100644
> --- a/net/can/j1939/transport.c
> +++ b/net/can/j1939/transport.c
> @@ -1037,6 +1037,11 @@ static int j1939_session_tx_cts(struct j1939_session *session)
>  	if (ret < 0)
>  		return ret;
>  
> +	session->pkt.tx_acked = session->pkt.rx;
> +	session->pkt.last = session->pkt.rx + len;
> +	session->pkt.tx = session->pkt.tx_acked;
> +	session->last_cmd = dat[0];
> +

[Severity: High]
This is a pre-existing issue, but can a unicast receive session still lose a
complete message when its own EOMA echo is delivered late?

After the last DT, j1939_session_tx_eoma() in net/can/j1939/transport.c sends
the EOMA and leaves the session active:

	session->last_txcmd = dat[0];

	/* wait for the EOMA packet to come in */
	j1939_tp_set_rxtimeout(session, 1250);

The data is only delivered when j1939_xtp_rx_eoma_one() processes the
loopback copy and calls j1939_session_completed().

If the peer sees the EOMA and its next RTS for the same addresses and PGN is
processed before our echo, j1939_xtp_rx_rts_session_active() does this:

	/* RTS on active session */
	j1939_session_cancel(session, J1939_XTP_ABORT_BUSY);

last_cmd is 0xff at that point, so the session is then deactivated as well
and -EBUSY is returned.

Does this drop a message that was already fully received and acknowledged,
and also abort the peer's new transfer?

>  	if (len)
>  		/* only mark cts done when len is set */
>  		session->last_txcmd = dat[0];
> @@ -1576,6 +1581,13 @@ j1939_xtp_rx_cts_one(struct j1939_session *session, struct sk_buff *skb)
>  	if (j1939_session_aborted(session))
>  		goto out_unlock;
>  
> +	if (!session->transmission) {
> +		/* T2 runs from the time our CTS was on the bus */
> +		if (session->last_cmd == dat[0])
> +			j1939_tp_set_rxtimeout(session, 1250);

[Severity: Low]
Is the command byte enough to identify the CTS for the current block in
j1939_xtp_rx_cts_one()?

Every block sets last_cmd to the same CTS opcode in j1939_session_tx_cts().
With one-packet blocks, this ordering looks possible:

  CTS A is sent
  the DT for block A arrives
  j1939_xtp_txnext_receiver() clears last_txcmd and sends CTS B
  the late echo of CTS A arrives and restarts the T2 timer of block B

The comment says "our CTS", but j1939_can_recv() in net/can/j1939/main.c sets
J1939_ECU_LOCAL_SRC from the source address and its registered users only. A
bus frame from another node using a local source address also gets here, as
the comment in j1939_xtp_rx_eoma_one() already notes.

Would it make sense to compare the next packet number and the packet count
with the block that was just recorded?

This branch also skips the duplicate, packet number and block size checks
that could previously abort a receive session. Is that intended, and could
the commit message mention it?

[Severity: Low]
Does this drop the separate CTS(0) handling for receive sessions?

j1939_xtp_rx_rts_session_new() does not reject an RTS with dat[4] == 0:

	if (skcb.addr.type != J1939_ETP)
		session->pkt.block = min(dat[3], dat[4]);

j1939_session_tx_cts() then computes len = 0 and sends a CTS granting no
packets. The echo of that CTS used to take the CTS(0) branch and set a 550 ms
timeout, but it now restarts the timer with 1250 ms.

The new assignments in j1939_session_tx_cts() also set last_cmd to CTS
without looking at len, so j1939_xtp_rx_dat_one() accepts TP DT frames before
the echo although nothing was granted.

Is this change intended? The commit message does not mention it.

> +		goto out_unlock;
> +	}
> +

[Severity: High]
This isn't a bug introduced by this patch, but does the transmitting side of
net/can/j1939/transport.c have the same dependency on echo ordering? The new
branch covers only the CTS of a receiving session.

Two orderings still seem to abort a valid transmit session.

The first is an RTS echo processed after the peer's CTS:

  j1939_session_tx_rts() queues the RTS, last_cmd stays 0
  j1939_xtp_rx_cts_one() handles the peer's CTS, last_cmd = CTS
  the RTS echo reaches j1939_xtp_rx_rts_session_active()

which then takes the echo for a second RTS:

	if (session->last_cmd != 0) {
		/* we received a second rts on the same connection */

and cancels the session with J1939_XTP_ABORT_BUSY and deactivates it.

The second is the echo of the last DT of an ETP block processed after the
peer's next ETP.CM_CTS. In j1939_xtp_rx_dat_one(), last_cmd is then
J1939_ETP_CMD_CTS, which ends up in the default case of the switch:

	default:
		netdev_info(priv->ndev, "%s: 0x%p: last %02x\n", __func__,
			    session, session->last_cmd);
		goto out_session_cancel;

Should these late echoes be tolerated on the transmit side too?

>  	netdev_dbg(session->priv->ndev, "%s: 0x%p\n", __func__, session);
>  
>  	if (session->last_cmd == dat[0]) {

[Severity: High]
This is a pre-existing issue, but can this check in j1939_xtp_rx_cts_one()
reject valid consecutive CTS frames on a transmitting session? It compares
only the command byte, before the packet number or count is examined.

If the peer holds the connection with CTS(0) and then resumes:

  CTS with dat[1] == 0: last_cmd = CTS, 550 ms timeout, no data scheduled
  CTS with dat[1] != 0: last_cmd == dat[0], J1939_XTP_ABORT_DUP_SEQ

Nothing changes last_cmd between the two frames, so the resume CTS appears to
abort the session every time, without any reordering.

The same check can also trigger when the peer's next CTS is delivered before
any DT echo of the current block, for example with one-packet TP blocks.
j1939_session_tx_dat() advances pkt.tx and last_txcmd but not last_cmd, so
last_cmd is still CTS although the new CTS requests the next packet.

> @@ -1606,13 +1618,10 @@ j1939_xtp_rx_cts_one(struct j1939_session *session, struct sk_buff *skb)
>  	session->last_cmd = dat[0];
>  	if (dat[1]) {

[Severity: Low]
This is a pre-existing issue, but does the comment just above this hunk in
j1939_xtp_rx_cts_one() match the code?

	/* set packet counters only when not CTS(0) */
	session->pkt.tx_acked = pkt - 1;

pkt.tx_acked, pkt.last and pkt.tx are assigned for every CTS that passes
validation, including one with dat[1] == 0 and a valid packet number. CTS(0)
is only told apart by this later dat[1] check.

>  		j1939_tp_set_rxtimeout(session, 1250);
> -		if (session->transmission) {
> -			if (session->pkt.tx_acked)
> -				j1939_sk_errqueue(session,
> -						  J1939_ERRQUEUE_TX_SCHED);
> -			j1939_session_txtimer_cancel(session);
> -			j1939_session_txtimer_start(session, 0);
> -		}
> +		if (session->pkt.tx_acked)
> +			j1939_sk_errqueue(session, J1939_ERRQUEUE_TX_SCHED);

[Severity: Low]
This isn't a bug introduced by this patch, but should the description of
SCM_TSTAMP_SCHED in Documentation/networking/j1939.rst be updated to match
this condition in j1939_xtp_rx_cts_one()?

The document says:

     - For ETP transfers, it is sent after receiving a CTS (Clear to Send)
       frame on the sender side, indicating that a new set of frames has been
       scheduled for transmission.

     - The Transport Protocol (TP) case is currently not implemented for this
       timestamp.

The code checks only pkt.tx_acked and not the transfer type, and
__j1939_sk_errqueue() in net/can/j1939/socket.c does not exclude TP either.

A TP transfer with more than one CTS therefore emits the event, while the
first CTS of an ETP transfer, where tx_acked is 0, does not.

> +		j1939_session_txtimer_cancel(session);
> +		j1939_session_txtimer_start(session, 0);
>  	} else {

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f%40pengutronix.de

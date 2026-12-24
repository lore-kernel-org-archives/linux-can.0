Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109841;
	b=IbWEmZvtfJ446nWfFMQaPwUiq/nNIVNcS0WqIPE3J4y90QROeL5kbDZ1mF/Rf+Z/BMiN
	 WrKJ460amjPX76P/IEYixlEeQ3kWcR6PXeb6GpWpevonFJGGcEVmWd7StA76Jqz5Kr+ri
	 RCAtXg+0Y6rXeJizOjZBGFLgfE1E3GuKFIq2r0ZFyClYHOo+nwrc07TaxB7vY3s8bg+c0
	 M4+CBAtHi9y5U89V076zDKMZ6ypdXs935NdP4G0BInNgkfM0Quy9XfiGXGypQed8Nx6Jv
	 uCZVgz4O1MIBS4YEaa4QYgTD6AkhYl9fj4P6fGh3VUHRaG9l138SYOmnaQ8eLrOURiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109841;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oC7nvj582lqfL0r+vNShVQgvM8u7M/ZLMEL67ww28rc=;
	b=vAKHdHDrvzir9P6jTStmMuBhzW3Zuwk+xtCdgT971LsiIn0sAMFzRTarnJXBtYzZsKMz
	 IkClJUv19ihCyFNGgNCvn/CwMDq3NrzJ3YnKDKbNqy1yB8muQ9oyipWccdk1zkdgPTVcF
	 G1w+n1IgsWz1gBUjRCLBifgqrKaAurBvaYiCpCauDEYSvU8jVsewgP0b7mBqCQnnJAiFt
	 dmuotF40mLn19lMp0k/ydi4OhV08EM3GbJ3G1t3CKyZNIHm5PbzAuMY4RU275BTc+D9Br
	 YZawhEItT7ek4+ZEGgDEXYiypXEa6XnuBLGw0mICyZDFDqAph+kNDftp0w5xw6ZwE+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BTcuuuMD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23043606A31A;
	Thu, 24 Dec 2026 10:57:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BTcuuuMD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D0F61F000DE;
	Thu, 24 Dec 2026 10:57:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798109841;
	bh=oC7nvj582lqfL0r+vNShVQgvM8u7M/ZLMEL67ww28rc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BTcuuuMDK86oP70ov4Ib//qwXpUxJQfL9ObdHwau67UFsYZSo5H9EbWHpNJSY2ESV
	 wkeJfzkND4iCY/Dm+Bk4LxxaVdOWWGSIR9+Xoe1Z/nnjBYUVoe3HLHxyVhfeIgV+MD
	 5eM4o5Go0zs3eP6ur/1hYvfT6dwZa0J0a9MBS8o0dsg9PmqiaqQJHCBKmHCTdv2pJL
	 w06CQThLg1Qb2sSnDDdVkUZVh4QEus0xK8bdr51FZgdib4Z6yUZyew1q9GoiII3mdu
	 0otwg6YuQWF0hxFDa78yVJS4d+MAV3ro2ZkwKTOxBVcA3PjH3tRtd+JAJv857CCW3y
	 gM3cgzXYt/Msg==
Subject: Re: [PATCH can-next v2 08/14] can: j1939: transport: abort a receive
 session on a bad DPO offset
From: netdev-bot+sashiko@kernel.org
To: o.rempel@pengutronix.de
Cc: mkl@pengutronix.de, socketcan@hartkopp.net, robin@protonic.nl,
 shuah@kernel.org, penguin-kernel@I-love.SAKURA.ne.jp,
 linux-can@vger.kernel.org, linux-kselftest@vger.kernel.org,
 kernel@pengutronix.de, kuba@kernel.org
Date: Thu, 24 Dec 2026 10:57:20 +0000
Message-ID: <179810984007.3130.1900106410248001823@kernel.org>
In-Reply-To: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-8-e3a5f622780f@pengutronix.de>
References: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-8-e3a5f622780f@pengutronix.de>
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The new check in j1939_xtp_rx_dpo_one()
  (net/can/j1939/transport.c:1974-1975) aborts a receive session when…
- [Low] The commit message describes the defect only as the session not
  ending "with reason 12".

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but
  Documentation/networking/j1939.rst tells userspace to read the…

--

can: j1939: transport: abort a receive session on a bad DPO offset

This commit makes j1939_xtp_rx_dpo_one() check the offset of a received
ETP.CM_DPO. A receive session is now cancelled with abort reason 12 when the
offset differs from the number of packets received so far, or is not below
the total packet count.

> j1939_xtp_rx_dpo_one() stores that offset without checking it. Commit
> 0495e9b28d47 ("can: j1939: do not pass a NULL skb to the socket layer")
> prevents the NULL skb crash for an offset past the message, but such an
> offset, or one ahead of or behind the received packets, still does not
> end the session with reason 12.

[Severity: Low]
This isn't a bug, but could the commit message also say what an unchecked
offset does to the session and to the received data?

In net/can/j1939/transport.c:j1939_xtp_rx_dat_one(), the stored offset
decides where the payload goes and whether pkt.rx advances:

	packet = (dat[0] - 1 + session->pkt.dpo);
	...
	if (packet == session->pkt.rx)
		session->pkt.rx++;

With an offset ahead of pkt.rx but still inside the message, the payload is
written to the wrong position and pkt.rx stops advancing, so the session
stalls until the receive timeout.

With an offset behind pkt.rx, data that was already received is overwritten,
and the message can then complete and reach the socket with misplaced data.

The text above only mentions the missing abort reason, so with the Fixes: tag
it is hard to tell whether this is an abort code change or a fix for stalled
transfers and misplaced payload.

> diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
> index 2f997df8607af..c220f27a97637 100644
> --- a/net/can/j1939/transport.c
> +++ b/net/can/j1939/transport.c

[ ... ]

> @@ -1967,8 +1968,20 @@ static void j1939_xtp_rx_dpo_one(struct j1939_session *session,
>  
>  	netdev_dbg(session->priv->ndev, "%s: 0x%p\n", __func__, session);
>  
> +	dpo = j1939_etp_ctl_to_packet(dat);
> +
> +	/* a DPO picks up right after the packets received so far */
> +	if (!session->transmission &&
> +	    (dpo != session->pkt.rx || dpo >= session->pkt.total)) {

[Severity: Medium]
Can this abort a transfer that used to recover, when the originator repeats
the DPO of the current block after some of its DT frames have arrived?

The commit message says the DPO offset is one less than the next packet of
the CTS. The check in j1939_xtp_rx_dpo_one() compares against pkt.rx, which
only matches that value until the first DT of the block is received.

The in-kernel ETP transmitter looks able to send such a repeat. Each queued
DT clears the record that the DPO was sent:

net/can/j1939/transport.c:j1939_session_tx_dat() {
	...
		session->last_txcmd = 0xff;
		pkt_done++;
		session->pkt.tx++;
	...
}

If a later DT in the same burst gets -ENOBUFS, j1939_tp_txtimer() retries
after 10 to 25 ms without checking whether the DPO echo has arrived:

		j1939_session_txtimer_start(session,
					    10 + get_random_u32_below(16));

If the echo is still pending, last_cmd is still CTS and the DPO goes out
again:

net/can/j1939/transport.c:j1939_xtp_txnext_transmiter() {
	...
	case J1939_ETP_CMD_CTS:
		if (session->last_txcmd != J1939_ETP_CMD_DPO) {
			ret = j1939_session_tx_dpo(session);
	...
}

j1939_session_tx_dpo() uses pkt.tx_acked as the offset, which is the start of
the block, and rewinds pkt.tx to it. The receiver would then see:

    DPO(N), DT 1 .. DT k, DPO(N)

At the second DPO, pkt.rx is N + k, so dpo != session->pkt.rx and the session
is cancelled with reason 12.

Before this patch the second DPO stored the same pkt.dpo, the repeated DTs
rewrote the same bytes, and the transfer continued. This sequence comes from
reading the code and has not been reproduced.

Would it work to compare against the start of the block granted by the last
CTS instead? That would accept the repeat and still reject wrong offsets. If
the stricter behaviour is intended, could the commit message mention it?

> +		netdev_warn_once(session->priv->ndev, "%s: 0x%p: DPO offset %u, %u of %u packets received\n",
> +				 __func__, session, dpo, session->pkt.rx,
> +				 session->pkt.total);
> +		j1939_session_cancel(session, J1939_XTP_ABORT_BAD_EDPO_OFFSET);

[Severity: Low]
This is a pre-existing issue and was not introduced by this patch, but does
the documentation point userspace at the wrong field for this abort?

For J1939_EE_INFO_RX_ABORT, Documentation/networking/j1939.rst says:

     - The corresponding error code is stored in ``serr->ee_data``
       (``session->err`` on kernel side ), providing further details about the

The code that fills the error queue entry in net/can/j1939/socket.c uses
ee_errno instead:

	case J1939_ERRQUEUE_RX_ABORT:
		serr->ee.ee_errno = session->err;

There, ee_data stays zero unless SOF_TIMESTAMPING_OPT_ID is set, in which
case it holds session->tskey.

An application following the documentation would read zero or a session ID
instead of the EPROTO produced by the new bad offset abort. The same
statement about ee_data is repeated further down in that file, in the
paragraph starting with "In all other cases".

Should both places name ee_errno?

> +		goto out_unlock;
> +	}
> +

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f%40pengutronix.de

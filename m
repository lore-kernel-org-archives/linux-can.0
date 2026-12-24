Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109843;
	b=rcT4lhlbxhfT6ofcmI2no2Fd//wZado7qFdT6w4wkjU1gpbHxf51V6di3BY5pkWoEjjQ
	 QROlGGdWdiNyytW7SFxm5+Z69FALhWiiNfPNS1mojZ9F0KLvJMrJt2DuP5DSOkVKbsBei
	 LkAyGlVe/GH23lwzurR0lOkGC8UcGV5tGxr9+K4P+6qQe8OdfVtrfVz7tcGODtaG7YQzU
	 LDlfvOPYNgPjayXgxwHcO/+X5f9bPR5OUidSki7DxlPAf/BjXczvEbLiQTWYIbzaoLFdx
	 JN2w5EIZtAx/hJKMpOrQE/UeKcy2vhK2GABktOp6cYGG1V+XZ2kEfqS/HcLOxhsaIGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109843;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=G/SAaNwhpnmzVwzkbM+0YW4zeXdWTLtrFhOmjVemJYs=;
	b=noV/Rt187kbn9Y1vFwCLqa32NhEOCFRXdkjCGoUUw5w7uWcQZnP2bHiHCu9SYIsJGY8N
	 0JACLj/8knWhplVEN2b/709kT5tQvCZNjB/yDc6VLKeZFRH29xppDPJx8wUOpWen6Plxt
	 VV75oI8NLYcxhjvJWfDjp8vfg4bCu0VHtlBV3qnkC8BYhI2XRLYCbDMbe+rmqPXWsQn3f
	 9C3fFgbnsOVZax+jtjW+EDvYB871KjUrDX0T1THSCFPnwCiSs0CVh2tFDOGjcYxc3+uf1
	 KtVaT3zp2BMCPxY8N2gD43HEkORmcAl/14+L+02eNvAYs7blabh6rWE+4fULd5dlBrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fqyydqoh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 806A7606A337;
	Thu, 24 Dec 2026 10:57:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fqyydqoh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A45181F008B5;
	Thu, 24 Dec 2026 10:57:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798109843;
	bh=G/SAaNwhpnmzVwzkbM+0YW4zeXdWTLtrFhOmjVemJYs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=fqyydqoh2FJW1AXtvcqT3X3HMaoRxWvfKfv6u7KLh+AjEMmGNHYPXfJy+QhTwADg1
	 NdJThe3x0nt2NYfVuIwZYW/oCXpiawD63HxhskRmNPHPsXkiiC1RzDoh5QX3bJQDQ/
	 m3HExESTxCFeQJfBBHyhwHUU7eGo64hlVjewjXFKrvPWXceCoz1lfstH16JLgKxFKk
	 l9p6bmQKe+fphBAiBKPGioJ9b8nMVNaNeCcDFH3L8Wh68tyn+KP5pKguIUVGlx+ZVm
	 THHAaonDKLfWFQg29KCyMQv+Zh5BGqNhQudZzhMB9tMlxVuZQZRmM3Be8hZzTGXb/g
	 ooK0OZFATJQHg==
Subject: Re: [PATCH can-next v2 10/14] can: j1939: transport: honour the
 packet count of an ETP DPO
From: netdev-bot+sashiko@kernel.org
To: o.rempel@pengutronix.de
Cc: mkl@pengutronix.de, socketcan@hartkopp.net, robin@protonic.nl,
 shuah@kernel.org, penguin-kernel@I-love.SAKURA.ne.jp,
 linux-can@vger.kernel.org, linux-kselftest@vger.kernel.org,
 kernel@pengutronix.de, kuba@kernel.org
Date: Thu, 24 Dec 2026 10:57:22 +0000
Message-ID: <179810984223.3130.17313442811392769079@kernel.org>
In-Reply-To: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-10-e3a5f622780f@pengutronix.de>
References: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-10-e3a5f622780f@pengutronix.de>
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

- [Medium] j1939_xtp_rx_dpo_one() in net/can/j1939/transport.c lets a
  second ETP.CM_DPO shorten a receive block that an earlier DPO already…
- [Low] The new comment in j1939_xtp_rx_dpo_one()
  (net/can/j1939/transport.c, lines 1996-2001) says the DPO count tells…

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but
  j1939_xtp_rx_dpo_one() in net/can/j1939/transport.c silently accepts…

--

can: j1939: transport: honour the packet count of an ETP DPO

This commit makes the receiver end a block after the number of packets
announced in an ETP.CM_DPO, when that number is smaller than what the last
ETP.CM_CTS allowed. Previously the count was ignored and the session was
aborted after a timeout.

> diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
> index abf01db7a7da1..4d4e964617d7b 100644
> --- a/net/can/j1939/transport.c
> +++ b/net/can/j1939/transport.c
> @@ -1992,6 +1992,16 @@ static void j1939_xtp_rx_dpo_one(struct j1939_session *session,
>  	/* transmitted without problems */
>  	session->pkt.dpo = dpo;
>  	session->last_cmd = dat[0];
> +
> +	/* The originator may send fewer packets than the CTS allowed. The
> +	 * DPO offset is one less than the next packet number in the CTS,
> +	 * and the DPO count says how many packets follow. End the block
> +	 * after them, so the next CTS is not held back by packets that
> +	 * will not come (ISO 11783-3:2014, 5.11.4.1, NOTE 4).
> +	 */
> +	if (!session->transmission && dat[1] &&

[Severity: Low]
Should the comment above mention that a count of 0 is ignored, and why?

It says the block ends after the announced packets, but the dat[1] && term
in j1939_xtp_rx_dpo_one() skips the update when the count is 0. The commit
message doesn't mention this case either.

For a DPO with the correct offset and dat[1] == 0, the DPO is accepted and
pkt.last keeps the full CTS length. If no DT follows, the session waits for
the 750 ms receive timeout and is aborted, which is the kind of wait the
comment says is avoided.

Could the comment describe this exception, or should such a DPO be rejected?

> +	    dpo + dat[1] < session->pkt.last)

[Severity: Low]
This isn't a bug introduced by this patch, but should
j1939_xtp_rx_dpo_one() also handle a DPO that announces more packets than
the last CTS allowed?

Only the smaller count is acted on here, so a larger one is silently
accepted. There is a dedicated abort reason for this condition, but the
stack never raises it:

	J1939_XTP_ABORT_EDPO_OUTOF_CTS = 11,

Documentation/networking/j1939.rst also lists it under EPROTO:

	- Number of EDPO packets exceeded CTS allowance.

This looks reachable only on the final block, since every earlier CTS grants
255 packets. For example, with 255 of 256 packets received, the CTS grants
one packet and the peer replies with a DPO with offset 255 and count 2.

The kernel then sends the EOMA once the last real packet has arrived. If the
peer sends another DT before the session completes, j1939_xtp_rx_dat_one()
cancels the session with J1939_XTP_ABORT_FAULT instead of the dedicated
reason.

> +		session->pkt.last = dpo + dat[1];

[Severity: Medium]
Can a second DPO for the same CTS now shorten a block that an earlier DPO
already established?

j1939_xtp_rx_dpo_one() doesn't check that last_cmd is J1939_ETP_CMD_CTS,
meaning that a DPO is expected. Until the first DT of the block arrives, a
second DPO with the same offset still passes the dpo != session->pkt.rx
check.

For example:

  CTS grants 255 packets              pkt.last = 255, pkt.rx = 0
  DPO offset 0, count 255             accepted, pkt.last = 255
  DPO offset 0, count 1               accepted, pkt.last = 1
  DT 1                                pkt.rx = 1, txtimer started
  j1939_xtp_txnext_receiver()
    j1939_session_tx_cts()            last_cmd = J1939_ETP_CMD_CTS
  DT 2                                session cancelled

If the txtimer runs before DT 2 arrives, DT 2 reaches the default case of
the last_cmd switch in j1939_xtp_rx_dat_one():

	default:
		netdev_info(priv->ndev, "%s: 0x%p: last %02x\n", __func__,
			    session, session->last_cmd);
		goto out_session_cancel;

and the session is aborted with J1939_XTP_ABORT_FAULT. Before this patch,
the second DPO only rewrote pkt.dpo and last_cmd with the same values, and
all 255 packets were accepted.

The update also works in one direction only. pkt.last is the only record of
the CTS limit, so a DPO for 16 packets followed by one for 255 leaves the
block at 16.

Two different DPOs for one CTS is a protocol error by the peer. Would it
make sense to reject a DPO that arrives when none is expected, perhaps with
the currently unused J1939_XTP_ABORT_EDPO_UNEXPECTED?

>  	j1939_tp_set_rxtimeout(session, 750);
>  
>  	if (!session->transmission)

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f%40pengutronix.de

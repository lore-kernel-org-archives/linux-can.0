Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850646;
	b=zFA+ePVbU8QKAXLJen+jbwkymfJahyiZ0RzevBwReCkAkTDL3IGV2xPWuaiAggUFItkG
	 2CmjdMm4vsaOp8bw7kt5OW4e/8i4k7akPSupgzRfHkX1gcajOxed5K0lCv5bDU2AYoJN5
	 rvrCOJ65+npYowZ2HFk2gAPAm3NCJuUUfjJwu27dca22i1iCkHAHP9knZzA69/F8Ca/f1
	 /SYpihJ7Vknw/MtF2s+k9KmA73kKr3x/mUng0PBE3s/wy0xL8NNGnTQlhaf7capi0y/G3
	 VBmXlMQ1B0ubt+Jt4LdwY1kWbNr3Axg2CtCG/mFl+uzq7F3x6F1ipO5ChZSr7t5Zkvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850646;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=YYoOC1E77GOTvvwGLRN9KOQ+dt0YUvpHIMKOXS8gsH0=;
	b=xUnaOVjiGt763vZXSjLO19LfC/Xed94YJdzdkswYwuaER+Kehm73+Qx8BsyKyl8F1V/H
	 6HymO7FNhVfG0eIYMSEvSVzhCQ6FKpOOWK3G81r7GXjz7xCX6qgDDX3kZgEg1SBo6psQ3
	 6LTnA8SeZVpd9HPOxUuVdsueifPLdOF+ho3QyxBVY5/CONBsVJWUToVb0y1kbu/Fu22rX
	 kaemh5lCoOyIpIQfysFoGvclJZcVrrSrQ9MPPz9VLLcDRcnW7dvMRUOriRMHaR/LjWo+v
	 p7avcin/ZM69bC+33HGWo8xPNgHqclVlCFoI8AZaWev2BIySMV/q8YtI/9EJVDk1YbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="l/CsHF1E";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56E6C606A682;
	Wed,  9 Dec 2026 21:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=l/CsHF1E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 65BB61F0092B;
	Wed,  9 Dec 2026 21:10:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796850645;
	bh=YYoOC1E77GOTvvwGLRN9KOQ+dt0YUvpHIMKOXS8gsH0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=l/CsHF1EsEGV2dBtumFliYGOqsCChso+Xj1zEH+/2g+xYGQ54zxkS3cV3oevLgONR
	 TXZ5R4tv5UDSMD1T/0DRnxiX3u1bpY7xmVPvTy2haWDQpkPRXmSntTXI0vVEQGbmKd
	 7Naj8+o+6SVFcpEjU66Nj1YdpCAB03kcLcqYlNDsH6fDxw8dv9ppqr35QXASFGZahr
	 XA4dqp92PK4V16ZG/oq+gP36r6OzDhxHE0u3eWPth3OoN/ZXaWXPlDzMEDZWlcrjG1
	 eO6eTYnWrngQpXZiyQqBBI+rT7Pt5NL6WRH6S8STXwoSrjet6A5Uu07p9+SajVVAdi
	 lA6deG7QNvdvw==
Subject: Re: [PATCH net-next 16/33] can: isotp: limit the frame transmission
 time to the N_As/N_Ar timeout
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net,
 kernel@pengutronix.de
Date: Wed, 09 Dec 2026 21:10:44 +0000
Message-ID: <179685064495.3148.802718019428144944@kernel.org>
In-Reply-To: <20261208203310.3507667-17-mkl@pengutronix.de>
References: <20261208203310.3507667-17-mkl@pengutronix.de>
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

- [Low] The patch makes 1 s (1000000000 ns) the documented upper limit
  for frame_txtime, and the check in isotp_setsockopt_locked() accepts…

--

can: isotp: limit the frame transmission time to the N_As/N_Ar timeout

This patch makes isotp_setsockopt_locked() reject CAN_ISOTP_OPTS
frame_txtime values above 1 s (the ISO 15765-2 N_As/N_Ar timeout) with
-EINVAL. It also documents the unit and the new limit in isotp.h and
iso15765-2.rst.

Link: https://patch.msgid.link/20261208-getsockopt-memcg-isotp-v8-7-9048c0f3919d@hartkopp.net

> diff --git a/net/can/isotp.c b/net/can/isotp.c
> index e10f4f7bf7116..d327b56333a07 100644
> --- a/net/can/isotp.c
> +++ b/net/can/isotp.c

[ ... ]

> @@ -1747,6 +1748,11 @@ static int isotp_setsockopt_locked(struct socket *sock, int optname,
>  		if (hweight32(opt->flags & ISOTP_ALL_BC_FLAGS) > 1)
>  			return -EINVAL;
>  
> +		/* frame_txtime must not exceed the N_As/N_Ar timeout */
> +		if (opt->frame_txtime != CAN_ISOTP_FRAME_TXTIME_ZERO &&
> +		    opt->frame_txtime > ISOTP_MAX_FRAME_TXTIME_NS)
> +			return -EINVAL;
> +

[Severity: Low]
Can a frame_txtime value near this new maximum ever produce a working
multi-frame transfer?

The new documentation says frame_txtime is added to the gap between
consecutive frames. isotp_rcv_fc() does exactly that:

net/can/isotp.c:isotp_rcv_fc() {
    ...
	so->tx_gap = ktime_set(0, 0);
	/* add transmission time for CAN frame N_As */
	so->tx_gap = ktime_add_ns(so->tx_gap, so->frame_txtime);
	/* add waiting time for consecutive frames N_Cs */
	if (so->opt.flags & CAN_ISOTP_FORCE_TXSTMIN)
    ...
}

In CAN_ISOTP_CF_BROADCAST mode, isotp_sendmsg() sets tx_gap from
frame_txtime directly. isotp_rcv_echo() then waits tx_gap on txfrtimer
before it sends the next CF.

On the receiving side, isotp_rcv_cf() restarts the 1 s N_Cr watchdog
after every CF:

net/can/isotp.c:isotp_rcv_cf() {
    ...
	/* start rx timeout, isotp_send_fc() restarts it */
	hrtimer_start(&so->rxtimer, ktime_set(ISOTP_FC_TIMEOUT, 0),
		      HRTIMER_MODE_REL_SOFT);
    ...
}

With frame_txtime at or near 1000000000 ns, consecutive CFs are at least
frame_txtime + STmin + bus time apart, which is 1 s or more. The
receiver's rxtimer would then fire before the next CF arrives and abort
the transfer. That applies to an in-tree isotp peer and to any
ISO 15765-2 ECU with the standard 1000 ms N_Cr.

ISO 15765-2 also requires (N_Cs + N_As) < 0.9 * N_Cr. So the upper part
of the accepted range (roughly above 0.9 s minus STmin) is accepted, and
documented as valid in iso15765-2.rst and in the uapi isotp.h comment
("max. 1 s"), but it cannot work.

This is not a regression in behavior, since values up to about 4.3 s were
accepted before and failed the same way. The new uAPI contract is still
looser than what actually works. Would a smaller bound, for example
below 0.9 * N_Cr, or a note in the documentation be more accurate?

The same check and the 1 s rxtimer restart in isotp_rcv_cf() are still
there at the end of the series, where ISOTP_FC_TIMEOUT has been renamed
to ISOTP_TIMEOUT with the same 1 s value.

>  		memcpy(&so->opt, opt, sizeof(*opt));
>  
>  		/* no separate rx_ext_address is given => use ext_address */

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208203310.3507667-2-mkl%40pengutronix.de

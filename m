Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787164;
	b=dRD1nZX8NnCBhqwS2VmlUW1hG2mvE7mcY0dF7tpjeHoftgsX7hY3HvQgiX3nebd2SNBW
	 UIjWufSLa8kCju9TBJi7DKxnmFGEmM6pbDV9sh51RT6s2/tgJy7MU7UwMkcudUlWp+V4t
	 CctrmbG5s4UNEGRvPu86S3SGL95YHq6B+6Y66T7YeCKuyRrcwlJM9POWuIXKMHWnUThx+
	 7yks0+ZP51PqGHRHKInGFJt4XS5arAnHMVIcfWd/2r4rln3MKBnMEdrv9MC0H1n+rathH
	 2Ka1EygLrZcptzaND8MX95vkfA64QGii4eBjcKej93EGtRybyFGTWdyzMaZ5JcEyPeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787164;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=MShexUt5BiynnoLav6NVmaiZ/3qTZNo6YOPVY8csROg=;
	b=Qh3ORHNp9PUyZqMobkIiRpYdFF1dL1V0qXM4HpgMGeKd3GN668inqHXRmWYpnHWer5IW
	 Gt6sxXp4rPK03a5Y9vV7tKa2S/A0XvzQbLG7dUbc/OFteL7TNhQUuW2PK/qlod+tipdOn
	 HySqnMx5PnQE0Wr+wwTt7IfI7zOOpqaJoYsy0Ppb5syk0koevD6+dmydNaDWmDtNBYwE0
	 FLumGQWEVEF/D5yksW6gU314rlegBN1MOruT2Y7OE7kLzgfUcmiCoHmTt3HceF4RRLxaQ
	 Jr8TiO8CQGrCoAqorFSCjXOirxEpuJtbBi5BLKpdWFY+MmGGvbBYbkqEnafZZTpjBqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QyCPjyXb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71B70606A31D
	for <linux-can@vger.kernel.org>; Wed,  9 Dec 2026 03:32:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QyCPjyXb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D53551F0092B;
	Wed,  9 Dec 2026 03:32:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796787164;
	bh=MShexUt5BiynnoLav6NVmaiZ/3qTZNo6YOPVY8csROg=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=QyCPjyXb2iOO0fmohHarkwX3IJMT5oD1A9FI6r1l9B7EUUFKrSBCNMorri4ouZzp3
	 pz5BISpav+VfJQWxDdZ3zpRC+AZCIZrNRExQ3+Z4fTAnrQKeglk2ut34/o/8/Yf1Ci
	 1V6plWoraVVoHOzS5rbqEMeVgA5fht5yl6zTdKRxaQG6qPyKq2FMC3KfKumkmvvl+m
	 EwPoH4WXSfm8cOrf7blTSpFe2J8mkTgbBm9EpPbWP7SkwogovAXp0fxhdSzeTwLeOG
	 sE0fKicdCxUVB7dvsgSvK7bzxAne7xbq3+8d5w31dhoSA1GDoK6S/OAo5ybRBY4gzY
	 9Gzn42hEtezCw==
Subject: Re: [PATCH can-next v7 08/24] can: isotp: add N_As timeout monitoring
 for SF/FF/CF
From: netdev-bot+sashiko@kernel.org
To: socketcan@hartkopp.net
Cc: linux-can@vger.kernel.org, mkl@pengutronix.de, kuba@kernel.org
Date: Wed, 09 Dec 2026 03:32:43 +0000
Message-ID: <179678716345.3144.6629134675723669604@kernel.org>
In-Reply-To: <20261207-getsockopt-memcg-isotp-v7-8-7f0eff3b5354@hartkopp.net>
References: <20261207-getsockopt-memcg-isotp-v7-8-7f0eff3b5354@hartkopp.net>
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

- [Low] The commit message gives a reason for the new
  can_set_skb_uid(csx) call in isotp_send_fc() (net/can/isotp.c:320)…
- [Low] Several comments no longer match the patch's new so->cfecho
  meaning (SF/FF/CF echo tag) or the new place where it is cleared, and…

Pre-existing issues:
- [Low] Asymmetry between peer sites at this commit.

--

can: isotp: add N_As timeout monitoring for SF/FF/CF

This patch uses the local echo to supervise the transmission of all SF,
FF and CF frames with the ISO 15765-2 N_As timeout of 1 s. The FC timeout
(N_Bs) now starts when the FF echo arrives, or when an FC is received
before that echo. ISOTP_FC_TIMEOUT and ISOTP_ECHO_TIMEOUT are replaced by
a common ISOTP_TIMEOUT.

Closes: https://lore.kernel.org/linux-can/eb5e9618-3dbf-42cb-a635-752ff9fbcb99@hartkopp.net/

> diff --git a/net/can/isotp.c b/net/can/isotp.c
> index d327b56333a07..37fc3d9fddc44 100644
> --- a/net/can/isotp.c
> +++ b/net/can/isotp.c

[ ... ]

> @@ -316,6 +315,10 @@ static int isotp_send_fc(struct sock *sk, int ae, u8 flowstatus)
>  	}
>  
>  	csx->can_iif = dev->ifindex;
> +
> +	/* set uid in tx skb for the FC echo */
> +	can_set_skb_uid(csx);
> +
>  	nskb->dev = dev;
>  	can_skb_set_owner(nskb, sk);
>  	ncf = (struct canfd_frame *)nskb->data;

[Severity: Low]
This isn't a bug, but is the reason the commit message gives for this
hunk accurate? The commit message says:

    The local echo of the FF is now monitored and starts the FC
    timeout (N_Bs). A FC echo with skb uid 0 would restart this FC timeout,
    as it matches the zero tag ("no pending echo").

isotp_rcv_echo() is only reached through can_receive(). Its three callers,
can_rcv(), canfd_rcv() and canxl_rcv() in net/can/af_can.c, all assign a
uid before they dispatch:

net/can/af_can.c:can_rcv() {
    ...
	csx = skb_ext_add(skb, SKB_EXT_CAN);
	...
	can_set_skb_uid(csx);
	can_receive(skb, dev);
    ...
}

can_set_skb_uid() loops while can_skb_uid is zero. So every echo reaches
isotp_rcv_echo() with a non-zero uid, including an FC echo that had no
uid set at TX time. That echo would just get a fresh value from the
global counter, which also differs from the FF tag.

With so->cfecho == 0, this check always rejects such an echo:

	if (READ_ONCE(so->cfecho) != csx->can_skb_uid)
		goto out_unlock;

The hunk itself looks harmless. The later commit "can: isotp: add N_Ar
timeout monitoring for FC" needs it for so->fcecho.

Could the commit message be reworded? As written, a backporter could
conclude that the FF echo handling in this patch depends on this hunk.

[ ... ]

> @@ -354,7 +357,7 @@ static int isotp_send_fc(struct sock *sk, int ae, u8 flowstatus)
>  	so->lastrxcf_tstamp = ktime_set(0, 0);
>  
>  	/* start rx timeout watchdog */
> -	hrtimer_start(&so->rxtimer, ktime_set(ISOTP_FC_TIMEOUT, 0),
> +	hrtimer_start(&so->rxtimer, ktime_set(ISOTP_TIMEOUT, 0),
>  		      HRTIMER_MODE_REL_SOFT);
>  	return 0;
>  }

[Severity: Low]
This is a pre-existing issue, but the TX and RX sides now differ. The TX
side starts N_Bs from the FF echo in isotp_rcv_echo(). The RX side here
still starts N_Cr (rxtimer) as soon as can_send() has queued the FC, not
when the FC echo confirms it.

The FC now carries a uid, but at this commit isotp_rcv_echo() only
matches so->cfecho, so nothing acts on the FC echo.

If the FC sits in the TX queue for a while, the peer gets less than the
full N_Cr time to send its CFs. Could that cause an early -ETIMEDOUT on
the receiver?

The later commit "can: isotp: add N_Ar timeout monitoring for FC" in
this series fixes this. It sets so->fcecho in isotp_send_fc() and
restarts rxtimer in isotp_rcv_echo() when the FC echo arrives.

> @@ -454,7 +457,16 @@ static int isotp_rcv_fc(struct isotp_sock *so, struct canfd_frame *cf, int ae)
>  	    READ_ONCE(so->tx.state) != ISOTP_WAIT_FIRST_FC)
>  		return 0;
>  
> +	/* stop the FC timeout (N_Bs). A FC that is received before the
> +	 * local echo of the FF confirms the transmission of the FF, so
> +	 * stop its echo timeout (N_As) as well. Only one of the timers is
> +	 * active, both are stopped before the state is checked again.
> +	 */
>  	hrtimer_cancel(&so->txtimer);
> +	if (READ_ONCE(so->tx.state) == ISOTP_WAIT_FIRST_FC) {
> +		hrtimer_cancel(&so->echotimer);
> +		WRITE_ONCE(so->cfecho, 0);
> +	}

[Severity: Low]
This isn't a bug, but the comment says "both are stopped before the state
is checked again". In the code, echotimer is only cancelled in
ISOTP_WAIT_FIRST_FC. That is fine, because echotimer is never armed in
ISOTP_WAIT_FC. Could the comment say that only the ISOTP_WAIT_FIRST_FC
case needs the echotimer cancel?

A few comments outside the diff also look out of date. They don't cover
the new SF/FF/CF meaning of so->cfecho or the new zeroing here.

In isotp_send_cframe(), which the ISOTP_FC_CTS case below calls right
after this:

	/* zero'ed by init/isotp_rcv_echo(); reached lock-free via
	 * isotp_txfr_timer_handler() too, so use READ_ONCE()/WRITE_ONCE()
	 */

In isotp_sendmsg():

	/* cfecho should have been zero'ed by init / former isotp_rcv_echo() */

In isotp_bind(), which still describes cfecho as CF only:

	/* no consecutive frame echo skb in flight */
	WRITE_ONCE(so->cfecho, 0);

Could these be updated to mention isotp_rcv_fc() and SF/FF/CF? They are
still unchanged at the end of the series. There, the isotp_bind() comment
reads "no consecutive frame or flow control echo skb in flight".

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354%40hartkopp.net

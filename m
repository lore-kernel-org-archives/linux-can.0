Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610840;
	b=tZyK6g2ECJtSuREU5D3/AKzSE5QWEv6xwUAZZSY6SAhoDp+ipZNywatfydryCqbk00rd
	 lvOt0Jz8pDWLIrI75w5yTb8+bjwobfrv4gAQ8qzeDHpjIT5h7s1TbH9pfOMT3KPpr1IZA
	 +wdylMx47eqc8i0NwT1gJ0xybFszLaLVal5Md2MKHSaoHTFy+TJQ52mPE2rgnZ5H7RNuS
	 qMDOmoCo22LsuW6WTGPl0js0m41zh7egR4yGwjEQuyZ3uXzPA5N+gra03fEDFfem1cThb
	 mhGAWtOTAr8xYKNH85Pb16flq8cMlBhls33lXMCSViVdF7noBMZOpT+GMr+33zop8nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610840;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=gmajbJCrWQRwMnRn8nS+v+rpFfqxI/MVxpmJZ1aoqAM=;
	b=UqbGgEd9fDkEY5z3sXqUIeFuo0Ny9lvnq+Sl4eZ92plgwkk++PXMuDAbJ0iR4bqN9lKV
	 6vunr0FtDKARjnF9qCuyPvD95US9XPzVugtEnDbtXy8j0y2BicXvU55lKIPLWEfGzaZyV
	 zhQnLaWu/I8yen03YwJx2dEGxA6F3+nf6rTYCEEUudPO1YmB6Abclo1h+n/kz12yMWJXr
	 e5DwaCliHIwwy0icrUY454N+2VKcqc3VUGnKkQ/jF8V9ua8vIyPy2CuUWuKkBJo/WRvAy
	 TWdE5T1+dPD+kCzYqrOvz3m1bEKY5FOxcx4gxDJ6qpBqWEQD5roXgUCvNu/3N+X9oAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yj8OxkAM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AF36606A31F
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 02:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Yj8OxkAM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A89551F00936;
	Mon,  7 Dec 2026 02:33:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796610840;
	bh=gmajbJCrWQRwMnRn8nS+v+rpFfqxI/MVxpmJZ1aoqAM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Yj8OxkAM/d8gOTRt5XviBhVUiPEy0JN4p+CCaFAmz54Iz7Z3GAyD7O5F93Ja5bjsT
	 pLd0Jp4XotRnG2mKyIHwblFlhIZyBNHyKPTJE7tTuQfITQdu5cHPGnXL9cc2VejwTl
	 Dr18Zd0AA5/tL69DikfOsRfm0InVFxvYsSOiat2WkbZpoz406J6o9ij7M6teNx2qcq
	 hLnt/4RL8Sq6gxSYKwda1yecW4qrrzip40jNo/yemCC6sgAEfDCGfdMMzpF8xCmlCM
	 yn0nBaK4z3dIWxWB+157BxXS/8gs4ImUXVvV70zQMsR8i0DFFLTwFWHFawo6I6cW8B
	 QhYKGBXzJMBVA==
Subject:
 Re: [PATCH can-next v6 09/24] can: isotp: add N_Ar timeout monitoring for FC
From: netdev-bot+sashiko@kernel.org
To: socketcan@hartkopp.net
Cc: linux-can@vger.kernel.org, mkl@pengutronix.de, sashiko-bot@kernel.org,
 zihanx@nebusec.ai, o.rempel@pengutronix.de, kuba@kernel.org
Date: Mon, 07 Dec 2026 02:33:59 +0000
Message-ID: <179661083923.3144.11893253697401756457@kernel.org>
In-Reply-To: <20261205-getsockopt-memcg-isotp-v6-9-9d42c52a90df@hartkopp.net>
References: <20261205-getsockopt-memcg-isotp-v6-9-9d42c52a90df@hartkopp.net>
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

- [Low] This commit quietly fixes a regression introduced by the previous
  commit in the series, "can: isotp: add N_As timeout monitoring for…
- [Low] can: isotp: stale fcecho tag can hijack TX echo on UID wraparound

--

can: isotp: add N_Ar timeout monitoring for FC

This commit tags the flow control frame with its own skb uid and uses its
local echo to supervise the FC transmission (N_Ar). The CF timeout (N_Cr)
now starts from that echo, and a CF received before the FC echo also
confirms the FC. The documentation is updated to match.

> diff --git a/net/can/isotp.c b/net/can/isotp.c
> index 493bad6f9a6a4..a2817cf21cf0c 100644
> --- a/net/can/isotp.c
> +++ b/net/can/isotp.c

[ ... ]

> @@ -315,6 +319,10 @@ static int isotp_send_fc(struct sock *sk, int ae, u8 flowstatus)
>  	}
>  
>  	csx->can_iif = dev->ifindex;
> +
> +	/* set uid in tx skb to identify the FC echo frame */
> +	can_set_skb_uid(csx);
> +
>  	nskb->dev = dev;
>  	can_skb_set_owner(nskb, sk);
>  	ncf = (struct canfd_frame *)nskb->data;

[ ... ]

> @@ -1008,6 +1022,16 @@ static void isotp_rcv_echo(struct sk_buff *skb, void *data)
>  	 */
>  	spin_lock(&so->rx_lock);
>  
> +	/* the FC has been sent => start the CF timeout (N_Cr) */
> +	if (READ_ONCE(so->fcecho) == csx->can_skb_uid) {
> +		WRITE_ONCE(so->fcecho, 0);
> +		if (READ_ONCE(so->rx.state) == ISOTP_WAIT_DATA)
> +			hrtimer_start(&so->rxtimer,
> +				      ktime_set(ISOTP_TIMEOUT, 0),
> +				      HRTIMER_MODE_REL_SOFT);
> +		goto out_unlock;
> +	}
> +
>  	/* so->cfecho may since belong to a new transfer; recheck under lock */
>  	if (READ_ONCE(so->cfecho) != csx->can_skb_uid)
>  		goto out_unlock;

[Severity: Low]
This is a corner case, but can a stale so->fcecho swallow the local
echo of a later TX frame from the same socket?

isotp_send_fc() stores the new uid in so->fcecho before can_send().
If can_send() fails, for example with -ENETDOWN or -ENOBUFS, the skb
is freed and no echo will ever arrive. so->fcecho still holds the dead
uid. As far as I can see, isotp_sendmsg() clears so->cfecho when
can_send() fails.

There are other ways for the tag to be left behind:

- isotp_rx_timer_handler() resets so->rx.state to ISOTP_IDLE on the
  N_Ar timeout without touching so->fcecho
- isotp_rcv_sf() aborts a running reception
- isotp_rcv_ff() resets to ISOTP_IDLE and returns early on its
  validation failures
- an ISOTP_FC_OVFLW sent while so->rx.state stays ISOTP_IDLE

The new fcecho check in isotp_rcv_echo() runs before the cfecho check.
It jumps to out_unlock whatever so->rx.state is. can_set_skb_uid()
takes its uid from the global skbcounter, which is shared by all CAN
devices and namespaces. Once that counter wraps and gives the stale
uid to a later SF/FF/CF from this socket, the TX echo matches
so->fcecho and is dropped:

- so->echotimer is not cancelled
- so->cfecho is not cleared
- so->tx.state is not advanced

That transfer then fails with -ECOMM after one second.

This needs about 2^32 CAN frames. It costs one failed transfer and
does not corrupt memory, so it is low priority. Still, the tag should
not outlive the FC it belongs to.

Could so->fcecho be cleared when can_send() fails in isotp_send_fc()?
For the other cases, would you rather clear it wherever so->rx.state
is reset to ISOTP_IDLE? The other option is to take the fcecho branch
only when so->rx.state == ISOTP_WAIT_DATA, so that an idle receiver
never claims a TX echo.

[Severity: Low]

The final code is fine, but does this commit also fix a regression from
the previous patch in the series, "can: isotp: add N_As timeout monitoring
for SF/FF/CF"?

Before this patch, isotp_send_fc() never called can_set_skb_uid(), so the
FC skb kept the can_skb_uid of 0 that can_skb_ext_add() sets. The FC is
sent on so->txid with skb->sk == sk, so the socket's own FC echo reaches
isotp_rcv_echo(). There, the only filter was:

	if (READ_ONCE(so->cfecho) != csx->can_skb_uid)
		goto out_unlock;

When no SF/FF/CF echo is pending (cfecho == 0), the FC echo with uid 0
passes this check and is handled as if it were a TX path echo.

The previous patch added the ISOTP_WAIT_FIRST_FC branch. With that branch,
this sequence re-arms the N_Bs timer:

isotp_sendmsg() sends an FF
isotp_rcv_echo() consumes the FF echo
    cfecho = 0, tx.state = ISOTP_WAIT_FIRST_FC, txtimer armed
the same socket receives an FF/CF on rx_id
isotp_send_fc() sends an FC with can_skb_uid 0 on so->txid
isotp_rcv_echo() sees cfecho (0) == uid (0)
    hrtimer_start(&so->txtimer, ...)

Each further FC sent by the RX side pushes the -ECOMM timeout for the
missing FC out again.

The baseline already had a smaller form of this. In ISOTP_SENDING with
txfrtimer pending, the FC echo restarted txfrtimer and delayed the next
CF.

This patch closes both paths. can_set_skb_uid() gives the FC a uid that
is never 0, and the fcecho match now runs first. However, the commit
message only says:

  The FC is now marked with a separate skb
  uid to identify its local echo which enables the start of the CF timeout
  (N_Cr) at FC tx confirmation time.

If someone bisects to the previous patch, or picks it up on its own, they
get the N_Bs re-arming. Nothing tells them that the two patches belong
together.

Could the commit message say that the new uid also stops the socket's own
FC echo from being treated as a TX echo? Could it also note that the
previous patch depends on this one?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df%40hartkopp.net

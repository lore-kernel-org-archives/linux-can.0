Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797093804;
	b=D8Af5dKpbdl4NQLqjIijNmljtLsppRWRIuUl+YYwdXzZdNtgHCpgRPvfbktCNlTbq2eV
	 Rg8J3HCNbW/EI6osadQz9GbTthr/vhwS2S+3heyAmQ/YO+cO5SqmrosQySiJCYGZeEt8V
	 9fJfiuk+RKeEToqM4rPDSkOtIbMxH01Ua5H0ktvJ+T5PF0aSnnnvfttBF3fTrgqhaHaiy
	 1X2j5z/b0ylkw0HRM8m1vGcYfYQrqde7Uesj641bDFVj8UAZqMBqCbPy+3flNCQnkd0cY
	 PJFKFMCwZXlIjwaAk4M0Oi7xFyeItzStMp1Fw7k5qbqc+FIwJHxJuteOLuW1K3KgWdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093804;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Q0TJ6n7QDnr7MI/lSZWw2sxA3BeCGPLOuzrvBoYyo5I=;
	b=JGCK/TBJkUEmqzPvu54w2qq1aXaivOQ1tOSGH1SRedUVw0cCqdEDfuWdTcG5Wodb6ma9
	 Bpg4WC2klvMjvx1cbIF6y7HnaEfCnVZJ7+hp3UuZDV7vm3oo52OO3eqvY2iz2eipWlxvc
	 Y8yFJ7DtksZhvBOBYC3fSQdW8GFylp9DSSGVpqTOG5LWNOdY3fSjcxoAk3hVBjcNPjKra
	 jWogulnOnLhq4Cm65NCjgsNGODDu+lW+tUHBSxXg6cD+P5YAXAGLbcITE12LZkGWfqRj5
	 8pP+ewDURCnhtdRRkuJ1l2Z9tuUnNL9nVY1nCEHeCcEvyn84Hf03REaseZeru6jfZZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Khinvj77;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0C82606A31A;
	Sat, 12 Dec 2026 16:43:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Khinvj77
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 18FE91F00936;
	Sat, 12 Dec 2026 16:43:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797093804;
	bh=Q0TJ6n7QDnr7MI/lSZWw2sxA3BeCGPLOuzrvBoYyo5I=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Khinvj77SM9p07wTK0+n/JL8elZUwdCRIR/84hXKZjHxSONZbVi5/SAJpqXTLCWyt
	 b8tijyVuG+B9HhkScXLbEAhzbOIxfTklko9ATS+w7iWrOII/OYoE6aNo90Tntnp02K
	 mWsvj3ivt+SpWE66DmdMMJ3Ps1HHSSA2ic0INArWzHJRCJqmC+yliHS0RerLMqXKPX
	 AisoUzRpG1ybtkldgjFZMD5+F8Ux8nx1TX37vkCSKabBIUJJCClyRFWF9wzLR0s+S2
	 B1/VN9AWd+WqARj90OPwRQ2O+RFu2fpt4mBKliSdkXimWOb0wL8cr+QeqiLK+m6la4
	 oHZRmo8ApZ61w==
Subject: Re: [PATCH net-next 04/15] can: gs_usb:
 gs_usb_host_frame_header_valid(): new function to validate the host frame
 header
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net,
 kernel@pengutronix.de
Date: Sat, 12 Dec 2026 16:43:23 +0000
Message-ID: <179709380361.3148.17194720820967069095@kernel.org>
In-Reply-To: <20261211164003.4117333-5-mkl@pengutronix.de>
References: <20261211164003.4117333-5-mkl@pengutronix.de>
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

- [Low] The patch deletes the `id < GS_MAX_TX_URBS` guard from
  gs_get_tx_context() (drivers/net/can/usb/gs_usb.c).

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but tx_ctx_lock
  only covers the check in gs_get_tx_context(), not the use and release…

--

can: gs_usb: gs_usb_host_frame_header_valid(): new function to validate the host frame header

This commit adds gs_usb_host_frame_header_valid(), which validates the
header of received host frames. It moves the echo_id range check out of
the echo path of gs_usb_receive_bulk_callback() and into the new function,
and drops the range check from gs_get_tx_context(). The out of range and
unused echo_id messages are now rate limited and print the value in
decimal and hex.

Link: https://patch.msgid.link/20261208-b4-gs_usb-fixes-part2-v2-4-8ea2abd349a5@pengutronix.de

> diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
> index 874f584635d75..bd1d2956388e8 100644
> --- a/drivers/net/can/usb/gs_usb.c
> +++ b/drivers/net/can/usb/gs_usb.c
> @@ -390,14 +390,13 @@ static struct gs_tx_context *gs_get_tx_context(struct gs_can *dev,
>  {
>  	unsigned long flags;
>  
> -	if (id < GS_MAX_TX_URBS) {
> -		spin_lock_irqsave(&dev->tx_ctx_lock, flags);
> -		if (dev->tx_context[id].echo_id == id) {
> -			spin_unlock_irqrestore(&dev->tx_ctx_lock, flags);
> -			return &dev->tx_context[id];
> -		}
> +	spin_lock_irqsave(&dev->tx_ctx_lock, flags);
> +	if (dev->tx_context[id].echo_id == id) {

[Severity: Low]
With the id < GS_MAX_TX_URBS check gone, gs_get_tx_context() indexes
dev->tx_context[] directly with an id supplied by the USB device.

This can't be reached today. The only caller is
gs_usb_receive_bulk_callback(), and it calls
gs_usb_host_frame_header_valid() first. That function rejects echo_id
values in [GS_MAX_TX_URBS, GS_HOST_FRAME_ECHO_ID_RX), and
GS_HOST_FRAME_ECHO_ID_RX takes the RX branch. This is still true at the
end of the series: gs_get_tx_context() has no check of its own, and the
validator is still the only guard.

The comment above the helper only says:

/* Get a tx context by id.
 */

It doesn't say that callers must validate id first. Would it make sense
to keep the bound in gs_get_tx_context(), or to document the
precondition? Otherwise a new caller, or a reordering of the checks,
could read tx_context[] out of bounds.

>  		spin_unlock_irqrestore(&dev->tx_ctx_lock, flags);
> +		return &dev->tx_context[id];
>  	}
> +	spin_unlock_irqrestore(&dev->tx_ctx_lock, flags);
> +
>  	return NULL;
>  }

[ ... ]

> @@ -756,20 +776,15 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
>  
>  		gs_usb_rx_offload(dev, skb, hf);
>  	} else { /* echo_id == hf->echo_id */
> -		if (hf->echo_id >= GS_MAX_TX_URBS) {
> -			netdev_err(netdev,
> -				   "Unexpected out of range echo id %u\n",
> -				   hf->echo_id);
> -			goto resubmit_urb;
> -		}
> -
>  		txc = gs_get_tx_context(dev, hf->echo_id);

[Severity: High]
This is a pre-existing issue, not one introduced by this patch.
tx_ctx_lock only covers the in-use check inside gs_get_tx_context().
After that, the echo slot and the context are used and released without
the lock:

gs_usb_receive_bulk_callback() {
    ...
		skb = dev->can.echo_skb[hf->echo_id];
		stats->tx_packets++;
		stats->tx_bytes += gs_usb_get_echo_skb(dev, skb, hf);
		gs_free_tx_context(txc);

		atomic_dec(&dev->active_tx_urbs);
    ...
}

__can_get_echo_skb() and can_free_echo_skb() in
drivers/net/can/dev/skb.c both read priv->echo_skb[idx] and then set it
to NULL, with no locking.

Can this race with the usb_submit_urb() failure path in
gs_can_start_xmit()?

CPU1: gs_can_start_xmit()
    txc = gs_alloc_tx_context(dev);       /* echo_id N now visible */
    ...
    can_put_echo_skb(skb, netdev, idx, 0);
    atomic_inc(&dev->active_tx_urbs);
    rc = usb_submit_urb(urb, GFP_ATOMIC); /* fails, e.g. -ENODEV */
    atomic_dec(&dev->active_tx_urbs);
    can_free_echo_skb(netdev, idx, NULL);
    gs_free_tx_context(txc);

CPU0: gs_usb_receive_bulk_callback(), device sends echo_id N
    txc = gs_get_tx_context(dev, N);      /* succeeds */
    skb = dev->can.echo_skb[N];
    gs_usb_get_echo_skb(dev, skb, hf)
        -> __can_get_echo_skb()           /* same skb queued to rx-offload */
    gs_free_tx_context(txc);
    atomic_dec(&dev->active_tx_urbs);

Suppose both CPUs read echo_skb[N] before either stores NULL. Would the
skb then be freed on CPU1 while CPU0 queues it, giving a use-after-free
or double free? Both paths also call atomic_dec(), so active_tx_urbs
could go negative.

The driver's own comment, "bad devices send bad echo_ids", suggests that
a buggy or malicious device sending echoes for in-use slots is expected.

There is a related case. If an echo for N arrives between
gs_alloc_tx_context() and can_put_echo_skb(), context N is freed while
its URB is still in flight. Would a later xmit that reuses N then hit the
"echo_skb is occupied" error in can_put_echo_skb()?

The error path in gs_usb_xmit_callback() runs the same lockless
can_free_echo_skb() and gs_free_tx_context() sequence. Most HCDs
serialize bulk IN and OUT completions, which narrows that variant.

The same code is still present at the end of this series. Should the
access to echo_skb[] and the context release happen under tx_ctx_lock?

>  
>  		/* bad devices send bad echo_ids. */
>  		if (!txc) {

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211164003.4117333-2-mkl%40pengutronix.de

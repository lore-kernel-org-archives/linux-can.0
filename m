Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183334;
	b=oU/qb0e3SkQ2HQYt1ns25qJAaD5+m7KCLvPiePtIzC6zOEdmBUCq6/0XRLXJBba/yfGU
	 t4EizaY2ic56vxdeg2nGreJbCYL66kdVSMYIcsFM+ScJ3gnBhOeUvubrkx8bwQ6KgSIjo
	 aUCAzNZ3kmoc+UQbVWwNkmN+eZ0kj3vqwbAqEAM2lx3LucjTVoP+lhaSdQ/7aXBY61tUS
	 Fwmh7eq/4RCBY1pjW0NUdMYPNrbHabP8+FOP0hzUdcb1V2Ndimo0S4pBtYc6cQWz0NHJR
	 sXFHlaXLvdGj9/cpagT9gYvZ4MrvW9YFYI7HiNrArxVwre7dcR/461FxqSk6bEEw6cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183334;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=LN9Npxs65UA9/rgPBoaZmytxLveuyuhsSm3Wl4+kR0o=;
	b=NmcrzF/56zAxEfjyr+vdybCu+Z97rb6S0TKNEKyBn+luFZJirC+g1WqmXPGC5Gdonp6Y
	 V7MvRobo/VzBA06h2yJvhxA4apTn2CV3+yaddxIEPhDvlwFV1tE8u4/hOAD6mc56tKCeA
	 qmL2w0G/92wjmReh9mY+4KxkfuaiyjcWHdJg0nZqIP0Dvd63dDwZL8x+sg7ehOufIk2rf
	 zvlSn5TIh9Qmjo+8KX3H+LyfsFCU1P6iMawR/s62FKHX8X5vzwGkIisKrcMlrAbeN3fWE
	 a6aMXGtvKKqXjlm5YioVLYZ5h0R5+9QB8/Mq8wtHrXyQQ18e/nfZJtoiXhON/Nmxhcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=juh4sd+M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29CBC606A31A
	for <linux-can@vger.kernel.org>; Wed,  2 Dec 2026 03:48:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=juh4sd+M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C6F31F00896;
	Wed,  2 Dec 2026 03:48:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796183333;
	bh=LN9Npxs65UA9/rgPBoaZmytxLveuyuhsSm3Wl4+kR0o=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=juh4sd+MkUSdY5Is+D2Ekl+qEuj8RU294VvbHQ2osJ2Dtd1JqlfGSVRcqrlJMVgUT
	 ROR3a6mvePwdYfYNi4XMO0cHT3f8euF+gpleyflCg1IhnFFn6XWGlX61hKozRWBWEk
	 2ZpSHEsprgw9zJIRTirtMfgIZHQhyYPvC4nUKHtDCC8yPZW3DGzr5ThsBmTBbs1yyD
	 uilZgiH4ZiTEtKAVx/SqYAySgNyv8u1OubrGA+twbv7BMDO/M2Mcb3fw+4gKKTIG5L
	 34eTg9jIKfmMLLy0O5aftDu+0d8POcmI0IHRm19Ba3WoS/Q8o3kVeqKT24lJG7Kgs2
	 T6SubIqbGhgqA==
Subject: Re: [PATCH can-next v3 03/23] can: enable memcg accounting for user
 triggered allocations
From: netdev-bot+sashiko@kernel.org
To: socketcan@hartkopp.net
Cc: linux-can@vger.kernel.org, mkl@pengutronix.de, kuba@kernel.org
Date: Wed, 02 Dec 2026 03:48:52 +0000
Message-ID: <179618333256.3142.17369194225824791952@kernel.org>
In-Reply-To: <20261130-getsockopt-memcg-isotp-v3-3-21d72c15ad1d@hartkopp.net>
References: <20261130-getsockopt-memcg-isotp-v3-3-21d72c15ad1d@hartkopp.net>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] Two CAN allocations that a user can trigger are still not
  charged to any memory cgroup after this patch, so the memcg bypass the…
- [Low] The commit message says the can-gw jobs 'are not changed', but
  adding SLAB_ACCOUNT to the shared rcv_cache in can_init()…

--

can: enable memcg accounting for user triggered allocations

This commit charges CAN allocations that unprivileged users can trigger to
the memory cgroup of the allocating process. That covers socket structures,
receivers, per-netns lists, bcm_op frames, raw and j1939 filters, the isotp
TX buffer and j1939_priv. A few softirq-context and privileged allocations
are left out on purpose, and the commit message gives the reasons.

Link: https://lore.kernel.org/linux-can/350df96b-5f69-490e-b39e-ed6e9bca4754@hartkopp.net/

> diff --git a/net/can/af_can.c b/net/can/af_can.c
> index 0f3051a61aab5..6f958c2bb49d0 100644
> --- a/net/can/af_can.c
> +++ b/net/can/af_can.c

[ ... ]

> @@ -919,7 +921,7 @@ static __init int can_init(void)
>  	pr_info("can: controller area network core\n");
>  
>  	rcv_cache = kmem_cache_create("can_receiver", sizeof(struct receiver),
> -				      0, 0, NULL);
> +				      0, SLAB_ACCOUNT, NULL);

[Severity: Low]

The commit message says the can-gw jobs "are not changed". Doesn't
SLAB_ACCOUNT on the shared rcv_cache also charge the receivers that can-gw
registers?

cgw_register_filter() in net/can/gw.c gets its receiver from
can_rx_register(), and can_rx_register() allocates from rcv_cache:

static inline int cgw_register_filter(struct net *net, struct cgw_job *gwj)
{
	return can_rx_register(net, gwj->src.dev, gwj->ccgw.filter.can_id,
			       gwj->ccgw.filter.can_mask, can_can_gw_rcv,
			       gwj, 0, NULL);
}

So for each can-gw job created via RTM_NEWROUTE, the receiver is now
charged to the memcg of the sending process. The cgw_job itself still comes
from cgw_cache, which cgw_module_init() creates without SLAB_ACCOUNT:

	cgw_cache = kmem_cache_create("can_gw", sizeof(struct cgw_job),
				      0, 0, NULL);

This isn't a functional bug. Could the commit message say that can-gw
receivers are now accounted while the jobs are not, so that it matches the
code?

>  	if (!rcv_cache)
>  		return -ENOMEM;
>  

[ ... ]

> diff --git a/net/can/isotp.c b/net/can/isotp.c
> index 98a7e489ca3e5..3b83507a8c21b 100644
> --- a/net/can/isotp.c
> +++ b/net/can/isotp.c
> @@ -609,7 +609,12 @@ static int isotp_rcv_ff(struct sock *sk, struct canfd_frame *cf, int ae)
>  	if (so->rx.len + ae + off + ff_pci_sz < so->rx.ll_dl)
>  		return 1;
>  
> -	/* PDU size > default => try max_pdu_size */
> +	/* PDU size > default => try max_pdu_size
> +	 *
> +	 * This buffer is not accounted to a memory cgroup: In softirq
> +	 * context the charge would either have to be forced beyond the
> +	 * limit of the cgroup or the reception would fail at the limit.
> +	 */
>  	if (so->rx.len > so->rx.buflen && so->rx.buflen < max_pdu_size) {
>  		u8 *newbuf = kmalloc(max_pdu_size, GFP_ATOMIC);

[Severity: Medium]

Is the memcg bypass from the commit message still reachable through this
buffer?

The buffer can be up to max_pdu_size (MAX_PDU_SIZE, 1025 KiB) per socket. A
local user can trigger it by sending First Frames with a large FF_DL to
their own isotp sockets via loopback. The buffer then stays allocated until
the socket is released. This only applies when max_pdu_size has been raised
above the default.

The commit message points out that a forced GFP_ATOMIC charge could exceed
the limit by up to max_pdu_size per socket. Would a forced charge still be
preferable to no charge at all? A forced charge counts against the cgroup
that owns the socket. An uncharged buffer is invisible to the memcg limit
and to OOM-killer attribution.

A related question about this part of the commit message:

    The j1939 RX sessions are allocated in softirq context
    before a socket is involved and can not be attributed to a process.

Is that accurate? j1939_xtp_rx_rts_session_new() in
net/can/j1939/transport.c returns early unless a local j1939 socket
matches:

	if (!j1939_sk_recv_match(priv, &skcb))
		return NULL;

Only after that does it call j1939_session_fresh_new(), which does:

	skb = alloc_skb(size, GFP_ATOMIC);

The only upper bound on size here is priv->tp_max_packet_size. It defaults
to J1939_MAX_ETP_PACKET_SIZE (about 117 MB), although in practice kmalloc
caps a single buffer at KMALLOC_MAX_SIZE. Point-to-point ETP sessions also
require J1939_ECU_LOCAL_DST, so a locally bound ECU is involved too.

j1939_session_activate() allows one active session per address pair. A
single bound socket could therefore hold sessions from up to about 254
source addresses, each with an uncharged buffer of several MB.

Since a socket is always involved, could these session buffers be charged
to the memcg of the matching socket, or of the now-accounted j1939_priv,
rather than being left unaccounted?

>  

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261130-getsockopt-memcg-isotp-v3-0-21d72c15ad1d%40hartkopp.net

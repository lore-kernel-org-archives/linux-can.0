Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798368983;
	b=5ZUcvoIp3YEqeGjcc77V/pJ2f6jXEIl2e51DMzMpUjNKrQokyB+CUrYnDs8yTYrBY8B7
	 9OJ2IElqhjecQBJNMhXCD9FmxGBL7MYAPviw2c47nrv4HLsVZo7nR9RqLhr3cXZOuGQz3
	 3kkNpKdtXFosMJNXoWrt5RJwph4mJ2TFh4Pt2V7FNKRp9hZsmvFMLaCufYY4siW0IlpzY
	 zJMNn4/VZeLT/j2QA/ibHSrDKIq4oWBFs9M+KVq+Bgp5wt6WrRRR4064eOQzvAvcv2UE3
	 Su1Yhgp6cRKVsDULU5MzYnyEp83fzwkIkvRFLlCujwy0qfqGNm766kWh8/M71UfxcXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798368983;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Qp1FN6BTKm+DGY45GTHPTlAzRa82ZFq56QZ19ZJpqSc=;
	b=18ZGkmU4YhPS72V/Wq5IYLpx4W80O01GcVFJ+wfqETlHifL0LV6PKgqvg9Gzvz1AlFGs
	 8jgbwddg4YsltrKHt06sjq+ltmpwoes7LBjvQZ28CevymOc4I0cdsTftGlNvJsPg+dW+M
	 wgPgaonhT/cmu459VhqcoeR5mi/RYRY59EuLP/s3m3l9NQV/AORUbAu+0VfEhfwbxOXFo
	 a/VcjAWMiSRCmkjlfwPnISzyQ7gYz1VKNn0usqJ5+FX311e8WavU3TKc0gdfFw3NHb6hN
	 /6tDglAQu+J0GwEmZadVc+bBHbUira23Ht3GMZaG9vDemEMdGAM3EFyGKv1wqlZyniA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FPhnF2jK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13102606A33E;
	Sun, 27 Dec 2026 10:56:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FPhnF2jK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D7B281F000DA;
	Sun, 27 Dec 2026 10:56:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798368982;
	bh=Qp1FN6BTKm+DGY45GTHPTlAzRa82ZFq56QZ19ZJpqSc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=FPhnF2jK6sEOqK28X/EJ0SXHeVJchdA/l3QdelTLoWmLMeRKPAaBOaB2SdzzFN0/T
	 aYBSml929GEZWTSirW4GyyNOklGH0nhpRTkcXDierQ6CjlPdwCXEHpj5OL1ZwHDyUc
	 TtmRek+fOyugHKLBtzcWeLuXdyiiMzo7zi46PI9lo62rMjplmjP+R/nNLdpU7zzCge
	 WrRSbKzEwgIqvVODyiM3F5TiHfDo3Ns+RcfFsc10yl4FoHDXT0YIIYmk/RrkB4VCDt
	 QsDLZEmlzDTJPjdNR9Hw+UzZCCNMVhxlkOLq74UZugfgQEW6GppWG+DdNUxbNt9BZn
	 Gu9/xIkEGDnyQ==
Subject: Re: [PATCH can v3 3/3] can: gw: document CGW_FLAGS_CAN_IIF_TX_OK and
 the scope of can_iif
From: netdev-bot+sashiko@kernel.org
To: benjamin.aregger@kognetwork.ch
Cc: mkl@pengutronix.de, mailhol@kernel.org, socketcan@hartkopp.net,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, shuah@kernel.org,
 luca.niederhauser@joluna.ch, linux-kernel@vger.kernel.org,
 linux-can@vger.kernel.org, netdev@vger.kernel.org,
 linux-kselftest@vger.kernel.org
Date: Sun, 27 Dec 2026 10:56:21 +0000
Message-ID: <179836898143.3130.4909263261944557080@kernel.org>
In-Reply-To: <20261225212533.1586186-4-benjamin.aregger@kognetwork.ch>
References: <20261225212533.1586186-4-benjamin.aregger@kognetwork.ch>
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

- [Low] The new CGW_FLAGS_CAN_IIF_TX_OK text in
  include/uapi/linux/can/gw.h (lines 184-185) says that without the flag…
- [Low] The sentence added to CGW_LIM_HOPS in include/uapi/linux/can/gw.h
  (lines 179-180) says the limit "only takes effect when this rule is…
- [Low] The commit message gives the wrong place for the CGW_LIM_HOPS
  documentation.

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but can-gw jobs
  in two network namespaces that form a ring over two vxcan pairs…
- [Medium] This problem wasn't introduced by this patch, but vxcan_xmit()
  in drivers/net/can/vxcan.c loses a frame without incrementing a device…
- [Low] This problem wasn't introduced by this patch, but the
  skb_ext_add() comment in can_can_gw_rcv() (net/can/gw.c:518-521) is…

--

can: gw: document CGW_FLAGS_CAN_IIF_TX_OK and the scope of can_iif

This patch documents the CGW_FLAGS_CAN_IIF_TX_OK flag and the first-rule
behaviour of CGW_LIM_HOPS in the can-gw uapi header. It also clarifies in the
kernel-doc of struct can_skb_ext which interface can_iif holds, and updates
the skb_ext_add() comment in vxcan_xmit(). Only comments are changed.

> Describe the flag in the uapi header, and say in the kernel-doc of
> can_iif which interface the field holds. Also say there that a private
> hop limit (CGW_LIM_HOPS) only takes effect in the first rule that routes
> a frame, and name in vxcan_xmit() every field that is changed in the
> copied skb extension.

[Severity: Low]
This isn't a bug, but does "there" point to the right file? It reads as the
can_iif kernel-doc in include/net/can.h, which does not mention CGW_LIM_HOPS.

The hop limit sentence was added to the CGW_LIM_HOPS description in
include/uapi/linux/can/gw.h instead.

Could the commit message name the uapi header in that sentence?

> diff --git a/drivers/net/can/vxcan.c b/drivers/net/can/vxcan.c
> index 8475e283061a6..d241aafe32404 100644
> --- a/drivers/net/can/vxcan.c
> +++ b/drivers/net/can/vxcan.c
> @@ -68,8 +68,8 @@ static netdev_tx_t vxcan_xmit(struct sk_buff *oskb, struct net_device *dev)
>  
>  	/* the cloned skb points to the skb extension of the already cloned
>  	 * oskb with an increased refcount. skb_ext_add() creates a copy to
> -	 * separate the skb extension data which is needed to start with a
> -	 * fresh can_gw_hops counter in the other namespace.
> +	 * separate the skb extension data, as can_skb_uid and, in another
> +	 * network namespace, can_gw_hops and can_iif are changed below.
>  	 */

[Severity: Low]
This is a pre-existing issue, but should the parallel comment in
can_can_gw_rcv() be updated in the same way? It names only can_gw_hops, while
the code below it also resets can_skb_uid:

net/can/gw.c:can_can_gw_rcv() {
    ...
	/* the cloned/copied nskb points to the skb extension of the original
	 * skb with an increased refcount. skb_ext_add() creates a copy to
	 * separate the skb extension data to modify the can_gw_hops.
	 */
	ncsx = skb_ext_add(nskb, SKB_EXT_CAN);
    ...
	/* force a new CAN UID generation for the routed frame */
	ncsx->can_skb_uid = 0;
    ...
}

>  	csx = skb_ext_add(skb, SKB_EXT_CAN);
>  	if (!csx) {

[Severity: Medium]
This isn't a bug introduced by this patch, but should vxcan_xmit() increment
tx_dropped when skb_ext_add() or the earlier skb_clone() fails?

Both error paths free the skb and return NETDEV_TX_OK without counting the
drop:

drivers/net/can/vxcan.c:vxcan_xmit() {
    ...
	skb = skb_clone(oskb, GFP_ATOMIC);
	if (skb) {
		consume_skb(oskb);
	} else {
		kfree_skb(oskb);
		goto out_unlock;
	}
    ...
	csx = skb_ext_add(skb, SKB_EXT_CAN);
	if (!csx) {
		kfree_skb(skb);
		goto out_unlock;
	}
    ...
}

The missing-peer path in the same function does count it:

	if (unlikely(!peer)) {
		kfree_skb(oskb);
		dev->stats.tx_dropped++;
		goto out_unlock;
	}

When one of these atomic allocations fails, the caller sees the frame as
sent. For a frame routed by can-gw, can_can_gw_rcv() then increments
handled_frames instead of dropped_frames.

[ ... ]

> diff --git a/include/uapi/linux/can/gw.h b/include/uapi/linux/can/gw.h
> index e4f0957554f37..8843d5601cfc8 100644
> --- a/include/uapi/linux/can/gw.h
> +++ b/include/uapi/linux/can/gw.h
> @@ -176,6 +176,16 @@ enum {
>   * frame can be processed as much as 'max_hops' times (which is given at module
>   * load time of the can-gw module). This value is used to reduce the number of
>   * possible hops for this gateway rule to a value smaller then max_hops.
> + * The limit only takes effect when this rule is the first one to route the
> + * frame.

[Severity: Low]
Is this sentence missing the per-namespace scope that the patch gives to
can_iif?

can_can_gw_rcv() applies the private limit whenever the hop counter was 0 on
entry:

	/* first processing of this CAN frame -> adjust to private hop limit */
	if (gwj->limit_hops && ncsx->can_gw_hops == 1)
		ncsx->can_gw_hops = max_hops - gwj->limit_hops + 1;

vxcan_xmit() resets that counter when the frame enters another network
namespace:

	if (!net_eq(dev_net_rcu(dev), dev_net_rcu(peer))) {
		csx->can_gw_hops = 0;

So a CGW_LIM_HOPS rule in the second namespace takes effect even though a rule
in the first namespace has already routed the frame.

Would something like "the first one to route the frame since it last entered
this network namespace" be more accurate?

> + *
> + * CGW_FLAGS_CAN_IIF_TX_OK (flag of struct rtcanmsg):
> + * Allow sending a CAN frame back to its incoming interface, the first one
> + * it appeared on since it last entered this network namespace. Without this
> + * flag the rule skips such frames without counting them, and a rule with the

[Severity: Low]
Is "without counting them" always true here? can_can_gw_rcv() runs two
counting checks before it looks at the incoming interface:

net/can/gw.c:can_can_gw_rcv() {
    ...
	if (csx->can_gw_hops >= max_hops) {
		/* indicate deleted frames due to misconfiguration */
		atomic_inc(&gwj->deleted_frames);
		return;
	}

	if (!(gwj->dst.dev->flags & IFF_UP)) {
		atomic_inc(&gwj->dropped_frames);
		return;
	}

	/* is sending the skb back to the incoming interface not allowed? */
	if (!(gwj->flags & CGW_FLAGS_CAN_IIF_TX_OK) &&
	    csx->can_iif == gwj->dst.dev->ifindex)
		return;
    ...
}

With the default max_hops of 1, a frame that can-gw has already routed once in
this namespace hits the first check.

For example, take the rules can0->can1 with CGW_FLAGS_CAN_ECHO and can1->can0
without CGW_FLAGS_CAN_IIF_TX_OK. A frame received on can0 is echoed on can1
with can_gw_hops = 1, and the second rule then reports it in CGW_DELETED.

If the destination device is down and hops remain, the frame is reported in
CGW_DROPPED instead.

Could the text say "skips such frames without counting them, unless the hop
limit is reached or the destination is down"?

> + * same source and destination interface is rejected. A frame that enters
> + * another namespace via vxcan starts there with a new incoming interface and
> + * hop counter. Routing loops across namespaces are therefore not detected.

[Severity: Medium]
This is a pre-existing issue, and the new text documents it, but can a frame
circulate without any limit when can-gw jobs in two namespaces form a ring
over two vxcan pairs?

vxcan_xmit() resets both fields on every namespace crossing:

	if (!net_eq(dev_net_rcu(dev), dev_net_rcu(peer))) {
		csx->can_gw_hops = 0;
		csx->can_iif = READ_ONCE(peer->ifindex);
	}

Take the pairs a1<->b1 and a2<->b2, with a1 and a2 in namespace A, and b1 and
b2 in namespace B:

namespace A, job a1->a2
  frame on a1 has can_gw_hops = 0, can_iif = a1
  both checks in can_can_gw_rcv() pass, frame is sent on a2
  vxcan_xmit(a2) sets can_gw_hops = 0, can_iif = b2

namespace B, job b2->b1
  both checks in can_can_gw_rcv() pass, frame is sent on b1
  vxcan_xmit(b1) sets can_gw_hops = 0, can_iif = a1
  frame is back on a1 in its initial state

Neither the max_hops check nor the can_iif check in can_can_gw_rcv() fires in
this setup, and CGW_LIM_HOPS does not help because the stored value is
overwritten at the next crossing.

The frame is requeued through netif_rx() until a job is removed, an interface
goes down or the frame is dropped, for example on a full backlog. Setting up
the jobs requires CAP_NET_ADMIN in the initial user namespace.

Would it make sense to keep some hop count across the namespace crossing, so
that such a ring ends?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225212533.1586186-1-benjamin.aregger%40kognetwork.ch

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798183929;
	b=F9Z8sVR201vcuJr4zldsBqVtAf5WsDU/wDIpjz7P1eikj+VaLi6Bb1ZJHdCjWk/dpOdB
	 g5kLvYUSB58/XlR4T0CddIcE95S2oUpthqa9XmC4rFxOz47IgufMXKQ5nNobik/QTXibV
	 M0Gq1XAeIruWHArx32J6dA8/wZVBR9PrgwzTesN1S90JwwShzxXu0+ctXo08rl0GDtFhe
	 nJ8o6OezboxMnkEk5f6/PoPLG47WCECM5Od84bASCt5uUJ+zL4Eg625esaU6aqXu7rqmd
	 w7XdZSY1ijzFHsgsLn86p1AIDYBbJM9NCUE2Ybrhae6OImuOadiCATdGqWAXPElc6Pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798183929;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=PjFq3sN2MeoyBsAsWM3U9rsMpKNvj3S7AYoareQ1azM=;
	b=AP3siRVJjgUXYFAACVh8bk4T5x83aAPS3tsCWQ5ZAVi4UqDpM2YnVw4lgGwZszE0yE1V
	 8WaDnVUZ3Y/UoAwY1S7ie14jS2w5cy1SpxJ+YpJLv99PeEzrJqewSNZZnRrD1l6H9OJnU
	 1Pjk46JaEmBWo0dCCrcVLNT4m04SE9VwM3lgvDb1jC5avB8pgZ4h4KSkrSH/XohIsym6G
	 0u3kzlH8mezD7/o9REl0RrquYE9fMXBiqIUhFwK7HqZSsdHod7qdHX9c91idtmDM/80+3
	 XTbpXR/WRV6Xqe/xJbR+zeASEcM4ixd9Z3fqIRx3PjU+v+js0L58kIVKtaBVmNQE7Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="e4/3QdnQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4579E606A31A;
	Fri, 25 Dec 2026 07:32:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e4/3QdnQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F4211F000D9;
	Fri, 25 Dec 2026 07:32:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798183928;
	bh=PjFq3sN2MeoyBsAsWM3U9rsMpKNvj3S7AYoareQ1azM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=e4/3QdnQhjEffQXTtdhQGwY/4f1P8Ka9xOU20vDM8MWUcu6/Lv3N/s/nTN2x5aoaD
	 UZpXRP+fnwdmvm3tAaOdLtl/3Yir2iFY37c1ksmoPB1PRQ4YOu59HkRdE41Vt832+B
	 76bjF5goxsym0is6JatcB3e/wSs9IB06TnrbLRMYXMVMAVikQgxv3lXGxAJElmeydJ
	 wTAbzmvQIJv9m2zdHKXlm11HSnyZgz0PG8SS7MSUPbfVG5stK81UrLsKpr2Uv4toMa
	 ARcw+lhyfsC7Hw/vT0QQq9/3l713yBKIRBUO483kayW8pNn8s5+RBm1cv3hNkgcszZ
	 hXpBSaRvm7YSw==
Subject: Re: [PATCH can 1/2] can: vxcan: vxcan_xmit(): set the incoming
 interface to the peer
From: netdev-bot+sashiko@kernel.org
To: benjamin.aregger@kognetwork.ch
Cc: mkl@pengutronix.de, mailhol@kernel.org, socketcan@hartkopp.net,
 shuah@kernel.org, luca.niederhauser@joluna.ch, linux-kernel@vger.kernel.org,
 linux-can@vger.kernel.org, linux-kselftest@vger.kernel.org, kuba@kernel.org
Date: Fri, 25 Dec 2026 07:32:07 +0000
Message-ID: <179818392786.3130.16072019715353638818@kernel.org>
In-Reply-To: <20261223182614.3041744-2-benjamin.aregger@kognetwork.ch>
References: <20261223182614.3041744-2-benjamin.aregger@kognetwork.ch>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 (1) · Low: 2

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In drivers/net/can/vxcan.c, vxcan_xmit() now overwrites
  csx->can_iif with peer->ifindex on every cross-namespace crossing, and…
- [Low] The kernel-doc for struct can_skb_ext::can_iif in
  include/net/can.h (line 16) says 'ifindex of the first interface the…
- [Low] The new code in vxcan_xmit() (drivers/net/can/vxcan.c, lines
  88-89) reads peer->ifindex with a plain load while holding only…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but vxcan_xmit()
  in drivers/net/can/vxcan.c resets can_gw_hops (line 81) and…

--

can: vxcan: vxcan_xmit(): set the incoming interface to the peer

This commit makes vxcan_xmit() set can_iif in the CAN skb extension to the
peer's ifindex when a frame crosses into another network namespace. This
prevents can_can_gw_rcv() from comparing interface indexes that belong to two
different namespaces. When both ends are in one namespace, can_iif is left
unchanged.

> diff --git a/drivers/net/can/vxcan.c b/drivers/net/can/vxcan.c
> index 51148a81d1d9d..7235586c8c020 100644
> --- a/drivers/net/can/vxcan.c
> +++ b/drivers/net/can/vxcan.c
> @@ -82,6 +82,12 @@ static netdev_tx_t vxcan_xmit(struct sk_buff *oskb, struct net_device *dev)
>  	/* start with new CAN skb UID in the other namespace */
>  	csx->can_skb_uid = 0;

[Severity: Medium]
This is a pre-existing issue and was not introduced by this patch, but should
the can_gw_hops and can_skb_uid resets in drivers/net/can/vxcan.c:vxcan_xmit()
also depend on a namespace change?

Both run unconditionally, even when the two vxcan ends share a namespace:

	/* reset CAN GW hop counter */
	csx->can_gw_hops = 0;
	/* start with new CAN skb UID in the other namespace */
	csx->can_skb_uid = 0;

The comments and the CAN_VXCAN Kconfig help describe a clean start in each
namespace, and the new can_iif update just below is guarded by net_eq().

Within one namespace, can the hop reset defeat this check in
net/can/gw.c:can_can_gw_rcv(), which is documented as covering circular CAN
routes?

	if (csx->can_gw_hops >= max_hops) {

For example, with the pair v0<->v1 and vcan0 in one namespace, and the jobs
vcan0->v0 and v1->v0:

  job vcan0->v0
    can_gw_hops becomes 1, frame is sent on v0
  vxcan_xmit(v0)
    can_gw_hops = 0, can_iif stays vcan0
  job v1->v0
    hop check passes, can_iif (vcan0) != v0, frame is sent on v0 again

Would a frame first seen on vcan0 then be forwarded indefinitely, even with
max_hops=1?

>  
> +	/* an ifindex is only valid in its own namespace: in another
> +	 * namespace the peer becomes the incoming interface
> +	 */
> +	if (!net_eq(dev_net(dev), dev_net(peer)))
> +		csx->can_iif = peer->ifindex;

[Severity: Medium]
Can this assignment in drivers/net/can/vxcan.c:vxcan_xmit() let a frame
circulate forever in a ring built from two cross-namespace vxcan pairs?

net/can/gw.c:can_can_gw_rcv() has two loop-termination checks:

	if (csx->can_gw_hops >= max_hops) {
	...
	if (!(gwj->flags & CGW_FLAGS_CAN_IIF_TX_OK) &&
	    csx->can_iif == gwj->dst.dev->ifindex)
		return;

vxcan_xmit() already clears can_gw_hops on every crossing, and can_iif is now
replaced on every cross-namespace crossing as well.

For example, take the pairs a0<->a1 and b0<->b1, with a0 and b0 in namespace A
and a1 and b1 in namespace B. Job a1->b1 runs in B and job b0->a0 runs in A,
both without CGW_FLAGS_CAN_IIF_TX_OK. A CAN_RAW socket in A sends one frame on
a0:

  vxcan_xmit(a0)
    can_gw_hops = 0, can_iif = a1
  job a1->b1
    hop check passes, a1 != b1, frame is sent on b1
  vxcan_xmit(b1)
    can_gw_hops = 0, can_iif = b0
  job b0->a0
    hop check passes, b0 != a0, frame is sent on a0 again

Before this patch, can_iif still held the ifindex of a0 at the last step, so
job b0->a0 returned and the frame stopped after one round.

The commit message describes this hazard for the single-namespace case:

> As every crossing resets the hop counter, that frame would circulate forever.

Does the same reasoning apply when the ring spans two namespaces?

[Severity: Low]
Should this read of peer->ifindex in drivers/net/can/vxcan.c:vxcan_xmit() use
READ_ONCE()?

vxcan_xmit() holds only rcu_read_lock() here. If the peer is moved to another
namespace while a sender transmits on dev, the read can overlap the plain
stores in net/core/dev.c:__dev_change_net_namespace(), which run under RTNL:

	dev_net_set(dev, net);
	netdev_unlock(dev);
	dev->ifindex = new_ifindex;

The synchronize_net() call earlier in that function waits only for existing
readers. priv->peer stays published, so later transmissions can still get
here.

No misrouting was found as a result, but KCSAN could report the data race.
vxcan_get_iflink() in the same file already annotates this access:

	iflink = peer ? READ_ONCE(peer->ifindex) : 0;

Would something like this work, with dev_net_rcu() to match the RCU context?

	if (!net_eq(dev_net_rcu(dev), dev_net_rcu(peer)))
		csx->can_iif = READ_ONCE(peer->ifindex);

[Severity: Low]
This isn't a functional bug, but does the kernel-doc for struct can_skb_ext in
include/net/can.h need an update to match this assignment in vxcan_xmit()?

It currently says:

 * @can_iif: ifindex of the first interface the CAN frame appeared on

Once a frame has crossed a cross-namespace vxcan pair, can_iif holds the
peer's index, although the frame appeared on dev in the source namespace
first.

Perhaps: ifindex of the first interface the CAN frame appeared on in the
current network namespace.

> +
>  	skb->pkt_type   = PACKET_BROADCAST;
>  	skb->dev        = peer;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223182614.3041744-1-benjamin.aregger%40kognetwork.ch

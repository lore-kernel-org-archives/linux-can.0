Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798368980;
	b=STdAMeC5eQIruK8rt9zE61m/Lq5TZ4EBqqyMQex1hnh6QgUkyV0ofTBBfv4mHT3W2iPi
	 CPa/1H4oIDTUDiB5VtslZaknYykDl9Ipf3W5Ijsq8/udChGjFkPI7ly0q8arhPJj3+I3R
	 lE3lTfEQgKDHAtL3ZYL1v9Du0m/sWQn7Vcdt26JTFfH+PqAieITwYyvguZKj6aDcylBvF
	 AYUlMJoqPCK1wDe40edviXQlTwAg32/IVLtgV1oUctw1vj79ZsXDPUQYQq7LdKueKrljt
	 OGyccBOSKLNYGol2XrNAdsqY5UlX5gqh/b6BAqthPkfHyfCjzSQZYdPVdObAf/5sZ4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798368980;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ej9yy096okPqRQElBW942ibwT3zTzkOfpJovplZ/f2g=;
	b=PnyWPbvH72LvLaBwbfNbJEiCRMREG0FPkLcBei1300Ye7FXpMwp9LOsDaluRbv5rqkrb
	 Mk/wU7lvHI08Hm/vQtUmeyBF8Ab0EWQqYomQmt9KT1jPGX5Jg1kkeVpvoRbEN2OhdT3Lq
	 N13YsTV1xqqAmoPgTIdny9d4E1q3tXmdCr4r8rrE2Fo8FlUNfYz3wnctmRJhEnwp04Sah
	 ooynMIOZHaind0qKduvjmj8yOPFAoWIevioYYAno5c2/4fH8PSSuBsBe+BS67FzxcS7ml
	 iNavZqYZDW318KmZwTE3F8bGHDEeuhA7vfDPo4l1peIFBi4nN9OqesLwTod2at+5grg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eHZ4DAZ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38C65606A31A;
	Sun, 27 Dec 2026 10:56:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eHZ4DAZ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD86D1F000DA;
	Sun, 27 Dec 2026 10:56:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798368979;
	bh=Ej9yy096okPqRQElBW942ibwT3zTzkOfpJovplZ/f2g=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=eHZ4DAZ5DKZtHPmX4D9iip2cMHb4Wfq1V9rDsZ+GT6Ppu1l7NKs/DtUeh5Go7UbIM
	 ZjTu7OzqoMbvvxYHg8Lv/rkeSBeDuaTvRqIOmWO0HUX7lTULSSnTS4hOqfy/VsK1p6
	 fVqW0chAZpFw5YWZW3q10u7Y/fw356vr1QxP986jxWFAMDVH4xlKlLVx5aSx8G/a7h
	 aA2x+B8bN6hiYkfWuVfPeT+IFXWg4MyFQ1WYxPQGMNdDw1XevS48oaaV1Jdo7SPres
	 jfARxw4H3YW9FzIDfutPt17+SuBslOwTTuL/H03OCSVEV4rqadnTdLtq8D1ZOruUx0
	 qmoU6ctrrRqMQ==
Subject: Re: [PATCH can v3 1/3] can: vxcan: set can_iif and reset the hop
 counter only across namespaces
From: netdev-bot+sashiko@kernel.org
To: benjamin.aregger@kognetwork.ch
Cc: mkl@pengutronix.de, mailhol@kernel.org, socketcan@hartkopp.net,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, shuah@kernel.org,
 luca.niederhauser@joluna.ch, linux-kernel@vger.kernel.org,
 linux-can@vger.kernel.org, netdev@vger.kernel.org,
 linux-kselftest@vger.kernel.org
Date: Sun, 27 Dec 2026 10:56:18 +0000
Message-ID: <179836897833.3130.10464175436865967282@kernel.org>
In-Reply-To: <20261225212533.1586186-2-benjamin.aregger@kognetwork.ch>
References: <20261225212533.1586186-2-benjamin.aregger@kognetwork.ch>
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

Thank you for your contribution! Sashiko AI review found 4 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 2 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] vxcan_xmit() now overwrites can_iif and resets can_gw_hops on
  every namespace crossing.
- [Medium] vxcan_xmit() no longer resets can_gw_hops when both vxcan ends
  are in one namespace.
- [Low] In this patch, the kernel-doc of struct can_skb_ext still defines
  can_iif as the 'ifindex of the first interface the CAN frame appeared…
- [Low] can: vxcan: data race on peer->ifindex in vxcan_xmit() during
  netns move

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but the uAPI text
  for CGW_LIM_HOPS describes a per-rule hop limit without conditions,…

--

can: vxcan: set can_iif and reset the hop counter only across namespaces

This commit makes vxcan_xmit() reset can_gw_hops only when the frame enters
another network namespace, instead of on every transmit. In that case it also
sets can_iif to the ifindex of the peer. Within one namespace, both values are
now kept across a vxcan pair.

Link: https://lore.kernel.org/linux-can/c589afaf-7ace-4055-b2c8-2dac4bc6bae7@hartkopp.net/

> diff --git a/drivers/net/can/vxcan.c b/drivers/net/can/vxcan.c
> index 51148a81d1d9d..8475e283061a6 100644
> --- a/drivers/net/can/vxcan.c
> +++ b/drivers/net/can/vxcan.c
> @@ -77,11 +77,17 @@ static netdev_tx_t vxcan_xmit(struct sk_buff *oskb, struct net_device *dev)
>  		goto out_unlock;
>  	}
>  
> -	/* reset CAN GW hop counter */
> -	csx->can_gw_hops = 0;

[Severity: Medium]
Can this stop forwarding in existing loop-free setups that have can-gw jobs
on both sides of a vxcan pair in one namespace?

Take the jobs can0->vxA and vxB->can1, with vxA and vxB being the pair, and
the default max_hops of 1. The first job sets can_gw_hops to 1, and
vxcan_xmit() no longer resets it because net_eq() is true.

On vxB, every frame is then deleted by the second job:

net/can/gw.c:can_can_gw_rcv() {
    ...
	if (csx->can_gw_hops >= max_hops) {
		/* indicate deleted frames due to misconfiguration */
		atomic_inc(&gwj->deleted_frames);
		return;
    ...
}

max_hops is a module parameter with mode 0444, so an affected system has to
reload can-gw with a higher value.

The private hop limit of the first job now also extends across the pair:

net/can/gw.c:can_can_gw_rcv() {
    ...
	if (gwj->limit_hops && ncsx->can_gw_hops == 1)
		ncsx->can_gw_hops = max_hops - gwj->limit_hops + 1;
    ...
}

With limit_hops = 1 the counter becomes max_hops after the first job, so
wouldn't any later job behind the pair delete the frame, whatever max_hops
is set to?

The commit message says that a setup with the default of one hop stops
forwarding. Is that acceptable for a patch tagged for stable, where such
setups would break on update?

> -	/* start with new CAN skb UID in the other namespace */
> +	/* start with a new CAN skb UID for the peer */
>  	csx->can_skb_uid = 0;
>  
> +	/* reset the hop counter and update the incoming interface only
> +	 * when crossing network namespace boundaries
> +	 */
> +	if (!net_eq(dev_net_rcu(dev), dev_net_rcu(peer))) {

[Severity: Low]
This is a pre-existing issue, but should the CGW_LIM_HOPS text in
include/uapi/linux/can/gw.h say when the limit applies?

It describes the limit without any condition:

 * CGW_LIM_HOPS (length 1 byte):
 * Limit the number of hops of this specific rule. Usually the received CAN

can_can_gw_rcv() in net/can/gw.c applies limit_hops only when the
incremented hop counter equals 1, so only for the first can-gw job that
routes the frame.

With this net_eq() condition in vxcan_xmit(), the same now holds for a
second job behind a vxcan pair in one namespace.

The text is corrected later in the series by "can: gw: document
CGW_FLAGS_CAN_IIF_TX_OK and the scope of can_iif".

> +		csx->can_gw_hops = 0;
> +		csx->can_iif = READ_ONCE(peer->ifindex);

[Severity: Low]
This isn't a functional bug, but is READ_ONCE() on the reader side
enough here? The store it can race with is still a plain one:

net/core/dev.c:__dev_change_net_namespace() {
    ...
	dev_net_set(dev, net);
	netdev_unlock(dev);
	dev->ifindex = new_ifindex;
    ...
}

Moving the peer to another namespace closes only the peer. The sending
device keeps IFF_UP and has no qdisc queue, so __dev_queue_xmit() can
still call vxcan_xmit() during the move. The netif_carrier_off() done by
vxcan_close() doesn't prevent that either, as linkwatch_event() has to
wait for the rtnl_lock() held by the namespace change.

vxcan_xmit() doesn't check whether the peer is running, so it can read
peer->ifindex while __dev_change_net_namespace() writes it.

As the notes below the commit message say, the peer is closed and
synchronize_net() has run before the index changes, so such a frame is
dropped in enqueue_to_backlog() and a wrong can_iif is never used. What
remains is a data race that KCSAN can report with CONFIG_KCSAN_STRICT=y.
The default CONFIG_KCSAN_ASSUME_PLAIN_WRITES_ATOMIC=y hides it.

Would it make sense to use WRITE_ONCE() for dev->ifindex in
__dev_change_net_namespace()? That would also pair with other lockless
readers such as vxcan_get_iflink(). Or would you prefer an early
netif_running(peer) check in vxcan_xmit(), which would also avoid the
skb_clone() and skb_ext_add() for frames that are dropped anyway?

[Severity: Medium]
Can a locally originated frame now circulate forever in a ring of can-gw
jobs across two namespaces, whatever max_hops is?

can_can_gw_rcv() in net/can/gw.c uses only can_gw_hops and can_iif to stop
circular routes, and vxcan_xmit() now overwrites both on every namespace
crossing.

For example, with the pairs vxA1/vxB1 and vxA2/vxB2:

namespace A: job vxA1->vxA2
namespace B: job vxB2->vxB1

socket in A sends on vxA2
  can_iif = ifindex(vxA2), hops = 0
vxcan_xmit() crosses to B
  can_iif = ifindex(vxB2), hops = 0
job vxB2->vxB1
  hops = 1
vxcan_xmit() crosses to A
  can_iif = ifindex(vxA1), hops = 0
job vxA1->vxA2
  hops = 1, forwarded to vxA2 again

Before this patch, can_iif still held ifindex(vxA2) when the frame returned
to A, and the last job stopped it here:

net/can/gw.c:can_can_gw_rcv() {
    ...
	if (!(gwj->flags & CGW_FLAGS_CAN_IIF_TX_OK) &&
	    csx->can_iif == gwj->dst.dev->ifindex)
		return;
    ...
}

Now neither this check nor the max_hops check matches.

Frames that entered such a ring from a third interface already looped
before, as the hop counter was always reset.

The commit message says that loops across namespaces are not detected and
that the stale index stopped some of them. Could it also say that loops which
ended at the originating interface are now endless, given the stable tag?

[Severity: Low]
This isn't a runtime bug, but does the kernel-doc of struct can_skb_ext in
include/net/can.h still match this assignment in vxcan_xmit()?

 * @can_iif: ifindex of the first interface the CAN frame appeared on

When the frame enters another namespace, can_iif is now the ifindex of the
vxcan peer and no longer that of the first interface.

The kernel-doc is corrected later in the series by "can: gw: document
CGW_FLAGS_CAN_IIF_TX_OK and the scope of can_iif".

> +	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225212533.1586186-1-benjamin.aregger%40kognetwork.ch

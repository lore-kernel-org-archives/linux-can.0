Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454369;
	b=JLsqMTnVhedIZUqdpAYuKwu1RBwQWytywJ3YN278yqyBCsdTVb4qsTQy4WsdoxGUtaB5
	 r2ZTlEDXr3ShENch2mmbGjd3SFbmzGBtvrVEiEwwsf9JywNWWeq3PIXp2ieA3kgh/WLEn
	 PU6OpmhqjPXEzpm0QnbQQYnRWAdvb48gThdrMnJ47twkK2Lnpc8h51csI/kEKK8ccemEp
	 9X52Lj2MXXwkcPVE9AWue4tuKBZUbIdV9/tS1NMn7QIldpgkXmtNN62+1SNGMD7mJsjyK
	 GIPbcwHXWluxqSWQyqqd3iah0eJO7o9f/i6Z108fzlv3aaeQSsKWfaUARqUmpSPy+SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454369;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=PPtL41HT9fzU/NmdvlksIOGKd10pwzDvdKZX/Zhwlfw=;
	b=qsWLlshVuWBjHvxN53zgT3+r2HG7Kn8+5Qn2uz74vhLNNQPbTdkAkjp87aOaF8lmr4Vj
	 JR4ooGwS9kIiAHsMi69Cl7/CB95doyiOnneHFS+LFyD1FrDbjzhIgKtgwfRRhqVF1N5ep
	 Aajs2RO4EHR+Oslj+tvO1qRZnn7QKQEiqGydQ92JpcXWcBeaYXag3HI23/QI9eJqC/cAV
	 AAl8lWOaazXqEzvf4MrKoHaPGsatIoON3mv+wWWWpoH6Z56vQUOxw0REBUp+NjMA7xfME
	 l8Myp5O3ATro1AXyk9bTeEDw1fMTypuWCtb2tRfkH89x/Es0JhQXp74oY1sdw44xnbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dna3mDSx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DD03606A31F;
	Mon, 28 Dec 2026 10:39:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Dna3mDSx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1CBE41F000D9;
	Mon, 28 Dec 2026 10:39:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798454369;
	bh=PPtL41HT9fzU/NmdvlksIOGKd10pwzDvdKZX/Zhwlfw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Dna3mDSxRPqMtIXaE35rA0XfbFlv0FGFFRUaTAHTc4gRv4WF23sDS4nPxI7UpRsRd
	 Y9+Wq3QB6nZmklDYU5+H03IjHjrX8G7OFinhlAdw1t1D9i+7KIjuDEhs8VmuV+s5jW
	 +mtbExMlcja1QhrhtxIHCYdFi5C3rjLdAkar9oW60wsnbenhl6rx+q7DF4NSNr8cxk
	 3riBHABXzjYKQgCLeV59yiLd2cSPdAKYcEIRMmwvqLKbEcIrY7U2gWzntuV4fAJnko
	 plGMkMZihS0XdQ3Hee5J7aPNRQfdwxP9Secm+uVe1eJhgh6rKPuDljp3wGdV7BhYN7
	 2arx7Ln9vB2AA==
Subject: Re: [PATCH can v4 1/3] can: vxcan: set can_iif and reset the hop
 counter only across namespaces
From: netdev-bot+sashiko@kernel.org
To: benjamin.aregger@kognetwork.ch
Cc: mkl@pengutronix.de, mailhol@kernel.org, socketcan@hartkopp.net,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, shuah@kernel.org,
 luca.niederhauser@joluna.ch, linux-kernel@vger.kernel.org,
 linux-can@vger.kernel.org, netdev@vger.kernel.org,
 linux-kselftest@vger.kernel.org
Date: Mon, 28 Dec 2026 10:39:27 +0000
Message-ID: <179845436762.3130.11372294813878888712@kernel.org>
In-Reply-To: <20261226213526.238269-2-benjamin.aregger@kognetwork.ch>
References: <20261226213526.238269-2-benjamin.aregger@kognetwork.ch>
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] On every network namespace crossing, vxcan_xmit()
  (drivers/net/can/vxcan.c:86-89) now overwrites can_iif with the peer's…
- [Medium] When both vxcan ends are in one namespace, vxcan_xmit()
  (drivers/net/can/vxcan.c:86-89) no longer resets can_gw_hops.
- [Low] The kernel-doc of struct can_skb_ext (include/net/can.h:16)
  defines can_iif as the 'ifindex of the first interface the CAN frame…
- [Low] include/uapi/linux/can/gw.h:174-178 documents CGW_LIM_HOPS as
  limiting the hops 'of this specific rule'.
- [Low] can: vxcan_xmit() TOCTOU race with netns change while skb is in
  backlog

--

can: vxcan: set can_iif and reset the hop counter only across namespaces

This patch changes vxcan_xmit() to set can_iif to the ifindex of the peer and
to reset can_gw_hops only when a frame enters another network namespace.
Within one namespace, both values are now kept across a vxcan pair, so can-gw
hops are counted through it.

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
> -	/* start with new CAN skb UID in the other namespace */
> +	/* start with a new CAN skb UID for the peer */
>  	csx->can_skb_uid = 0;
>  
> +	/* reset the hop counter and update the incoming interface only
> +	 * when crossing network namespace boundaries
> +	 */
> +	if (!net_eq(dev_net_rcu(dev), dev_net_rcu(peer))) {
> +		csx->can_gw_hops = 0;

[Severity: Low]
This is a narrow race with limited impact, but can the namespace
comparison here be out of date by the time the frame is received?

vxcan_xmit() compares the two namespaces and sets can_gw_hops and
can_iif, but netif_rx() only queues the skb on the per-CPU backlog. The
namespace used for delivery is read later, in net/can/af_can.c:

can_receive() {
    ...
	struct net *net = dev_net(dev);
    ...
}

The v2 changelog notes say that the peer is closed and synchronize_net()
has run before its namespace and index change, and that netif_rx() drops
frames for a device that is not running. That covers new frames, but
does it also cover an skb that is already in the backlog?

For example, with both ends in namespace A:

CPU0                                CPU1
vxcan_xmit()
  net_eq() is true, can_gw_hops
  and can_iif are kept
  netif_rx() queues the skb
                                    __dev_change_net_namespace(peer, B)
                                      netif_close(peer)
                                      synchronize_net()
                                      dev_net_set(peer, B)
                                      peer->ifindex = new_ifindex
process_backlog()
  can_rcv()
    can_receive()
      dev_net(peer) is now B

__dev_change_net_namespace() doesn't flush the backlog queues, and
neither process_backlog() nor can_receive() checks netif_running(). If
backlog processing is delayed long enough, for example in ksoftirqd, the
frame enters namespace B with the hop count and can_iif from namespace
A. A can-gw job newly created in B could then drop or misroute it.

The same can happen when the peer moves from one foreign namespace to
another, where can_iif holds the ifindex the peer had before the move.

At worst this affects a few in-flight frames while an administrator
moves the interface, and can_iif could already be stale before this
patch. The new part is that can_gw_hops can now be stale as well, as it
was always reset before.

Is this window considered acceptable? If not, where would be the right
place to close it, in vxcan or in the generic namespace change code?

[Severity: Medium]
Can this break existing loop-free setups that have both vxcan ends in one
namespace?

With the default max_hops of 1, consider these two jobs:

    can0   -> vxcan0
    vxcan1 -> can1

The first job sets can_gw_hops to 1. vxcan_xmit() in drivers/net/can/vxcan.c
now keeps that value because net_eq() is true, and the second job then deletes
every frame:

net/can/gw.c:can_can_gw_rcv() {
    ...
	if (csx->can_gw_hops >= max_hops) {
		/* indicate deleted frames due to misconfiguration */
		atomic_inc(&gwj->deleted_frames);
		return;
    ...
}

Before this patch the unconditional reset let these frames through.

If the first job has a private hop limit of 1, the second job drops the frame
for any max_hops value, because can_can_gw_rcv() has already raised the
counter to max_hops:

	if (gwj->limit_hops && ncsx->can_gw_hops == 1)
		ncsx->can_gw_hops = max_hops - gwj->limit_hops + 1;

The commit message does say that a setup routing on both sides with the
default of one hop stops forwarding. As the patch is also tagged for stable,
is it intended that such setups stop forwarding after a stable update, with no
error reported to the sender?

[Severity: Low]
Should the CGW_LIM_HOPS description in include/uapi/linux/can/gw.h be updated
for this change? It currently says:

 * CGW_LIM_HOPS (length 1 byte):
 * Limit the number of hops of this specific rule. Usually the received CAN

can_can_gw_rcv() in net/can/gw.c applies limit_hops only when the incremented
counter is 1, that is, on the first can-gw hop of the frame. Since
vxcan_xmit() no longer resets can_gw_hops within one namespace, a rule behind
a same-namespace vxcan pair now ignores its configured limit.

For example, with max_hops >= 3 and vxcan0/vxcan1 in one namespace:

    can0   -> vxcan0
    vxcan1 -> can1     with CGW_LIM_HOPS = 1

The second job increments the counter to 2 and skips the limit, so the frame
can be routed again after can1. The limit applied here before this patch.

The commit message mentions that the private limit of the second job no longer
applies. The uAPI text doesn't mention the first-hop restriction, though, and
the netlink request is still accepted and dumped as if the limit were active.
The CGW_LIM_HOPS text is also unchanged at the end of the series.

> +		csx->can_iif = READ_ONCE(peer->ifindex);

[Severity: Low]
This isn't a functional problem, but does the kernel-doc of struct can_skb_ext
in include/net/can.h still match this assignment in vxcan_xmit()? It says:

 * @can_iif: ifindex of the first interface the CAN frame appeared on

When a frame crosses a network namespace, can_iif is now replaced with the
ifindex of the vxcan peer. The field then holds the first interface since the
frame last entered the current namespace.

The uAPI text added later in the series by "can: gw: document
CGW_FLAGS_CAN_IIF_TX_OK" describes the incoming interface that way, while
include/net/can.h stays unchanged. Could the kernel-doc be updated to match?

> +	}

[Severity: Medium]
Does anything still stop a frame that circulates through can-gw jobs in two
namespaces?

can_can_gw_rcv() in net/can/gw.c uses only can_gw_hops and can_iif to stop
such a frame, and vxcan_xmit() now overwrites both on every namespace
crossing.

For example, with vxcan pairs (a1,b1) and (a2,b2) connecting namespaces A and
B, and these jobs:

    A: a1 -> a2
    B: b2 -> b1

a single CAN frame sent by a local socket on a2 would do this:

raw_sendmsg() on a2
    can_iif = ifindex(a2), can_gw_hops = 0

vxcan_xmit(a2), entering B
    can_iif = ifindex(b2), can_gw_hops = 0
    job b2 -> b1 passes both checks

vxcan_xmit(b1), entering A
    can_iif = ifindex(a1), can_gw_hops = 0
    job a1 -> a2 passes both checks

vxcan_xmit(a2), entering B
    same state as in the first round

The increment in can_can_gw_rcv() is discarded at the next crossing:

	ncsx->can_gw_hops = csx->can_gw_hops + 1;

netif_rx() requeues the frame each time, so no recursion limit applies and the
frame circulates until a job or an interface is removed or set down.

Before this patch can_iif kept the ifindex of a2, so job a1 -> a2 dropped the
frame after one round:

	if (!(gwj->flags & CGW_FLAGS_CAN_IIF_TX_OK) &&
	    csx->can_iif == gwj->dst.dev->ifindex)
		return;

Frames entering such a ring from another interface, such as a physical can0,
could already loop before this patch. The new part is the lost termination for
locally sent frames.

The commit message acknowledges this:

    Until now the stale index stopped some of them; it no longer does.

Would it make sense to add a replacement bound, for example a count of
namespace crossings that is carried over in the skb extension?

> +
>  	skb->pkt_type   = PACKET_BROADCAST;
>  	skb->dev        = peer;
>  	skb->ip_summed  = CHECKSUM_UNNECESSARY;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261226213526.238269-1-benjamin.aregger%40kognetwork.ch

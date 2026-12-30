Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593016;
	b=jZ18Fi4d2xaj0saOUM1tK3LXwZYwbajWBGCmIeTlJUXfynaIOuoCbLt9HcKV8vJ9BHqs
	 +Dc/WrlLCTA610rVOz0wkBJmOZOpUVSGnBJiAZb34Rmd05bciwQf+3i6f2aozxjY5uj2i
	 mK8SJ3lf5EOXJHBiG8o879UtgfuEcvOelVK7t5spAjL/BkxoUEvYw+IuBwSKVoCJnz0Ca
	 NrH6xpMrhvwiX+7DNv8wxe1zNi5QkcFoZ8LT3RdrAm9gDHB5tSKel64AQicT8DiTExqQv
	 xS9fQWdocBmNjfV4RQlTUzMej96nCmhefO8kUTQK5/QY7zAvCGCYQo1TL3J2HkKFlTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593016;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=TPBut5YoVmsQ0DAGD+vj67OuquOlHHQ4u9jWZbz2fyA=;
	b=KwwdHNcF7bhr0XXh67P97APXroC+m9SSqPv+36iKSjBnx4U3lSdGQCY8d72g64FFBM4/
	 dtXPw2evN2TyclZcVJ5SFKezMSbAs1xmzgWgzh9tFLPlIu/UvR+WWW5BQXkq5mreji5ao
	 OdoUzI7tEkIisqj8R6SSf+lv5BkFV9W+QxA+ToyW56/XTkS/zg2g+wCqAnB8POUtmBPK9
	 q/1K5esww0Llq7aG5mrFnpbdH4QSSk9N6TX/o7tSLvnaCjGIDUtgQsCaICZcWItWLgBPB
	 wgfJjqCpwfSRuTuG5M9HKnl3/Zo3iX7E1cTswSoApLGO0ec7mKBJfRL/VGvmDc6PDsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k5vFvtog;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38CE5606A31F;
	Wed, 30 Dec 2026 01:10:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k5vFvtog
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C289C1F000D9;
	Wed, 30 Dec 2026 01:10:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798593015;
	bh=TPBut5YoVmsQ0DAGD+vj67OuquOlHHQ4u9jWZbz2fyA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=k5vFvtogzNZjRLw0aw9vOHfPcGBui2Kvg66i8ag+Vb/NkuUczKeDMXoljRnmcKd/H
	 CwipQD9BD0EQ0p5v6STrMutTvnyBSGkrAGkhrmg4Zv7qpijtqyf/yuV9rY8freHGio
	 w3Vu4F0q4YcoaqMT7oTuyethxrJ9mOT63aXsl4igVJCO10wSWbW8swGYOM0bIEZrbx
	 hJW29jfmAuTuzbQ8BsyDGkWYXRbBcMn9euTiNCmvwT4oWYLcIJNOU5zzgaWLOQOWKW
	 V9gg6e1VdsNwYrS4q+NpVEFyfmzEFPNIIRs9XFyBFSLL9QqKAxZaT7pNwaEEbhfxFF
	 Q2mvi44myUgww==
Subject: Re: [PATCH can v5 1/3] can: vxcan: set can_iif and reset the hop
 counter only across namespaces
From: netdev-bot+sashiko@kernel.org
To: benjamin.aregger@kognetwork.ch
Cc: mkl@pengutronix.de, mailhol@kernel.org, socketcan@hartkopp.net,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, shuah@kernel.org,
 luca.niederhauser@joluna.ch, linux-kernel@vger.kernel.org,
 linux-can@vger.kernel.org, netdev@vger.kernel.org,
 linux-kselftest@vger.kernel.org
Date: Wed, 30 Dec 2026 01:10:14 +0000
Message-ID: <179859301426.3130.12448471369305326311@kernel.org>
In-Reply-To: <20261228120629.2800847-2-benjamin.aregger@kognetwork.ch>
References: <20261228120629.2800847-2-benjamin.aregger@kognetwork.ch>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 4 (2)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] When a frame crosses namespaces, vxcan_xmit()
  (drivers/net/can/vxcan.c lines 86-89) now replaces `can_iif` as well…
- [Low] The kernel-doc for `can_skb_ext::can_iif` in include/net/can.h
  (line 16) still says "ifindex of the first interface the CAN frame…
- [Low] The comment above skb_ext_add() in vxcan_xmit()
  (drivers/net/can/vxcan.c lines 69-73) says the extension copy "is…
- [Low] The CAN_VXCAN help text in drivers/net/can/Kconfig (lines 43-44)
  says "To have a clean start in each namespace the CAN GW hop counter…
- [Low] can: vxcan_xmit() TOCTOU with netns change while skb is queued in
  backlog

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but
  include/uapi/linux/can/gw.h (lines 174-178) documents CGW_LIM_HOPS as…
- [Low] This problem wasn't introduced by this patch, but vxcan_xmit()
  updates the shared `dev->stats` and `peer->stats` counters with plain…

--

can: vxcan: set can_iif and reset the hop counter only across namespaces

This commit makes vxcan_xmit() reset can_gw_hops only when a frame enters
another network namespace, and sets can_iif to the ifindex of the peer in that
case. Within one namespace the can-gw hops are now counted across a vxcan
pair.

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

[Severity: Low]
This isn't a runtime problem, but should the comment above skb_ext_add() in
vxcan_xmit() be updated as well? It still says:

	/* the cloned skb points to the skb extension of the already cloned
	 * oskb with an increased refcount. skb_ext_add() creates a copy to
	 * separate the skb extension data which is needed to start with a
	 * fresh can_gw_hops counter in the other namespace.
	 */

The hop counter is now reset only when the namespaces differ, while
can_skb_uid is cleared on every transmit.

For a pair within one namespace, the private copy is still needed for the
can_skb_uid write, but the comment gives a reason that no longer applies
there.

>  
> +	/* reset the hop counter and update the incoming interface only
> +	 * when crossing network namespace boundaries
> +	 */
> +	if (!net_eq(dev_net_rcu(dev), dev_net_rcu(peer))) {
> +		csx->can_gw_hops = 0;

[Severity: Low]
Can the result of this net_eq() check be stale by the time the frame is
received? This is a narrow race with no memory safety impact, but
vxcan_xmit() decides here, while netif_rx() only queues the skb on the
per-CPU backlog and can_receive() looks up dev_net(dev) later.

The v2 changelog says that the peer is closed and synchronize_net() has
run before its namespace and index change, and that netif_rx() drops
frames for a device that is not running. That covers new transmits, but
does it cover a frame which is already queued?

enqueue_to_backlog() checks netif_running() only at enqueue time.
__dev_change_net_namespace() does not call flush_all_backlogs(), and
synchronize_net() does not drain skbs that are still queued, for example
when process_backlog() has used up its quota and the rest is left to
ksoftirqd:

  CPU0                                CPU1
  vxcan_xmit()
    net_eq() is true, hops and
    can_iif are left unchanged
    netif_rx() queues the skb
                                      __dev_change_net_namespace(peer)
                                        netif_close(peer)
                                        synchronize_net()
                                        dev_net_set(peer, net_B)
                                        peer->ifindex = new_ifindex
  process_backlog()
    can_receive()
      dev_net(peer) is now net_B

The frame then shows up in net_B with the can_gw_hops and can_iif values
from the old namespace. A can-gw job newly added there could drop it
because of the hop limit or a chance ifindex match. If the peer was
already in another namespace and is moved again, can_iif likewise holds
the ifindex from before the move.

A stale can_iif was possible before this patch too, but can_gw_hops was
always reset, so the leftover hop count is new.

Only frames in flight during the move are affected, and moving the
device needs CAP_NET_ADMIN. Is this acceptable for vxcan, or should the
backlog be flushed when a device changes its namespace, which would be a
change in net/core/dev.c rather than here? If it is acceptable, could
the changelog note be adjusted, as it reads as if the race cannot
happen?

[Severity: Low]
Should the CAN_VXCAN help text in drivers/net/can/Kconfig follow this change?
It currently says:

	  To have a clean start in each namespace the CAN GW hop counter is
	  set to zero.

It mentions neither that the counter is kept when both ends are in the same
namespace, nor that can_iif is updated on a namespace crossing.

With both ends in one namespace and the default max_hops of 1, a second can-gw
job behind the pair now sees can_gw_hops == 1, and can_can_gw_rcv() deletes
the frame. Could a user reading the help text expect the counter to be zero
there?

[Severity: Low]
This is a pre-existing issue and was not introduced by this patch, but does
the CGW_LIM_HOPS description in include/uapi/linux/can/gw.h match the
implementation? It says:

 * CGW_LIM_HOPS (length 1 byte):
 * Limit the number of hops of this specific rule.

can_can_gw_rcv() in net/can/gw.c applies the limit only when the rule is the
first can-gw job to process the frame, and silently skips it otherwise:

	/* first processing of this CAN frame -> adjust to private hop limit */
	if (gwj->limit_hops && ncsx->can_gw_hops == 1)
		ncsx->can_gw_hops = max_hops - gwj->limit_hops + 1;

This patch extends the mismatch to a second job behind a same-namespace vxcan
pair, as the commit message notes for cangw -l.

For example, with max_hops=3, job A routes a frame into vxcan0, and job B with
limit_hops=1 receives it from vxcan1 in the same namespace:

  before: B sees 0 hops and sets the counter to 3, no further routing
  after:  B sees 1 hop, increments it to 2 and skips the limit, so one more
          job can route the frame

Could the uAPI text mention the first-hop condition?

> +		csx->can_iif = READ_ONCE(peer->ifindex);

[Severity: Medium]
Can this let a circular can-gw route across two namespaces forward a frame
forever, where the original can_iif used to stop it?

can_can_gw_rcv() in net/can/gw.c uses only can_gw_hops and can_iif to stop
circular routing, and vxcan_xmit() now rewrites both on every crossing.

For example, take the vxcan pairs a0<->b0 and a1<->b1, with a0/a1 in namespace
X and b0/b1 in namespace Y, and these jobs without CGW_FLAGS_CAN_IIF_TX_OK:

  X: a0 -> a1
  Y: b1 -> b0

When a CAN_RAW socket sends a frame on b0:

  b0 => a0 crossing    can_gw_hops = 0, can_iif = a0
  job a0 -> a1         both checks pass, frame is forwarded
  a1 => b1 crossing    can_gw_hops = 0, can_iif = b1
  job b1 -> b0         both checks pass, frame is forwarded
  b0 => a0 crossing    the cycle repeats

Before this patch can_iif stayed at the ifindex of b0, so job b1 -> b0 stopped
the frame here:

	if (!(gwj->flags & CGW_FLAGS_CAN_IIF_TX_OK) &&
	    csx->can_iif == gwj->dst.dev->ifindex)
		return;

Each further frame sent on b0 would add another circulating frame in softirq
context, until an interface goes down or a job is removed.

Creating the jobs needs CAP_NET_ADMIN, and the cross-namespace hop reset
predates this patch, so frames that first appeared on another interface could
already loop in this topology.

The commit message does mention this trade-off:

    Loops across namespaces are not detected, as each
    namespace starts with a new incoming interface and hop counter. Until now
    the stale index stopped some of them; it no longer does.

Would it make sense to add some other bound for frames that keep crossing
namespaces?

[Severity: Low]
This has no runtime effect, but should the kernel-doc for struct can_skb_ext
in include/net/can.h be updated too? It still says:

 * @can_iif: ifindex of the first interface the CAN frame appeared on

With this assignment in vxcan_xmit(), can_iif is replaced whenever a frame
enters another namespace, so it holds the first interface in the current
namespace rather than the first interface overall.

The later patch "can: gw: document CGW_FLAGS_CAN_IIF_TX_OK" describes the
namespace-scoped meaning in include/uapi/linux/can/gw.h, but leaves this
kernel-doc unchanged.

Maybe something like: "ifindex of the first interface the CAN frame appeared
on since it entered the current network namespace"?

> +	}
> +
>  	skb->pkt_type   = PACKET_BROADCAST;
>  	skb->dev        = peer;
>  	skb->ip_summed  = CHECKSUM_UNNECESSARY;

[Severity: Low]
This is a pre-existing issue and was not introduced by this patch, but can the
statistics updates in vxcan_xmit() in drivers/net/can/vxcan.c lose counts on a
multi-queue device? Just below this hunk the function does:

	if (netif_rx(skb) == NET_RX_SUCCESS) {
		srcstats->tx_packets++;
		srcstats->tx_bytes += len;
		peerstats = &peer->stats;
		peerstats->rx_packets++;
		peerstats->rx_bytes += len;
	}

The missing-peer path has the same kind of update with
dev->stats.tx_dropped++.

vxcan does not set dev->lltx, so the core serializes transmits only with a
lock per TX queue. If the device is created with numtxqueues greater than one,
two CPUs transmitting on different queues hold different locks while they
modify the same counters, and rcu_read_lock() gives no mutual exclusion.

With the default single queue the TX lock covers this. Would DEV_STATS_INC()
and DEV_STATS_ADD(), or per-CPU stats, be a better fit here?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228120629.2800847-1-benjamin.aregger%40kognetwork.ch

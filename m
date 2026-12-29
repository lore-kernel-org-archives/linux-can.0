Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546040;
	b=Fn0Gh7YSrZY+nvvzPLmXEP8E9qwLZ0TGcGg0ti0GwlCNbwbfovX/IlRjnAgXaR+NNHV8
	 aCl8dXHUUQkDwowyL4Gj6/XPbRtlXJ2mJKbjqn8etx+zSPHmn435nMyb6v6DfwBVbrFP7
	 iQrtfyOSAdFL3xvXBXjq/UMWQj7501mspx/OJ787jsqgc2HEzM75K/28omTiAvO2JujM/
	 s5dYKOKF+LQHaFQlL/eXGIoTpYbNaM0X3NMNcgktpYhNh/ex1cts6cF9FbMwgRkQDx/R4
	 qcQjprxn79eI39ZEtI4EywHAJbmCZT/PjKzJ2jUB9NCzc2nvr9tWv8K8UtvMG+I7jyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546040;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=nEydRafpCHatbVqDBK4fgOvKohmQTdJHOlofaHSzm1E=;
	b=rwjOTLXxd0u5kkZdBpPpLDGD+VWqvqE4fjtK3doJxi8Q4n/sWxtZ4IM5ukHPRHJiQ5y6
	 XgZ5lQrIQTyTHQSNHKip66HDtHAj1qtUcglGYxDtbcL30L6vaMxdCA+2DiqWfXuIyq6J5
	 7V51Fm76I7dZ03XDmem81HU+uSnWql9LOamV3tWlhJa94EHESX3RV2bC6hCPrTuAaaU7b
	 PsZ71p+3lkGKom1Qao65AIL2xro+4u5+vSIn9X9zgWbq3JEUQ5BQQb0vRJQFXHns5Lg7P
	 XkY+HoJA9Wn6gpW4jd/3zTK/F524glRTSDq7qUINbS1FLrZmgGADVoUgQdT6xNsLppQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XBksfFbA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95E5B606A31F
	for <linux-can@vger.kernel.org>; Tue, 29 Dec 2026 12:07:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XBksfFbA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 32E871F000DA;
	Tue, 29 Dec 2026 12:07:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798546040;
	bh=nEydRafpCHatbVqDBK4fgOvKohmQTdJHOlofaHSzm1E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XBksfFbALIw8WfG67I9onTXtZ+zgEKGImjpa67JxVFFoYkmgkeRgIRd3Ly6zYJBmf
	 SgL5KpgHTIbwZHYiFtlGfa7W4I0K/wvIGrnQcnd+LFNlAF3v5fyLQ/AyuwxHATDUmo
	 xE4vIbc87YqewooJUR2kXSLoN1NJsb5T2e1sdLYaHqQ32o4KQNxvqEXL11LwToshBj
	 RJl+Sbgf0Pz9QchNasMR3RoXrTsrpAIW+K6RRNSYHbqmOImW9yJp94Kd0rZWPpIeZ8
	 hn7H0gW1gPu5kX/aEXAX9K14ZpqM5MbHQWrhBKkY4HwBULiPscX7DhGxwcRTX7OUsA
	 4kp7jVsCosFOA==
Message-ID: <sashiko-outbox-291480@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can v5 1/3] can: vxcan: set can_iif and reset the hop
 counter only across namespaces
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmVuamFtaW4gQXJlZ2dlciAoSEVTUyBBRyk=?= <benjamin.aregger@kognetwork.ch>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261228120629.2800847-2-benjamin.aregger@kognetwork.ch>
References: <20261228120629.2800847-1-benjamin.aregger@kognetwork.ch>
 <20261228120629.2800847-2-benjamin.aregger@kognetwork.ch>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 12:07:19 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] can: vxcan_xmit() TOCTOU with netns change while skb is queued
  in backlog
- [Low] can: vxcan_xmit() data race on peer->ifindex during netns
  migration
--

commit acefbbab8f5a0a791e7457dbd14dc961617d989f
Author: Benjamin Aregger (HESS AG) <benjamin.aregger@kognetwork.ch>

can: vxcan: set can_iif and reset the hop counter only across namespaces

This commit updates vxcan_xmit() to reset csx->can_gw_hops and set
csx->can_iif to the peer's ifindex only when dev and peer are in different
network namespaces.

Link: https://lore.kernel.org/linux-can/c589afaf-7ace-4055-b2c8-2dac4bc6bae=
7@hartkopp.net/

> diff --git a/drivers/net/can/vxcan.c b/drivers/net/can/vxcan.c
> index 51148a81d1d9d..8475e283061a6 100644
> --- a/drivers/net/can/vxcan.c
> +++ b/drivers/net/can/vxcan.c
> @@ -77,11 +77,17 @@ static netdev_tx_t vxcan_xmit(struct sk_buff *oskb, s=
truct net_device *dev)
>  		goto out_unlock;
>  	}
> =20
> -	/* reset CAN GW hop counter */
> -	csx->can_gw_hops =3D 0;
> -	/* start with new CAN skb UID in the other namespace */
> +	/* start with a new CAN skb UID for the peer */
>  	csx->can_skb_uid =3D 0;
> =20
> +	/* reset the hop counter and update the incoming interface only
> +	 * when crossing network namespace boundaries
> +	 */
> +	if (!net_eq(dev_net_rcu(dev), dev_net_rcu(peer))) {
> +		csx->can_gw_hops =3D 0;
> +		csx->can_iif =3D READ_ONCE(peer->ifindex);

[Severity: Low]
Can READ_ONCE(peer->ifindex) race with the plain write to dev->ifindex in
__dev_change_net_namespace()?

Because vxcan_setup() sets tx_queue_len to 0, dev uses noqueue_qdisc.
While CPU0 holds rtnl_lock() in __dev_change_net_namespace(),
linkwatch_event() scheduled by vxcan_close() -> netif_carrier_off(dev)
blocks on rtnl_lock(), so dev stays IFF_UP and keeps calling vxcan_xmit().

CPU0                                CPU1
__dev_change_net_namespace(peer)
  rtnl_lock()
  netif_close(peer)
    vxcan_close(peer)
      netif_carrier_off(dev)
  dev_net_set(peer, net_B)
                                    vxcan_xmit(oskb, dev)
                                      !net_eq(dev_net_rcu(dev),
                                              dev_net_rcu(peer))
  peer->ifindex =3D new_ifindex       READ_ONCE(peer->ifindex) <-- data race

Under CONFIG_KCSAN_STRICT=3Dy, the unmarked store triggers a KCSAN
data-race report against READ_ONCE(peer->ifindex), even though
enqueue_to_backlog() later drops the skb on !netif_running(peer).
Checking netif_running(peer) before this block would avoid the race.

> +	}
> +
>  	skb->pkt_type   =3D PACKET_BROADCAST;
>  	skb->dev        =3D peer;
>  	skb->ip_summed  =3D CHECKSUM_UNNECESSARY;

[Severity: Low]
If peer moves to another namespace while an skb is queued in the softnet
backlog, does that skb enter the new namespace with a stale csx->can_iif
and an unreset csx->can_gw_hops?

CPU0                                CPU1
vxcan_xmit(oskb, dev)
  net_eq(net_A, net_A) =3D=3D true
  netif_rx(skb)
    enqueue_to_backlog(skb)
      netif_running(peer) =3D=3D true
      __skb_queue_tail(...)
  /* backlog deferred */
                                    __dev_change_net_namespace(peer, net_B)
                                      netif_close(peer)
                                      synchronize_net()
                                      dev_net_set(peer, net_B)
                                      peer->ifindex =3D new_ifindex
process_backlog()
  __netif_receive_skb(skb)
    can_rcv() -> can_receive(skb, peer)
      dev_net(peer) =3D=3D net_B        <-- stale can_iif, unreset can_gw_h=
ops

When dev and peer are in the same namespace, vxcan_xmit() leaves
csx->can_gw_hops unreset and csx->can_iif set to net_A's ifindex.
Unlike unregister_netdevice_many_notify(), __dev_change_net_namespace()
never calls flush_all_backlogs(), so queued skbs survive the move.

When process_backlog() later dequeues skb, neither __netif_receive_skb()
nor can_receive() checks netif_running(peer).  can_receive() delivers
the frame into net_B with the stale csx->can_iif and unreset
csx->can_gw_hops, so a can-gw job in net_B can drop or mis-route it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228120629.2800=
847-1-benjamin.aregger@kognetwork.ch?part=3D1

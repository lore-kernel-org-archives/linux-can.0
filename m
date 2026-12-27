Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798407376;
	b=fN1rX3d/x5N0nKFFawLGQWV5nIAW+dcbfF36Fd0+msgqpCgf2ISf7xYj4A/dUn/qgz8z
	 XSj9lN/gTWvub64WVPeNgprKt0haivkfz+eLTtCO35uBWHTA4w+jRpKDyici1MZvn7PHe
	 AKOmajCinoeyxVwwsKDRknw5bih7vfqVQSEaFYkpwacI0VrANJLhVjACPEtJvX30Ib62d
	 BRhejUbqeI0fIJr9JApJIsvtnOmqSoqLHNlwGwNyfhKGQH0jakhVGRDn2Qz7rMGMhb+Aa
	 4uX+H1IT00G6Llt49TYdPBSulpJ6h5oD+gbYL9CVVuomMhqtnKxlfDx+OWpAt9yBNvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798407376;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=4Z4+jn5H7JqshqgqjwenO+PRRMtJT5Mq46D2DKzOdqc=;
	b=xX0rkyzW/TwqxJ+PSTNl72ACDSln1ZeOL1bAwv8NHUl7KtlGWe0QR8SbDyZCiQE0t/0X
	 ILg/6tjcJdsUstSbaY02cddLcn2aUxSP9ia4ldIKmC/MlB/vA1Srai/LqROuMpvXPTMBA
	 jBLBaq0ldsb9joCA8u0ItW2rHyiuGaEwsw/6Es3G5DYLpLviAsUM+REj6UGX6AreMbKjf
	 6LxIsWUL3vZvuiBtUNGuAsCXg9tjBLoa+ngsdUYG9mfTIpYe0WIq2xvG/KnCk5NdQdGhS
	 uzGcPWGaFh8/8yi+tZVf3yUCum/JkWy7zmSffuFZcqrVy2l3ytJ1eS0/L7yM78SrGHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OewFnQbh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C64D606A32A
	for <linux-can@vger.kernel.org>; Sun, 27 Dec 2026 21:36:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OewFnQbh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9EB8B1F000DA;
	Sun, 27 Dec 2026 21:36:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798407375;
	bh=4Z4+jn5H7JqshqgqjwenO+PRRMtJT5Mq46D2DKzOdqc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OewFnQbhW2cZtIs+W+xuLNgFhQXuCzgf+EPNdGfS+DkUzc4t5JDJht06qFSk0K6E2
	 6bC1Gv1F9q9hpKdtMGIBDn8+GdayhEqOe5b0xk09dGs3UweMMz2xh2ZYgwv0Tg2+9o
	 5EeSxJnMDklvgJfMmbnCRVhrQ+7zMW7fyZqDbEGUKqfVQYkVEeC2BlfyYPkrNYpnAG
	 irEhQJfHzCJr/LRaFfxe0GRfnKDKf47TURgHe+dMzOImnyI2NGDbEDCrXRb1BiIFmV
	 E0AQaFpiFs8SJSJxwK5SCZz/xVcMmIxiu/7fT2eAYGRhMicrad+QOoC8bcAfW9BLA0
	 PD1KNuxCGeILg==
Message-ID: <sashiko-outbox-289807@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can v4 1/3] can: vxcan: set can_iif and reset the hop
 counter only across namespaces
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmVuamFtaW4gQXJlZ2dlciAoSEVTUyBBRyk=?= <benjamin.aregger@kognetwork.ch>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261226213526.238269-2-benjamin.aregger@kognetwork.ch>
References: <20261226213526.238269-1-benjamin.aregger@kognetwork.ch>
 <20261226213526.238269-2-benjamin.aregger@kognetwork.ch>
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
Date: Sun, 27 Dec 2026 21:36:15 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] can: vxcan_xmit() TOCTOU race with netns change while skb is in
  backlog
- [Low] can: vxcan: data race on peer->ifindex in vxcan_xmit() during
  netns move
--

commit 5cb62a7e37db8140d01414eb44b7852e42dd7b98
Author: Benjamin Aregger (HESS AG) <benjamin.aregger@kognetwork.ch>

can: vxcan: set can_iif and reset the hop counter only across namespaces

This commit updates vxcan_xmit() to reset can_gw_hops and set can_iif to
peer->ifindex only when dev and peer belong to different network
namespaces.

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
> +	}

[Severity: Low]
Can a frame queued by netif_rx() be delivered into a new network namespace
with a stale csx->can_iif and unreset csx->can_gw_hops?

vxcan_xmit() evaluates net_eq() before netif_rx() queues the skb onto the
per-CPU backlog.  __dev_change_net_namespace() does not flush backlogs
(peer stays NETREG_REGISTERED), and can_receive() does not check
netif_running(peer):

CPU0                              CPU1
vxcan_xmit(oskb, dev)
  net_eq(net_A, net_A) =3D=3D true
  netif_rx(skb) /* queued */
                                  __dev_change_net_namespace(peer, net_B)
                                    netif_close(peer)
                                    synchronize_net()
                                    dev_net_set(peer, net_B)
                                    peer->ifindex =3D new_ifindex
<softirq>
process_backlog()
  ... -> can_receive(skb, peer)
    dev_net(peer) =3D=3D net_B        <-- delivered with stale can_iif/hops

When process_backlog() later runs, can_receive() delivers the skb into
net_B carrying net_A's csx->can_iif and unreset csx->can_gw_hops, so a
can-gw job in net_B can mis-drop or mis-route the frame.

[Severity: Low]
Does READ_ONCE(peer->ifindex) introduce a KCSAN data race with
__dev_change_net_namespace() when peer moves between network namespaces?

Because vxcan uses noqueue_qdisc and linkwatch_event() blocks on
rtnl_lock(), netif_carrier_off(dev) from netif_close(peer) does not stop
__dev_queue_xmit() from calling vxcan_xmit() while peer is migrating:

CPU0                              CPU1
__dev_change_net_namespace(peer)
  rtnl_lock()
  netif_close(peer)
    netif_carrier_off(dev)
    /* linkwatch waits on rtnl */
                                  __dev_queue_xmit(oskb)
                                    vxcan_xmit(oskb, dev)
  dev->ifindex =3D new_ifindex;         READ_ONCE(peer->ifindex) <-- data r=
ace

__dev_change_net_namespace() updates dev->ifindex with an unmarked store,
so under CONFIG_KCSAN_STRICT=3Dy this triggers a KCSAN data race report,
even though enqueue_to_backlog() drops the frame on !netif_running(peer).

Checking netif_running(peer) before entering this block, or using
WRITE_ONCE() for dev->ifindex in __dev_change_net_namespace(), avoids it.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226213526.2382=
69-1-benjamin.aregger@kognetwork.ch?part=3D1

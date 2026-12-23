Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798051052;
	b=30fQ3ZenghI6hc8sWpusSPzLeESM1H6Rydu0Q9fCMSnJpwGtE31wM60iMxvbTEpdZCKl
	 H9MCG3iWcYa3oC1sliqH4KK0fjuMuexcQwmhd3pZ0sEupCcSXtrppjGNOCE8KtMvmA0ec
	 xY0j/+DR8q/3WUeLABOAY8+aOQ/60G1pKLsUFZeY3AIBkqQ/Ix0CGlS4AGWT8ClWS2Cx9
	 vaasevNY/dbUrBXA0+HqwkFMgxHgmVRDNuuFutYDCUlR4Fwj3l86c6OOenzF3DpOEXC8h
	 rJtvlizwWeCyfHkxPSaCbG8eyDZbihjBZ9EqoEO2waJaAX/0WWH3qdskx0R8k6R7vfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798051052;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=pmvQoCeuFsPJRUabVUek3sFlJ1WowVSBlP37HLC3ec8=;
	b=X5zQn2M+1U1hgwEWhjUy/KaFAbUlWiteaHA5bC98R+Y4TzI9bkYZjKTAXLW07gd9Vf1k
	 zIx3kLOO0+gn7nJkuMSfelzZKoe+PaRZJnPa1hu/RJjAYnVrFv3h7Z75DCBrhDVvJKkQG
	 qX8Zgc3nEPKk8p8LpQ0pcNxlM479m9uFiiEqCFe709kOnGD8y8nfiMzqTJrA3u9NqTO0H
	 XvN62nInsZVyf4euwO9kGIS8HqPrLs3Oe8U6CMAjOcTUwZz6nl6HE+mPsCp8o0y7wm7fc
	 Yq0ayX7X4ljdB1mmyD8bwpxSehAX+TGbBYiy5ZZVnLzOPDsD4tlisocRi2VSjFjTGaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Iv/eSorY";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F9D4606A31A
	for <linux-can@vger.kernel.org>; Wed, 23 Dec 2026 18:37:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iv/eSorY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ECFCE1F000D9;
	Wed, 23 Dec 2026 18:37:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798051052;
	bh=pmvQoCeuFsPJRUabVUek3sFlJ1WowVSBlP37HLC3ec8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Iv/eSorYlOd4q78bTEZyORGpWBWCWsoBo1+Sf95AQf9cmCkvwOoa9mXbvWfb4/Pcm
	 slnlPA7m1HCjDLCrntNO2EPAW9GvXUgWvRo5ConMouOh2LePUkl9+zWXgFb5Ft75dY
	 tQEwctwca/tmiXDUbNblV+5BkQimFGSJn0QRjWlyyW6moIdp0vOp/r3a7H74TIWtMr
	 uOEIUN7ekaj7HJv6ViSKMvcrKWv8ZRRCXJlL52QQDeVy0U5PAzwY/MKiSRvD5yIp+9
	 ETK5caND4CQAp+JznWVdJs1Nx2DsVQcWnRmc9sxjuCyCxAPfnjY5dsDaslMfLqiQPS
	 yEO1pMCYrgQMQ==
Message-ID: <sashiko-outbox-286539@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can 1/2] can: vxcan: vxcan_xmit(): set the incoming
 interface to the peer
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmVuamFtaW4gQXJlZ2dlciAoSEVTUyBBRyk=?= <benjamin.aregger@kognetwork.ch>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261223182614.3041744-2-benjamin.aregger@kognetwork.ch>
References: <20261223182614.3041744-1-benjamin.aregger@kognetwork.ch>
 <20261223182614.3041744-2-benjamin.aregger@kognetwork.ch>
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
Date: Wed, 23 Dec 2026 18:37:31 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] can: vxcan: data race and torn read of peer netns and ifindex
  in vxcan_xmit()
--

commit 8c6f4a8ff4d11b4f7dcc9d2ebf96be2122f88aab
Author: Benjamin Aregger (HESS AG) <benjamin.aregger@kognetwork.ch>

can: vxcan: vxcan_xmit(): set the incoming interface to the peer

This commit updates vxcan_xmit() to set csx->can_iif to peer->ifindex when
transmitting a CAN frame to a peer in a different network namespace.

> diff --git a/drivers/net/can/vxcan.c b/drivers/net/can/vxcan.c
> index 51148a81d1d9d..7235586c8c020 100644
> --- a/drivers/net/can/vxcan.c
> +++ b/drivers/net/can/vxcan.c
> @@ -82,6 +82,12 @@ static netdev_tx_t vxcan_xmit(struct sk_buff *oskb, st=
ruct net_device *dev)
>  	/* start with new CAN skb UID in the other namespace */
>  	csx->can_skb_uid =3D 0;
> =20
> +	/* an ifindex is only valid in its own namespace: in another
> +	 * namespace the peer becomes the incoming interface
> +	 */
> +	if (!net_eq(dev_net(dev), dev_net(peer)))
> +		csx->can_iif =3D peer->ifindex;
> +
>  	skb->pkt_type   =3D PACKET_BROADCAST;
>  	skb->dev        =3D peer;
>  	skb->ip_summed  =3D CHECKSUM_UNNECESSARY;

[Severity: Medium]
Can reading dev_net(peer) and peer->ifindex here race with
dev_change_net_namespace(peer)?

vxcan_xmit() runs under rcu_read_lock() without checking IFF_UP on peer.  W=
hen
dev_change_net_namespace(peer) holds rtnl_lock(), netif_carrier_off(dev) in
vxcan_close(peer) cannot deactivate dev until linkwatch_event() acquires
rtnl_lock(), so vxcan_xmit() can keep running after synchronize_net().

If dev and peer start in net_A (peer->ifindex =3D=3D 5) and peer is moved t=
o net_B
(new_ifindex =3D=3D 2), dev_change_net_namespace() updates nd_net and ifind=
ex in
two separate stores:

CPU0                              CPU1
                                  dev_change_net_namespace(peer, net_B)
                                    rtnl_lock()
                                    netif_close(peer) -> vxcan_close()
                                      netif_carrier_off(dev)
                                    synchronize_net()
                                    dev_net_set(peer, net_B)
vxcan_xmit(oskb, dev)
  dev_net(peer)  [sees net_B]
  csx->can_iif =3D peer->ifindex  <-- reads stale ifindex 5
                                    peer->ifindex =3D 2

This records net_A's stale ifindex in csx->can_iif for a frame entering net=
_B,
so can-gw in the peer namespace can wrongly drop or misroute it.  In additi=
on,
dev_net(peer) uses rcu_dereference_protected() and peer->ifindex lacks
READ_ONCE() (unlike vxcan_get_iflink()), causing data races on both fields.

Checking READ_ONCE(peer->flags) & IFF_UP under rcu_read_lock() and dropping
frames while peer is down (matching veth) would prevent both the data races
and the torn read, since dev_change_net_namespace() clears IFF_UP and finis=
hes
synchronize_net() before updating nd_net and ifindex.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223182614.3041=
744-1-benjamin.aregger@kognetwork.ch?part=3D1

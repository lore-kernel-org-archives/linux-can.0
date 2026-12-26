Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798320376;
	b=GBwqiImrsuX1MJX0qCyRpMvANWiCYCDmKpel2APO9huSnYAmVGtQIEiYPT+2zL5RB8jZ
	 RwtZndRvssqTGwmh1OS2QuBDDoflddTM4p+7jicG/uY/hmu0Vdb+VJPY1HO+cFvSyHoqC
	 nBspvYaDr3vAB6i9Xmp6RKkOhMBEbtY6L+6TA4uOc8DHJSvNHSRjDxQpf0Gfdu5+JnSsY
	 W6KQeJpyfEcL1JVXiVjtVhUYOXQm+3cTWNMwIpp6xgvI9UD3BWS4EuFhBU0C2ac0UotPB
	 YkimJYASEtBYOfSVa5AkExAgTobYCLCq5wd0NIfo1d6eWche3YPUSegmYydrBwgAPRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798320376;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IeVGvbYQ716p1v04q1V5fjvn5Wlk7XM4XLdwVOl7gcg=;
	b=jAHUvhhjQXArcQHuwE0isfmemde8W1UcbykyV+qJ5zmOW8GoWrxv6aTk46zvOCp3KpKt
	 f17gPDTk0ALQDAPtTlPFH6jNRd1m7oOj/U0YYmqbxOEmevqrZVUh3pmKeMPYR4dvegB76
	 0tIA0PTnBhZ2wqysUuqjouheR/LGBWcI3S6N5F/hFd1Yzq6JtzbrB66ZGSs4rRQiGbwEu
	 GKNxLStp9xc0Xg3upTgo5TGZ9DFRxlsqjiPovjTVTOPihEUUohf4/1ClQLcvrphJDlGxb
	 bFmM7/VDTwXYNKcmOi/Z8br3hlSpEN00yXij2IOQuVezPU49wzGB/zDMZ95PFVMPnFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hO58Af6r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EBA6606A320
	for <linux-can@vger.kernel.org>; Sat, 26 Dec 2026 21:26:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hO58Af6r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 96EA61F000D9;
	Sat, 26 Dec 2026 21:26:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798320375;
	bh=IeVGvbYQ716p1v04q1V5fjvn5Wlk7XM4XLdwVOl7gcg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hO58Af6r5iY6yADIaDT/LhnjXA5BTv//N0V7DIyRvhite4N7vP+xa1uwzIR/jdzSL
	 8Dz6qny2iW73x0+yWCFkFyaIGlJbhNe/bAK/HlxuZt8uEYXxncBcoxeW/mtgzh71s/
	 Hn0FN+nlpJMWVk+4WhdBYNZAo/ruVzDi7cSb5VMGtYTS2VUdKzvXMwcdZOg4tCta6N
	 ligkPrC/8zRea5xpYpqmX3FPfI0aq8XMqx7Ufbk2Mp/CxbxORXVvDMQzOtwQ3FjXwm
	 B9vk719sEBlVDdIETyYXa+HLiAQlsdm3fAyuqVHR49Vz+PjKNHpp/o+uB0lukm7bQV
	 l/o0tjPsK4cOQ==
Message-ID: <sashiko-outbox-289258@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can v3 1/3] can: vxcan: set can_iif and reset the hop
 counter only across namespaces
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmVuamFtaW4gQXJlZ2dlciAoSEVTUyBBRyk=?= <benjamin.aregger@kognetwork.ch>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261225212533.1586186-2-benjamin.aregger@kognetwork.ch>
References: <20261225212533.1586186-1-benjamin.aregger@kognetwork.ch>
 <20261225212533.1586186-2-benjamin.aregger@kognetwork.ch>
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
Date: Sat, 26 Dec 2026 21:26:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] can: vxcan: data race on peer->ifindex in vxcan_xmit() during
  netns move
--

commit 0652f0637f8853917961ff64bc4683837ccdf628
Author: Benjamin Aregger (HESS AG) <benjamin.aregger@kognetwork.ch>

can: vxcan: set can_iif and reset the hop counter only across namespaces

This commit updates vxcan_xmit() to reset csx->can_gw_hops and set
csx->can_iif to the peer's ifindex only when the peer is in a different
network namespace.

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
Can READ_ONCE(peer->ifindex) race with __dev_change_net_namespace()?

When peer moves namespaces, __dev_change_net_namespace() closes peer and
calls netif_carrier_off(dev) under rtnl_lock().  linkwatch_event() then
blocks on rtnl_lock(), so dev stays IFF_UP with noqueue_qdisc and another
CPU can run vxcan_xmit() alongside the plain store to peer->ifindex:

CPU0                                CPU1
__dev_change_net_namespace(peer)
  rtnl_lock()
  netif_close(peer)
    vxcan_close(peer)
      netif_carrier_off(dev)
      (linkwatch waits on rtnl)
                                    __dev_queue_xmit(dev)
  dev_net_set(peer, net)              vxcan_xmit(oskb, dev)
  peer->ifindex =3D new_ifindex         READ_ONCE(peer->ifindex) <-- data r=
ace

Because vxcan_xmit() does not bail out when !netif_running(peer), this
triggers a KCSAN data race under CONFIG_KCSAN_STRICT=3Dy, even though
enqueue_to_backlog() later drops the frame.

Checking netif_running(peer) early in vxcan_xmit(), or using WRITE_ONCE()
for the ifindex store in __dev_change_net_namespace(), would avoid the
race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225212533.1586=
186-1-benjamin.aregger@kognetwork.ch?part=3D1

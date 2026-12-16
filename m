Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391686;
	b=nzA1shr1nHdaW+MEq0s7eaivDvXmutvXRTBXL/XOvyNhsot+z4Ppe1ZrNyKkj0IwGWbU
	 pW7kLoXXoG56ieMsvwYF1pNQe6uGwWft3iU2hHfL/9RPkv7O7v5H3aqzjQsQH0/Pztl4w
	 3GRBggibPFXyEmwonsId3oYnZikzVK5d+CpAw04xS62S9HQIuDpLK83noHc+Ued4QIFnB
	 GF+qF80zD2XEBvBz+0Y5zGv2YLrP4dpLyP3fH2uoHnGTSV5lXS/tSoiDawfaAtIOMzgjd
	 dfGv1oeQQ/fglEAjXrChnCtCX4yzwFDqujQvM76mtBv4L6PrGheZu6MHWkPMQexrIyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391686;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MhxbkqiQ5MQFSt2MgjblYec1KBbB+ULxQ1X9EHlxr5k=;
	b=mcbQcRK3/NtnHO80UKbsmyHeMYKUMnzAeRmmudmj0dRoCpliwABYOSObO9OjzCiWFkZA
	 3CtuvW+7xc/F55Ld7LllN4NJ2ZISZDCopqN2C9QSxEyXrTjlfuTqvL6aRzlbvdmhOUYcW
	 eMUhqZK5l6sUxtVspTZy0rbE4KqrkJzAxyCmfvnhkLTVuj0gX2+H+aw4DZ29K/+mmKsSR
	 fPUmbL81RlHeD0rAQAUzUsWlEP8cXfL7XsIaBcHFB4DwWqy2j+c82Lrcj0a3FFCk5xywi
	 xz5vUCCSBdoOBKe99EDdrTUHy2O0jCZwMheoaWHro7azDqGTPIpvkcVOY9ql69lQxMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SNeJfXY9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65BD9606A31D
	for <linux-can@vger.kernel.org>; Wed, 16 Dec 2026 03:28:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SNeJfXY9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 081F91F00936;
	Wed, 16 Dec 2026 03:28:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797391686;
	bh=MhxbkqiQ5MQFSt2MgjblYec1KBbB+ULxQ1X9EHlxr5k=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SNeJfXY9u2NwIPKi/IsvYj2aojuW038zNorNU1atyiFb2gCoJs+qYl9KsXOb5H8Tb
	 obFzjGNatFcezGYmZPEMO4TTgg7n6hrDe3KB+jh0mdb81gpq5PSNF95t9zGDsasLW4
	 1Eq/TOsyQ8VClDvafHcMXqoAO7HGUhzhKAhHz0JgG0MSBKc7uEKZaSzoIzeLzdndMD
	 1ddP7dCWbbzd43wMbWwo/oJvFyQZppKFj8rkDCrNAeeX14d4OfVn8ohUDYLYRRbuZ4
	 R3up41wR3hqzHZq6jMcT7KHS4bTOB9ojN09Q5xq/+kpgTNjM1vZaMNuTr7WEw0jRzP
	 082n3KdKMJe7Q==
Message-ID: <sashiko-outbox-271977@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND net v10 07/10] can: rockchip_canfd: serialize TX
 with bus-off and restart
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cunhao Lu" <1579567540@qq.com>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261216-rockchip-canfd-restart-close-v10-7-5343c16241a2@qq.com>
References: <20261216-rockchip-canfd-restart-close-v10-0-5343c16241a2@qq.com>
 <20261216-rockchip-canfd-restart-close-v10-7-5343c16241a2@qq.com>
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
Date: Wed, 16 Dec 2026 03:28:05 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] can: rockchip_canfd: manual restart races bus-off reset and
  carrier-off
--

commit acc0ec93193ff860b32f00a7c6c1f591d20a9e6a
Author: Cunhao Lu <1579567540@qq.com>

can: rockchip_canfd: serialize TX with bus-off and restart

This commit serializes TX submission and RX echo filtering against bus-off
and restart using tx_lock and tx_enabled, and suspends IRQ handling and
timestamp work across controller reinitialization. It also restores and
flushes RKCANFD_REG_INT_MASK right after reset deassertion.

> diff --git a/drivers/net/can/rockchip/rockchip_canfd-core.c b/drivers/net=
/can/rockchip/rockchip_canfd-core.c
> index d05264605efc2..a5c6331191d17 100644
> --- a/drivers/net/can/rockchip/rockchip_canfd-core.c
> +++ b/drivers/net/can/rockchip/rockchip_canfd-core.c

[ ... ]

> @@ -356,9 +390,17 @@ static int rkcanfd_set_mode(struct net_device *ndev,
> =20
>  	switch (mode) {
>  	case CAN_MODE_START:
> +		rkcanfd_tx_disable(priv);
> +		rkcanfd_chip_interrupts_disable(priv);
> +		/* Flush the interrupt mask write before suspending the handler. */
> +		rkcanfd_read(priv, RKCANFD_REG_INT_MASK);
> +		WRITE_ONCE(priv->irq_suspended, true);
> +		/* Wait for handlers that already passed the suspended check. */
> +		synchronize_irq(ndev->irq);
> +		rkcanfd_timestamp_stop_sync(priv);
> +
>  		rkcanfd_chip_start(priv);
> -		rkcanfd_chip_interrupts_enable(priv);
> -		netif_wake_queue(ndev);
> +		rkcanfd_chip_start_finish(priv);
>  		break;
> =20
>  	default:

[ ... ]

> @@ -592,6 +634,11 @@ static int rkcanfd_handle_state_error_int(struct rkc=
anfd_priv *priv)
>  	 * handles cf =3D=3D NULL.
>  	 */
>  	skb =3D rkcanfd_alloc_can_err_skb(priv, &cf, &timestamp);
> +	/* Drain TX before publishing BUS_OFF, which permits a manual
> +	 * restart to flush echo SKBs before calling our set_mode().
> +	 */
> +	if (new_state =3D=3D CAN_STATE_BUS_OFF)
> +		rkcanfd_tx_disable(priv);
>  	can_change_state(ndev, cf, tx_state, rx_state);
> =20
>  	if (new_state =3D=3D CAN_STATE_BUS_OFF) {

[Severity: Medium]
Can a manual restart race with rkcanfd_chip_stop() and can_bus_off() here?

can_change_state() sets priv->can.state to CAN_STATE_BUS_OFF before
rkcanfd_chip_stop() resets the controller and before can_bus_off() clears
the carrier. With restart_ms =3D=3D 0, a concurrent IFLA_CAN_RESTART request
can enter can_restart() and rkcanfd_set_mode() immediately:

CPU0 (<hardirq>)                   CPU1 (IFLA_CAN_RESTART)
rkcanfd_handle_state_error_int()
  can_change_state()
    priv->state =3D CAN_STATE_BUS_OFF
                                   can_restart_now()
                                     can_restart()
                                       netif_carrier_ok() -> true
                                       rkcanfd_set_mode(CAN_MODE_START)
  rkcanfd_chip_stop()
    rkcanfd_chip_set_reset_mode()
      reset_control_assert()
                                         rkcanfd_chip_interrupts_disable()
                                         rkcanfd_read(...INT_MASK)
                                           <-- MMIO during APB reset
      udelay(2)
      reset_control_deassert()
  can_bus_off()
                                         synchronize_irq()

On rk3568 and rk3588, priv->reset asserts both the core and APB resets
(SRST_CANx and SRST_P_CANx) for 2 microseconds. Because rkcanfd_set_mode()
accesses RKCANFD_REG_INT_MASK before synchronize_irq(), MMIO can hit the
controller in APB reset, risking bus stalls or SError/SLVERR aborts.

Because can_bus_off() has not run yet, can_restart() can also observe
netif_carrier_ok() still true, log a spurious carrier-OK error, and queue
CAN_ERR_RESTARTED ahead of CAN_ERR_BUSOFF.

Calling rkcanfd_chip_stop() and can_bus_off() before publishing
CAN_STATE_BUS_OFF via can_change_state() would avoid both the reset race
and the carrier-OK warning.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216-rockchip-c=
anfd-restart-close-v10-0-5343c16241a2@qq.com?part=3D7

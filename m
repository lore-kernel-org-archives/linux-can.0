Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797237815;
	b=QQsYPUGLIOwY5vDeJ/YD+QxW/IoCB24visaFo86d9QrXNRHnLSHKagRNlS00d2CZOxv5
	 0BeV9loWu7b9I9FM6C0stFn8F1xHsb8IvVkcGLSYXwsxH3d1z2LKU6cZ8meSqXdd3xEoo
	 Z8W6RkrrghqVhd1lSEiK+by4W3Wlgs96J3MJQ3XmO+dr2vyR3SZYAqV5NWZo+GtxbvdIn
	 tyV2gPFEn2w0//8RkiCEhxlze3sER+sMZbF9JmqZDUtwwBBNy34mrunfi64kU3YEo3nnx
	 lTfagXHCQ2j3b8AgEYdoG4G00h6cKkMXTxduvP6aM8z48odAP98ad9iZzeNDPhRseLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797237815;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=OkwzMXddxu1kyxcxg0XjWmitD2DHLdJX6dBF4Ik4mvQ=;
	b=dO8FV7VwetR9X1Rx5Bww9QeLKkFCpxt/AQ3YTpCeNLISoRtUlHd/jpMMfUARX0k1J22F
	 GBYYjK+tSocNjlfCUhVCsPjwPVjCRCspPYn/pqyjjBCEvQgKqwyHf7nk2g3MsszPgJxVl
	 RZqDKGN54afd1ddgk+4g7UgM9HUNTAcN+/OsZE9fA4MiOeuz9QmtXKxJAeBnsxHZIccYN
	 lTncK2a2yKhz/IEcA0YLEx28GGs3D71LhRB++4r5G4TGprSRwbZxCxpOcpdnGz/TKacPh
	 5zdz+z05+VzLzarxI04yooBnvivm9zCHKqs2H2q/NreRhNFCUKuDJM3EuQ2CQRLhggQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TAfXokDH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AB44606A68E
	for <linux-can@vger.kernel.org>; Mon, 14 Dec 2026 08:43:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TAfXokDH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C0FA1F01563;
	Mon, 14 Dec 2026 08:43:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797237814;
	bh=OkwzMXddxu1kyxcxg0XjWmitD2DHLdJX6dBF4Ik4mvQ=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TAfXokDHdnKyLJimWzSGWqYp2dqeATfQIHp/T7n/sSg9IRhX2BzFWUu5Ho9IPO+Lo
	 WiHv1bTMwVrlRs2TI7hBaKv63F23Of+1QVF6cndQkkU4FEqc0/HBM3sGkbWxxItpxq
	 lIbsuivFEMPehQWTalbG6xBEiAwJhVRE6NHT54qlbphe3T8Od7xlA7OpHXQETrGEO0
	 j7PEMVQrd6w0bOJVlxyZOy6xNV0uHIrbzG+e1wQ3s2ZtpahEnmYxmsI1FJeYpGa4tu
	 ozfI555qhqqnMGL0QbYvo3ymZ5+Bb8WjavW86SYSBEoV5k8ddRSf4BPbgt4rYbXcGO
	 HR35uwuCuLQng==
Message-ID: <sashiko-outbox-268143@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] can: kvaser_usb: reject TX acknowledges for idle
 contexts
Reply-To: sashiko-reviews@lists.linux.dev
To: "Guanglei Zhu" <zhugl3@xiaopeng.com>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261214082231.52693-1-zhugl3@xiaopeng.com>
References: <20261211090612.1807248-1-zhugl3@xiaopeng.com>
 <20261214082231.52693-1-zhugl3@xiaopeng.com>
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
Date: Mon, 14 Dec 2026 08:43:34 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] can: kvaser_usb: inverted bus-off recovery order in leaf TX
  acknowledge
- [Low] can: kvaser_usb: inverted one-shot order in
  kvaser_usb_hydra_tx_acknowledge()
--

commit 2bcca6889b68e9ffe8ba194f8a6602ef0551e2ab
Author: Guanglei Zhu <zhugl3@xiaopeng.com>

can: kvaser_usb: reject TX acknowledges for idle contexts

This commit drops TX acknowledges for idle contexts in the hydra and leaf
kvaser_usb handlers before indexing priv->can.echo_skb[], and moves
one-shot failure handling and bus-off restart handling after the lock.

> diff --git a/drivers/net/can/usb/kvaser_usb/kvaser_usb_hydra.c b/drivers/=
net/can/usb/kvaser_usb/kvaser_usb_hydra.c
> index 687911d764ded..a62a9aae5c801 100644
> --- a/drivers/net/can/usb/kvaser_usb/kvaser_usb_hydra.c
> +++ b/drivers/net/can/usb/kvaser_usb/kvaser_usb_hydra.c
> @@ -1195,24 +1195,20 @@ static void kvaser_usb_hydra_tx_acknowledge(const=
 struct kvaser_usb *dev,
>  	if (!netif_device_present(priv->netdev))
>  		return;
> =20
> -	if (cmd->header.cmd_no =3D=3D CMD_EXTENDED) {
> -		struct kvaser_cmd_ext *cmd_ext =3D (struct kvaser_cmd_ext *)cmd;
> -		u32 flags =3D le32_to_cpu(cmd_ext->tx_ack.flags);
> -
> -		if (flags & (KVASER_USB_HYDRA_CF_FLAG_OSM_NACK |
> -			     KVASER_USB_HYDRA_CF_FLAG_ABL)) {
> -			kvaser_usb_hydra_one_shot_fail(priv, cmd_ext);
> -			one_shot_fail =3D true;
> -		}
> -
> -		is_err_frame =3D flags & KVASER_USB_HYDRA_CF_FLAG_TX_ACK &&
> -			       flags & KVASER_USB_HYDRA_CF_FLAG_ERROR_FRAME;
> -	}
> =20
>  	context =3D &priv->tx_contexts[transid % dev->max_tx_urbs];
> =20
>  	spin_lock_irqsave(&priv->tx_contexts_lock, irq_flags);
> =20
> +	/* An idle context acknowledges nothing that was sent */
> +	if (context->echo_index =3D=3D dev->max_tx_urbs) {
> +		spin_unlock_irqrestore(&priv->tx_contexts_lock, irq_flags);
> +		dev_err_ratelimited(&dev->intf->dev,
> +				    "Spurious TX acknowledge (transid %u)\n",
> +				    transid);
> +		return;
> +	}
> +
>  	skb =3D priv->can.echo_skb[context->echo_index];
>  	if (skb)
>  		skb_hwtstamps(skb)->hwtstamp =3D kvaser_usb_hydra_ktime_from_cmd(dev->=
cfg, cmd);
> @@ -1223,6 +1219,20 @@ static void kvaser_usb_hydra_tx_acknowledge(const =
struct kvaser_usb *dev,
> =20
>  	spin_unlock_irqrestore(&priv->tx_contexts_lock, irq_flags);
> =20
> +	if (cmd->header.cmd_no =3D=3D CMD_EXTENDED) {
> +		struct kvaser_cmd_ext *cmd_ext =3D (struct kvaser_cmd_ext *)cmd;
> +		u32 flags =3D le32_to_cpu(cmd_ext->tx_ack.flags);
> +
> +		if (flags & (KVASER_USB_HYDRA_CF_FLAG_OSM_NACK |
> +			     KVASER_USB_HYDRA_CF_FLAG_ABL)) {
> +			kvaser_usb_hydra_one_shot_fail(priv, cmd_ext);
> +			one_shot_fail =3D true;
> +		}
> +
> +		is_err_frame =3D flags & KVASER_USB_HYDRA_CF_FLAG_TX_ACK &&
> +			       flags & KVASER_USB_HYDRA_CF_FLAG_ERROR_FRAME;
> +	}

[Severity: Low]
Does moving kvaser_usb_hydra_one_shot_fail() after spin_unlock_irqrestore()
invert the event order on failed one-shot transmissions?

Previously, kvaser_usb_hydra_one_shot_fail() delivered the CAN_ERR_BUSERROR
frame and updated stats->tx_errors and arbitration_lost before
can_get_echo_skb() echoed the transmitted frame via netif_rx() and
netif_wake_queue() woke the TX queue.  With this change, SocketCAN
listeners receive the echoed frame before the error frame, and the TX queue
wakes before the error counters are updated.

Popping the echoed skb with __can_get_echo_skb() under tx_contexts_lock and
delivering it after one-shot failure handling would preserve the original
order while still rejecting idle contexts first.

> diff --git a/drivers/net/can/usb/kvaser_usb/kvaser_usb_leaf.c b/drivers/n=
et/can/usb/kvaser_usb/kvaser_usb_leaf.c
> index 909d0e919653f..4b96e3601a8f9 100644
> --- a/drivers/net/can/usb/kvaser_usb/kvaser_usb_leaf.c
> +++ b/drivers/net/can/usb/kvaser_usb/kvaser_usb_leaf.c
> @@ -1038,26 +1038,6 @@ static void kvaser_usb_leaf_tx_acknowledge(const s=
truct kvaser_usb *dev,
> =20
>  	context =3D &priv->tx_contexts[tid % dev->max_tx_urbs];
> =20
> -	/* Sometimes the state change doesn't come after a bus-off event */
> -	if (priv->can.restart_ms && priv->can.state =3D=3D CAN_STATE_BUS_OFF) {
> -		struct sk_buff *err_skb;
> -		struct can_frame *cf;
> -
> -		err_skb =3D alloc_can_err_skb(priv->netdev, &cf);
> -		if (err_skb) {
> -			cf->can_id |=3D CAN_ERR_RESTARTED;
> -
> -			netif_rx(err_skb);
> -		} else {
> -			netdev_err(priv->netdev,
> -				   "No memory left for err_skb\n");
> -		}
> -
> -		priv->can.can_stats.restarts++;
> -		netif_carrier_on(priv->netdev);
> -
> -		priv->can.state =3D CAN_STATE_ERROR_ACTIVE;
> -	}

[ ... ]

> @@ -1080,6 +1068,27 @@ static void kvaser_usb_leaf_tx_acknowledge(const s=
truct kvaser_usb *dev,
>  	netif_wake_queue(priv->netdev);
> =20
>  	spin_unlock_irqrestore(&priv->tx_contexts_lock, flags);
> +
> +	/* Sometimes the state change doesn't come after a bus-off event */
> +	if (priv->can.restart_ms && priv->can.state =3D=3D CAN_STATE_BUS_OFF) {
> +		struct sk_buff *err_skb;
> +		struct can_frame *cf;
> +
> +		err_skb =3D alloc_can_err_skb(priv->netdev, &cf);
> +		if (err_skb) {
> +			cf->can_id |=3D CAN_ERR_RESTARTED;
> +
> +			netif_rx(err_skb);
> +		} else {
> +			netdev_err(priv->netdev,
> +				   "No memory left for err_skb\n");
> +		}
> +
> +		priv->can.can_stats.restarts++;
> +		netif_carrier_on(priv->netdev);
> +
> +		priv->can.state =3D CAN_STATE_ERROR_ACTIVE;
> +	}
>  }

[Severity: Medium]
Can relocating the bus-off recovery block after spin_unlock_irqrestore()
deliver an echoed TX frame and wake the TX queue while the interface is
still in CAN_STATE_BUS_OFF with carrier off?

When restart_ms is enabled and the firmware auto-restarts without sending a
prior state change event, a valid TX acknowledge now runs
can_get_echo_skb() and netif_wake_queue() before CAN_ERR_RESTARTED is
queued via netif_rx(), before netif_carrier_on(), and before
priv->can.state transitions to CAN_STATE_ERROR_ACTIVE.

Detaching the echoed skb with __can_get_echo_skb() under tx_contexts_lock
and delivering it after the bus-off recovery block would keep the original
delivery and state transition order while still dropping idle contexts
first.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214082231.5269=
3-1-zhugl3@xiaopeng.com?part=3D1

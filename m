Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517617;
	b=Paj7pHnpYWDDDUH56E7L/ZuWXun4AAHPEKL12fm/aPRAomuZXHdxIDCBIAppHWaxiQ0K
	 mfaz2LTA5qohf0bkRKBRXjAKngAD+s4f4ALpaCdAEI4kVwIRE2kbEXhVPy3AS0LEzqlGF
	 6SQqdobiVDPgv5mGO6tKVjdatKoxZfSvW5uXAXSUitlzIM5CHxpmUsy4gykTJCZsmLHSE
	 hUpCS+571Mx2kxJWJzbSEU5LdD/jbhCJsTI1SUeoG+1dxnEKEUGo+x85+ho5JBJKEVbNx
	 +naASjuM/31UYHZRwsP6tOYNTTe/5h7Y+r31hdXEqnqDAi2eKflcOcLqM0deV2x3fug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517617;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qhNt58Xz4/ZVbEUHQ58Zp720b3QpMk4nNo+sV6vZ1P8=;
	b=drSPQSW5r3upKZpLKE3vZotKUIfbKFM68spnfH7SDjcolsjl03RsC1PrODWUcokt2/E+
	 +EYYj1ch7L31fqMLc2SqPWVgbw+CYjKbsrJxGIwLwbu5LRe3dXpqDomc63wJyjFl174Rr
	 wKnp5fzHA6inbutq9rSBMtcu6/wBNuX5s/SeoiK/YlRkfikCuef0sqB+qEKXomaX+W+LN
	 Dylvb7S8UchV6NYfGm9R+oGKIa+TSmlG8HDu0/TJqiqsH7cSApXVWPxrDcgEtE1YNU7H7
	 o6uMrcG/SMVU4nHbrTebmTiyo8hcXRi5C6oOQyA1Q4+tLbnJMFXOBFWoKg2QJEB7t0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O0y6Mh+0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A32E1606A329
	for <linux-can@vger.kernel.org>; Thu, 17 Dec 2026 14:26:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=O0y6Mh+0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 452DD1F00936;
	Thu, 17 Dec 2026 14:26:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517617;
	bh=qhNt58Xz4/ZVbEUHQ58Zp720b3QpMk4nNo+sV6vZ1P8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=O0y6Mh+01aX8nKGMbQC/rj7tdaaiUVSeQsk84Y70lvor+9ymLk/3Ue4jd7MqrvfmA
	 VMy+DHPATpspM4Gf0ogkg+6ZLpgrEYsj5WtP9jAs8kiJJ4U/aby5HXRyX0z0YRXrv8
	 1F+kG7Gu1qYaOWkpi7alX7ytQGwqQ4sxL+lM3qoudTMMs22Ba6XQDYubWLwkQUd4Hm
	 IZOxjpumL04981fd5396LmjiM3wuRVy1JAuKa1cqBjKfexYTqPeZc6WGttr7ciOIgn
	 zsqWL4TSH7m4UnUBKffTWqbNFyV+zaR66a04hfvGL7w3ZRswRYaiuRru17z2psHoQp
	 0xsOwc9hiulGA==
Message-ID: <sashiko-outbox-275484@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 06/10] can: f81604: Unregister URBs before
 close_candev() and cancelling work
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-can@vger.kernel.org
Cc: "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261217140440.2825660-7-lee@kernel.org>
References: <20261217140440.2825660-1-lee@kernel.org>
 <20261217140440.2825660-7-lee@kernel.org>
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
Date: Thu, 17 Dec 2026 14:26:56 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] can: f81604: second reset on non-ENODEV errors doubles RTNL
  stalls
- [Medium] can: f81604_close() resets chip before killing URBs and
  cancelling work
--

commit dbd5818875835ead84f3c5b46c6facc66ed9108a
Author: Lee Jones <lee@kernel.org>

can: f81604: Unregister URBs before close_candev() and cancelling work

This commit reorders f81604_close() to unregister URBs before calling
close_candev() and cancel_work_sync(), adds netif_running() checks in
f81604_set_mode() and f81604_start_xmit(), and repeats
f81604_set_reset_mode() at the end of close unless the first reset
returned -ENODEV.

> diff --git a/drivers/net/can/usb/f81604.c b/drivers/net/can/usb/f81604.c
> index 14f39c582ca87..6fc79517d4360 100644
> --- a/drivers/net/can/usb/f81604.c
> +++ b/drivers/net/can/usb/f81604.c

[ ... ]

> @@ -1078,14 +1086,16 @@ static int f81604_open(struct net_device *netdev)
>  static int f81604_close(struct net_device *netdev)
>  {
>  	struct f81604_port_priv *priv =3D netdev_priv(netdev);
> +	int ret;
> =20
> -	f81604_set_reset_mode(priv);
> -
> -	netif_stop_queue(netdev);
> -	cancel_work_sync(&priv->clear_reg_work);
> -	close_candev(netdev);
> -
> +	netif_tx_disable(netdev);
> +	ret =3D f81604_set_reset_mode(priv);
>  	f81604_unregister_urbs(priv);
> +	close_candev(netdev);
> +	cancel_work_sync(&priv->clear_reg_work);

[Severity: Medium]
Can calling f81604_set_reset_mode() before killing URBs and cancelling
work race on priv->can.echo_skb[0] during bus-off recovery?

In CAN_STATE_BUS_OFF, f81604_set_reset_mode() sets priv->can.state to
CAN_STATE_STOPPED before URBs are unlinked and restart_work is cancelled.
Because f81604_read_int_callback() only skips f81604_handle_tx() in
CAN_STATE_BUS_OFF, an in-flight URB can race with can_restart():

CPU0                   CPU1                   <softirq>
f81604_close()
  f81604_set_reset_mode()
    priv->can.state =3D
      CAN_STATE_STOPPED
                       can_restart_work()
                         can_restart()
                           can_flush_echo_skb()
                                              f81604_read_int_callback()
                                                priv->can.state !=3D
                                                  CAN_STATE_BUS_OFF
                                                f81604_handle_tx()
                                                  can_get_echo_skb()
                                                  <-- double free

Because echo_skb access has no locking, this can cause a sk_buff
use-after-free or double free, and an in-flight can_restart_work() ->
f81604_start() can also race with this reset on the SJA1000 MOD and IER
registers.

Since usb_kill_anchored_urbs() unlinks URBs at the host controller
without needing a prior SJA1000 reset, moving the single
f81604_set_reset_mode() call after f81604_unregister_urbs(),
close_candev(), cancel_work_sync(), and netif_tx_disable() would avoid
both this race and the need for a second reset.

> +	netif_tx_disable(netdev);
> +	if (ret !=3D -ENODEV)
> +		f81604_set_reset_mode(priv);

[Severity: Medium]
Can this second f81604_set_reset_mode() call double multi-second stalls
under rtnl_lock() when the device stops responding?

f81604_close() runs under global rtnl_lock(), including for both ports in
f81604_disconnect() -> unregister_netdev().  An unresponsive device times
out after F81604_USB_TIMEOUT (2000 ms) with -ETIMEDOUT rather than
-ENODEV, so ret !=3D -ENODEV runs the reset sequence a second time.

That doubles the stall under rtnl_lock() from 2s to 4s per port (up to 8s
on a two-port disconnect), blocking system-wide networking control-plane
operations, and adds redundant synchronous EP0 control transfers on every
normal close.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217140440.2825=
660-1-lee@kernel.org?part=3D6

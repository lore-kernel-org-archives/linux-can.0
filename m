Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602516;
	b=4n2qSwKwkrjDiJXu773k5QFuyZxug4WdYX8anEZJOzgRdsUANBAMHXbLz5ZQgsCIUifw
	 5PuQ7OEpVEBKfHp70GGM+0hMXkGT6G7q51va547hB0VZYg8SAXIMx5bDJ7XafHX3sKzDJ
	 /fwTRw54Cr77wQcLlRcpqvBTNbqkrKu6Vs57SoIOW+rgDSCWc6y/RsY5JkE8pQqI4anxe
	 md3rirO625GL88TUicmJzuUN7Qi/7xaJReMu2XCgpLZJRjwHifGLHDWBOe9wG5a8Ltuss
	 r8bgBJ47UPqr2ZSse9lufhh4ctjZ4xtLk3djxrkOutcokon/mheKyIYfJmqPKIzgNHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602516;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=3+lKmzdV4TvhjnJcqh73esXGQApmnG0eaRkocHdzzlg=;
	b=tiiqrqDQieZ/S2rYu6pKEFUxZz0oG6mFontfiLMMbrpGcuO0XmE4MhiZ0cBt9UzMTLu9
	 hGtfKuAlRAgEg+Kac6UD3TN5usBDmnjWlG/qykV5ujY3tjqc61cTzPNWnmaAcyHjfTjM9
	 HA+0u8NfjMsUPaLjX4CNR4ExAQkP78GzGo65PPWp2TTWfYa+A7UvkdG+xSp4vg17Gv1mQ
	 /24Yjm4ZhL2fH3dkESE4cogsgGVxHbZEj2zQXyuoRSx7Dgbj/kgRvasBtn3kFa+rxfTlG
	 ZgT+ihTwu/3CZbjOnGj3Qs81Vk/xZqdhm4tFJIxhsaR1rh/9O4GGjrYHt0zffxITD5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oixsXzdq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5573606A32D
	for <linux-can@vger.kernel.org>; Fri, 18 Dec 2026 14:01:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oixsXzdq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 61B271F000DB;
	Fri, 18 Dec 2026 14:01:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797602516;
	bh=3+lKmzdV4TvhjnJcqh73esXGQApmnG0eaRkocHdzzlg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=oixsXzdqSeKUr8LdbCaal+GLJFdCfATsFs3CH33p9QunqUhWwZiv7KCeL6MlwzAtk
	 hi8LUCpVqrr6hPKIzwFbUrlarPDAfnMvJcA70Z1XrTdBmVz8P2UEdWGZX4JqZYqljA
	 9mqP/fNyIatyGYzFH5tgpP3TiDhRklFF3+veL8kx2lD1LK7LrIuQQYwQAmqBbMfN3G
	 yzsLSPgb1cMqgtQUZDz8OpSpLcxgK51C0jrSsDzHvx55nHi/MjsfSFJxhzh6AmeCXs
	 bmQ+eEY69y968WuVOCqUgD+kCBvCxH5FNSMoyb6ccz1aXVPA4Ga3JWaaNOlYLCf++Y
	 tMm8s7saJtozw==
Message-ID: <sashiko-outbox-277847@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 15/16] can: kvaser_usb: validate command format
 before parsing in hydra receive path
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261218102036.781628-16-mkl@pengutronix.de>
References: <20261218102036.781628-1-mkl@pengutronix.de>
 <20261218102036.781628-16-mkl@pengutronix.de>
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
Date: Fri, 18 Dec 2026 14:01:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] can: kvaser_usb: unratelimited dev_err() in hydra
  read_bulk_callback()
--

commit 94e548de982c69746aaa1453884707c706920677
Author: Cen Zhang (Microsoft Security FORGE Labs) <cenzhang@linux.microsoft=
.com>

can: kvaser_usb: validate command format before parsing in hydra receive pa=
th

This commit adds receive-path command length and format validation for
Kvaser USB hydra devices in kvaser_usb_hydra_wait_cmd() and
kvaser_usb_hydra_read_bulk_callback() to reject malformed or undersized
extended commands.

Link: https://patch.msgid.link/20260910135000.34796-1-cenzhang@linux.micros=
oft.com

> diff --git a/drivers/net/can/usb/kvaser_usb/kvaser_usb_hydra.c b/drivers/=
net/can/usb/kvaser_usb/kvaser_usb_hydra.c
> index 5b4c82bee084b..7274c10b978c1 100644
> --- a/drivers/net/can/usb/kvaser_usb/kvaser_usb_hydra.c
> +++ b/drivers/net/can/usb/kvaser_usb/kvaser_usb_hydra.c

[ ... ]

> @@ -2091,27 +2168,61 @@ static void kvaser_usb_hydra_read_bulk_callback(s=
truct kvaser_usb *dev,
>  	spin_lock_irqsave(usb_rx_leftover_lock, irq_flags);
>  	usb_rx_leftover_len =3D card_data->usb_rx_leftover_len;
>  	if (usb_rx_leftover_len) {

[ ... ]

> +		err =3D kvaser_usb_hydra_cmd_size_rx(cmd, usb_rx_leftover_len,
> +						   &cmd_len);
> +		if (err || cmd_len < usb_rx_leftover_len) {
> +			dev_err(&dev->intf->dev, "Format error\n");
> +			card_data->usb_rx_leftover_len =3D 0;
> +			spin_unlock_irqrestore(usb_rx_leftover_lock, irq_flags);
> +			return;
> +		}

[ ... ]

>  		if (remaining_bytes + usb_rx_leftover_len =3D=3D cmd_len) {
> +			if (kvaser_usb_hydra_verify_cmd_size(cmd, cmd_len)) {
> +				dev_err(&dev->intf->dev, "Format error\n");
> +				card_data->usb_rx_leftover_len =3D 0;
> +				spin_unlock_irqrestore(usb_rx_leftover_lock, irq_flags);
> +				return;
> +			}
> +
>  			kvaser_usb_hydra_handle_cmd(dev, cmd);
>  			usb_rx_leftover_len =3D 0;
>  		} else {
> @@ -2123,11 +2234,17 @@ static void kvaser_usb_hydra_read_bulk_callback(s=
truct kvaser_usb *dev,
>  	spin_unlock_irqrestore(usb_rx_leftover_lock, irq_flags);
> =20
>  	while (pos < len) {
> +		int err;
> +
>  		cmd =3D buf + pos;
> =20
> -		cmd_len =3D kvaser_usb_hydra_cmd_size(cmd);
> +		err =3D kvaser_usb_hydra_cmd_size_rx(cmd, len - pos, &cmd_len);
> +		if (err && err !=3D -EAGAIN) {
> +			dev_err(&dev->intf->dev, "Format error\n");
> +			return;
> +		}
> =20
> -		if (pos + cmd_len > len) {
> +		if (err =3D=3D -EAGAIN || pos + cmd_len > len) {

[ ... ]

> @@ -2145,6 +2262,11 @@ static void kvaser_usb_hydra_read_bulk_callback(st=
ruct kvaser_usb *dev,
>  			break;
>  		}
> =20
> +		if (kvaser_usb_hydra_verify_cmd_size(cmd, cmd_len)) {
> +			dev_err(&dev->intf->dev, "Format error\n");
> +			return;
> +		}
> +
>  		kvaser_usb_hydra_handle_cmd(dev, cmd);
>  		pos +=3D cmd_len;
>  	}

[Severity: Medium]
Should these four new dev_err() calls use dev_err_ratelimited() instead?

kvaser_usb_read_bulk_callback() invokes dev_read_bulk_callback() in atomic
URB completion context and unconditionally resubmits each RX URB via
usb_submit_urb().  A faulty or malicious USB device sending a stream of
malformed extended commands can flood the kernel log and console.

The first two calls also log while holding usb_rx_leftover_lock with IRQs
disabled, risking IRQ-off stalls and softlockups on slow consoles.

Both kvaser_usb_hydra_wait_cmd() and kvaser_usb_leaf_read_bulk_callback()
already use dev_err_ratelimited() for this message.  Unlocking
usb_rx_leftover_lock before logging would also avoid printing with IRQs
disabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218102036.7816=
28-1-mkl@pengutronix.de?part=3D15

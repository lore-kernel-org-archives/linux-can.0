Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517149;
	b=2HW1hQ6LvCq80mn2SGn01ZyfUdyyGd2KQNgjmoFWX6IVvVSRetVRzrzYxV1kMy22ehv1
	 Cr5nPQJG3OKXxriOc78ivrxVeaTAhY3haNbbWB33D6nnFxRLNXGA0NHUhEWF7DAPPqaX2
	 hk4UHzcYyhy8/RY+V+hADiYO9RiFjqLcoveZWwPy7uKfoD4PW2LCnYkM/i4h+QayZacdM
	 TG07PcYBwB0/5uYG28awxrPKZLTDIO7+bcUS7/4dCoSnP+xiXLyST/wzjqgQukZkxgQ7d
	 7WbjnAE6m/qFiK+kL9M+g2Q334EN9bakt0yY9q2XdsSO3a9lSL0V8SOLVr9O6NzV34A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517149;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tJ/fWnpvl3ot8b7wq8znhuinsOTXMuzis/qFC50wJSI=;
	b=LlWr4NMve6l/jKMN4N6fJP0FAf2rSRWakWgWxwotRKZ0hFR3NAOZB9mbrw2u+1dRqrl/
	 TgMKCiCAruaCyOTY0Aup22do+6bjNOtHFUVuzdXw5C7Z0sAMm0AhDPjvLfzU0N7XD/NIW
	 p9J50T0A6+JR3uHHGPfXB+oHrQKaxW1GR5L7f4igvWyYHyAJYaBPFEax2sPETvNTf/Bi0
	 5Gw99Ns4giOp44FHL0wSR7v8ATx5pMT2J7eQlEOX7vyot1QCEu7mvVesRFXwO6T9Q+cwK
	 hvxvRIhGv8lC/gY205UrJj7+ct2f6OZeLGk2s0PY8aSt3bhQKCsJzyZS8m+CLhuaijg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nD843rbF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3631B606A32D
	for <linux-can@vger.kernel.org>; Thu, 17 Dec 2026 14:19:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nD843rbF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FDC21F00936;
	Thu, 17 Dec 2026 14:19:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797517148;
	bh=tJ/fWnpvl3ot8b7wq8znhuinsOTXMuzis/qFC50wJSI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nD843rbF3Il6KHSSZz15ByKaILGpIxNNwGAV31vJgyBHCAC2MDoJJWATELZ1Tws5O
	 zE2Yz8NMUW+Z9rV0jxOE38OfNIm1vD72UV9o1RFfzaA2NN1ny/UDwBEbs2zYH5vvVQ
	 l4Mzlpi0u+mt89xbbXIjrtf6JNjW00XBocNLxTsV4f+4Rp8Yww+25dhH3f93Nk2jDq
	 LaFk+OHaFNoUB4BWlTWINnT8t20HCk4bXIvlm2FtGYqh9Oh8q4HbuKCfpF/UnDRqTM
	 bDMITJrdVM5VDGO37J58V23JSGGQhmupZ6A0Ext/5vhmeUmWrkDnhrhqS+tk+y7RqA
	 enkl+RKGo6EWQ==
Message-ID: <sashiko-outbox-275470@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 05/10] can: f81604: Register URBs only on open and
 cancel work on start error
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-can@vger.kernel.org
Cc: "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261217140440.2825660-6-lee@kernel.org>
References: <20261217140440.2825660-1-lee@kernel.org>
 <20261217140440.2825660-6-lee@kernel.org>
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
Date: Thu, 17 Dec 2026 14:19:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] can: f81604: f81604_start() error cancels clear_reg_work leaving
  clear_flags
--

commit 15ccd480f9024b73778894aa968fc02e0643bb87
Author: Lee Jones <lee@kernel.org>

can: f81604: Register URBs only on open and cancel work on start error

This commit adds a register_urbs parameter to f81604_start() so URBs
are only registered when called from f81604_open(), and cancels
priv->clear_reg_work if f81604_set_normal_mode() fails.

> diff --git a/drivers/net/can/usb/f81604.c b/drivers/net/can/usb/f81604.c
> index fa14b6839e053..14f39c582ca87 100644
> --- a/drivers/net/can/usb/f81604.c
> +++ b/drivers/net/can/usb/f81604.c

[ ... ]

> @@ -819,13 +819,18 @@ static int f81604_start(struct net_device *netdev)
>  	if (ret)
>  		return ret;
> =20
> -	ret =3D f81604_register_urbs(priv);
> -	if (ret)
> -		return ret;
> +	if (register_urbs) {
> +		ret =3D f81604_register_urbs(priv);
> +		if (ret)
> +			return ret;
> +	}
> =20
>  	ret =3D f81604_set_normal_mode(priv);
>  	if (ret) {
> -		f81604_unregister_urbs(priv);
> +		if (register_urbs) {
> +			f81604_unregister_urbs(priv);
> +			cancel_work_sync(&priv->clear_reg_work);
> +		}
>  		return ret;
>  	}

[Severity: Low]
Should priv->clear_flags also be cleared after cancel_work_sync()?

If f81604_handle_can_bus_errors() sets bits in priv->clear_flags before
f81604_set_normal_mode() fails, cancelling the work leaves them set.
On a later open, an unrelated error interrupt will then schedule
priv->clear_reg_work and issue stale register-clear transfers.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217140440.2825=
660-1-lee@kernel.org?part=3D5

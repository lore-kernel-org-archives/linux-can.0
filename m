Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797690765;
	b=SOgh0S43kFCTxNETa0a6dH8NGDfrt1BU4t8+vwvZGpFtAWvBMOX2wGp6F0G/TPPze5jS
	 yX7NZHlbRUdFaPpH+sWUnNoM+jcEnHAE9kTRfbyckhntY/wRvEEkubSbCU3r/nOsVN3zS
	 AO28lWJQpgk9MMavfxDX0sitIH9Zh75FykI3Qd2Rxr3HDtBud2d19vvPSTqhIRNipJ0pH
	 e04uTu6ndDU8Wg1nI4tfibC5ahH0UBnL0SuTiScr+4hwIaBWxTJiYh3G/eTblUgTt/Haj
	 +j9oAq75d4Wwz1CFPwHIIz3uVi+P4m7M/DogzzTbbZdJcFfuHEi6FjFUFUrYSgBgR0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797690765;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=SESze4gLuZxt/nGXmF77heaFfvT4ohl2PSQagwqbAJE=;
	b=xnvHkraeWp1jW78T2c5FSgyS2zF5sJvn/PODrlJByuOj99woCzfo4flF8osSroljrnxO
	 2EFqhUS0OiAtQwgSCZ2dFB8zPX0EFgTiTMIf+P2xb5UwzVWoMHuYYuEJVd/vXi4WUdzaP
	 BCWPlJXemXRe/a2s0Py5t+jhImnjpnOZp9yuXhD9fLd3nktlQ7aWlgPH4mKWya6cHE8ae
	 mHvhUWEqYkoQEBHbzlbvBVpLNggP3cNFS/w1av/NvHCrAsbt293y/y9j6mxXIV21/mZiD
	 eSaKLfR4nSqdNzlVEJbKa/4le+hpt8iYcaBpreFcGhIFXGS2rYsmE2e1QGBmD+4kflw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E1N8l5l2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB64A606A334
	for <linux-can@vger.kernel.org>; Sat, 19 Dec 2026 14:32:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E1N8l5l2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7456E1F000DA;
	Sat, 19 Dec 2026 14:32:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797690765;
	bh=SESze4gLuZxt/nGXmF77heaFfvT4ohl2PSQagwqbAJE=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=E1N8l5l2eKmxvKNkY4V0GXT8k4qdvWTI040CBBTHlSmBnpBNY53XOQEAYilHJyYCd
	 KAi/AsUiTpsPMryqH3diIk2sSWkWSKmK9mvm9S0kBXZJfOjdyA4zGpFgjwgO/LBKae
	 o4fwdUS/HaiVr9MRSK3WEA/gBWyRz/K3ItZKGL/Ijuehmjz9z0leKuSFzhmsCbm7cP
	 +eNIVsclBf+ur38JmnDYHG4fNn/J/bI8XaIFHKRY/0TBIZRKcapl43rcC7YgOpesiu
	 WHTAf8FAw/je+wuF+WTJx6gUT/PUjvyda5/rj53eCDQ5BfjH+uR/kGreRiEtPR8CAp
	 RXpe3A269sWmA==
Message-ID: <sashiko-outbox-279526@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 3/8] can: bittiming: can_fixup_bittiming():
 reject too high values for prop-seg/phase-seg1
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261218143146.824403-4-mkl@pengutronix.de>
References: <20261218143146.824403-1-mkl@pengutronix.de>
 <20261218143146.824403-4-mkl@pengutronix.de>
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
Date: Sat, 19 Dec 2026 14:32:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] can: bittiming: missing direct linux/overflow.h include
--

commit 257aa60a9f48413cabec15962821761b206fbbd9
Author: Marc Kleine-Budde <mkl@pengutronix.de>

can: bittiming: can_fixup_bittiming(): reject too high values for prop-seg/=
phase-seg1

This commit replaces the direct addition of bt->prop_seg and bt->phase_seg1
in can_fixup_bittiming() with check_add_overflow() to reject overflowing
user-supplied values.

Link: https://patch.msgid.link/20261206-bittiming-fix-conversion-v5-4-ad91d=
197836f@pengutronix.de

> diff --git a/drivers/net/can/dev/bittiming.c b/drivers/net/can/dev/bittim=
ing.c
> index 8f82418230cea..40a571f6f9396 100644
> --- a/drivers/net/can/dev/bittiming.c
> +++ b/drivers/net/can/dev/bittiming.c
> @@ -51,11 +51,17 @@ static int can_fixup_bittiming(const struct net_devic=
e *dev, struct can_bittimin
>  			       const struct can_bittiming_const *btc,
>  			       struct netlink_ext_ack *extack)
>  {
> -	const unsigned int tseg1 =3D bt->prop_seg + bt->phase_seg1;
>  	const struct can_priv *priv =3D netdev_priv(dev);
> +	unsigned int tseg1;
>  	u64 brp64;
>  	int err;
> =20
> +	if (check_add_overflow(bt->prop_seg, bt->phase_seg1, &tseg1)) {

[Severity: Low]
Should drivers/net/can/dev/bittiming.c include linux/overflow.h directly
for check_add_overflow()?  Right now it only pulls in linux/overflow.h
transitively through linux/netdevice.h, which can break compilation if
header inclusions change or when backported to older stable trees.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218143146.8244=
03-1-mkl@pengutronix.de?part=3D3

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654725;
	b=D91O6geIoVknO0udwYNY9mhKePJ1MMMmXnYs4nM1O7tx4wG046JiW9+ERm6qmO+pvMfe
	 KMNkrwL8fHvk5xpwRT+56K9ciowAsxrXi087bR8nVhZbvrRyTiXFDSm//cf1ZU75MUNI3
	 QjzeC7Hr8Lau14cHH1JqUkJAUEobwbLjtAvkyFDtMXrWY41LSMmGI3PsxoVOrFP26kIzF
	 fThMQoyjQ5+ImmlVzpJnI2DvJVbdnN/Y6N1ST2CTST/uERDotSamGg0gGRQcd9+5O4Peh
	 agtVBeulCNG6Dok9fdAb3otaKf8tA12BQmorKt1uCyOkKYywzMP0p742X55MWaYb0aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654725;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=xxMPG20dfgI+fH5g/5u05vUk1MoO3qMIYSDl/ufsc8w=;
	b=m3JcLLHwkSsQCTeoY+PIS24K8VlblIZWFGixCe5LlSVgeRInL9i1rTFnfBjT0aglpKD1
	 X5E/Yvz9CzTNl8u5DZxBe87grPk8D03TITGjj5kSQ3szrzSpiKOu9BPPxh9hQqgkUE5n5
	 NJpZ0MBw2SPr3dPoACkIvK2DPddcyYS0T3FaxVZ7rhwmYsYr2PXQnWYvY+WLuZebaio/v
	 Wpcwzwufs+jQbKt0QCZo0s3c8cuJ3fm41hbXGNzymoCfwHY36Pr34IKxUzlHHgHyw/8RB
	 dLJWvvWyqNgvpPgomwwq/8dTacZAVMJnfR6qpaMdu5vxpR5Bj+pDIyRG9vfntF52YjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zy6mtVT8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8833D606A321
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 14:45:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Zy6mtVT8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B6401F00A13;
	Mon,  7 Dec 2026 14:45:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654725;
	bh=xxMPG20dfgI+fH5g/5u05vUk1MoO3qMIYSDl/ufsc8w=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Zy6mtVT8ZeIaV5zSNHqMf4CrET2/mVvh2PNPAs/rgbwOqhzwmUhM4XurW1hH+n/9U
	 VCNMCTOj53TYVJH7rmmDtuIy41n4OinnWfk3mR524adOEhg38vGMvfKjIgc17nwMo+
	 wFU3urBVrds9qTj5lYB2spxBRrcU9W4IP5gobTCJO+ll7Faof24YIRH1N8+wUeZVsA
	 h97yjnUDIE8WNrazEh891GKv4OGPGmLvpQHlumQCDEMc3NZizbHadMebJMBBzm/BG5
	 3169g1E2IGNRgwjDYUhElbUB2XyMXj3SEW+iRxlzqQf5XtJzqm5r3xkwGl0ad4YDy3
	 piFoPuJWHDfUA==
Message-ID: <sashiko-outbox-254276@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can-next v7 10/24] can: isotp: check the CAN FD tx_flags
 in CAN_ISOTP_LL_OPTS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oliver Hartkopp" <socketcan@hartkopp.net>, linux-can@vger.kernel.org
Cc: "Marc Kleine-Budde" <mkl@pengutronix.de>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261207-getsockopt-memcg-isotp-v7-10-7f0eff3b5354@hartkopp.net>
References: <20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net>
 <20261207-getsockopt-memcg-isotp-v7-10-7f0eff3b5354@hartkopp.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 14:45:24 +0000
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] can: isotp: isotp_setsockopt_locked() mutates tx_flags
  breaking getsockopt()
--

commit c11d4e323a421b3020283bb484d10051d18fbb62
Author: Oliver Hartkopp <socketcan@hartkopp.net>

can: isotp: check the CAN FD tx_flags in CAN_ISOTP_LL_OPTS

This commit rejects CAN FD tx_flags other than CANFD_BRS and CANFD_FDF
with -EINVAL in CAN_ISOTP_LL_OPTS, always sets CANFD_FDF on stored CAN FD
tx_flags, and updates the uAPI header comments and documentation.

> diff --git a/net/can/isotp.c b/net/can/isotp.c
> index ea572b58be500..fbb58beb0e930 100644
> --- a/net/can/isotp.c
> +++ b/net/can/isotp.c
> @@ -1836,8 +1836,17 @@ static int isotp_setsockopt_locked(struct socket *=
sock, int optname,
>  		    (ll->tx_dl > CAN_MAX_DLEN || ll->tx_flags !=3D 0))
>  			return -EINVAL;
> =20
> +		/* allow only CANFD_FDF and CANFD_BRS for CAN FD frames */
> +		if (ll->mtu =3D=3D CANFD_MTU &&
> +		    (ll->tx_flags & ~(CANFD_BRS | CANFD_FDF)))
> +			return -EINVAL;
> +
>  		memcpy(&so->ll, ll, sizeof(*ll));
> =20
> +		/* compat: CAN FD frames are always marked with CANFD_FDF */
> +		if (so->ll.mtu =3D=3D CANFD_MTU)
> +			so->ll.tx_flags |=3D CANFD_FDF;

[Severity: Medium]
Does mutating so->ll.tx_flags here break getsockopt(CAN_ISOTP_LL_OPTS)
round-trip checks for existing CAN FD applications?

isotp_getsockopt() returns so->ll directly, so since e057dd3fc20f ("can:
add ISO 15765-2:2016 transport protocol"), callers setting tx_flags to 0
or CANFD_BRS have read back the same value.  Setting CANFD_FDF breaks
userspace checks for round-trip equality such as memcmp() or tx_flags =3D=
=3D 0.

can_send() in net/can/af_can.c already sets CANFD_FDF unconditionally on
transmitted CAN FD frames, so keeping the -EINVAL validation while leaving
so->ll.tx_flags unmodified preserves getsockopt() compatibility without
affecting frames on the wire.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-getsockopt=
-memcg-isotp-v7-0-7f0eff3b5354@hartkopp.net?part=3D10

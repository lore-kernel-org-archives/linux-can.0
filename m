Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738378;
	b=NBk20zNGXsWQxl2qUmu6lFoxSBRK/CawgPs6x8Xyw8GESaHXICfLOq6Fiz8ab9W31bca
	 mG0dygXvS8CJ6H2/CEgc1nmxeTvX6mph/dbFNfWXBMhBey4z8m94B72u9Zc+Y2IXMN2J5
	 6F7vkk6mfc47gCKLOFjDxekVcel3pI6lb2V26vFXHU365zTPnx/Jld/OqfybJ7/pu8Ojm
	 jR4eEoJz7m60Q3514nLtUCer2AvPLsfbhVhshjT1AmQb16SNpwmdgmGAlaUEqfL3sea/m
	 JVUvUiZxLOe1PdRPmxIMYZI+r61nCXBHSpmAW1pHb9ovKBq++JH9ZTrLO7i5O/Uz8Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738378;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=imszpyZ6YCqtwsjn7t3LY92vUb3x94s7962aapldr08=;
	b=kTKbpdixY3BR6lKeG1hWHEwQlcZB2mAb3l74aPrQ+KC2M3MGah1y/RAC3kMiiJSBkVtf
	 J+NmgwSwRIB4FuYWFWoeRhhJJAe0TBOSJ8uxbgxMRDbV6cAympJpL2L2O+46BLp1jmI9e
	 Ad+8Xz1EuGBfAye+2rVaauL21DZfsfGJ11C45PdKQKNyim3uiK6VT0EeyyMGv/iSlS4xV
	 LbcyEc7bN2iKKdkNQmiuLBYL3ZH7d3AQmBrtqoiCYDpEEOknI3tWvF0CZS6tgMWEesI+K
	 HyH91btFIcynwYRbHKd5kUoUyD7Ge7/Ym2zWh2D55nCT0J7mlbm4MfmRYEhgOcRJBLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eDdok5Kv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09304606A31D
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 13:59:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eDdok5Kv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69C6F1F0092B;
	Tue,  8 Dec 2026 13:59:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796738377;
	bh=imszpyZ6YCqtwsjn7t3LY92vUb3x94s7962aapldr08=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=eDdok5Kv8s+YlE5EOAjYWquY9pbES4a3b/7/IziaV1dRHwLtYX9W4SrxLoDPMBUPC
	 naWVfVjhqRXHDrZeCATBKUH6M2NKIx1PrB4LiTSGvCSaEqckYWgB8v9LoYZ7iuE//o
	 ZkzyXgHa27eyqMxtWb/3cNKwo96oncoBlqmwzKuKM2ZNEXakts4odo+r8VEbzGx7/0
	 u/MMCgbiWjXNxbkA+nZidnAa/uFc1UtOYDsFFiGAJOgw2tzQaRmR/G9QuYTrZHEVBq
	 3D9WNLwUpgKXh8pNiRBoi+ZkGEvAYm5aHLnaMPuEg/4pkl5HbHy/Hy9bl8r4qIe8mH
	 Zi4pMpUUbtOCg==
Message-ID: <sashiko-outbox-256696@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can-next v8 10/24] can: isotp: check the CAN FD tx_flags
 in CAN_ISOTP_LL_OPTS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oliver Hartkopp" <socketcan@hartkopp.net>, linux-can@vger.kernel.org
Cc: "Marc Kleine-Budde" <mkl@pengutronix.de>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261208-getsockopt-memcg-isotp-v8-10-9048c0f3919d@hartkopp.net>
References: <20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net>
 <20261208-getsockopt-memcg-isotp-v8-10-9048c0f3919d@hartkopp.net>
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
Date: Tue, 08 Dec 2026 13:59:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] can: isotp: isotp_setsockopt_locked() mutates tx_flags
  breaking getsockopt()
--

commit e006b5191e4cb9db4369a07f7e480d5f34cbe3d5
Author: Oliver Hartkopp <socketcan@hartkopp.net>

can: isotp: check the CAN FD tx_flags in CAN_ISOTP_LL_OPTS

This commit rejects unsupported CAN FD tx_flags in CAN_ISOTP_LL_OPTS with
-EINVAL, sets CANFD_FDF in so->ll.tx_flags for CAN FD sockets, and updates
the uAPI header comments and documentation.

> diff --git a/net/can/isotp.c b/net/can/isotp.c
> index 523f0412ce483..4352cf3e7e0b6 100644
> --- a/net/can/isotp.c
> +++ b/net/can/isotp.c
> @@ -1820,8 +1820,17 @@ static int isotp_setsockopt_locked(struct socket *=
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
> +
>  		/* set ll_dl for tx path to similar place as for rx */
>  		so->tx.ll_dl =3D ll->tx_dl;
>  		break;

[Severity: Medium]
Does mutating so->ll.tx_flags here break getsockopt() round-trip
compatibility for existing CAN FD applications?

isotp_getsockopt() returns so->ll directly, so sockets configured with
tx_flags =3D 0 or CANFD_BRS now read back CANFD_FDF or CANFD_BRS | CANFD_FD=
F.
This breaks callers that compare the getsockopt() result against the
configured options (for example via memcmp() or tx_flags =3D=3D CANFD_BRS).

can_send() in net/can/af_can.c already sets CANFD_FDF unconditionally on
every transmitted CAN FD frame, so mutating so->ll.tx_flags has no effect
on the wire.  Leaving so->ll.tx_flags unmodified while keeping the -EINVAL
check above avoids this uAPI regression with identical transmitted frames.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-getsockopt=
-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net?part=3D10

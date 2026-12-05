Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796478119;
	b=uOaYgvUUtXlKfQ+RA5QTPRRSICezjfMZAxPSRNrY/5wpxzOyKOSj9gbTMdhY+XNjKliI
	 3/Qwail4TQJgkY0JcMeuEXN17pi0Cuz2T51jX0RMUPTb1bM/SyrDcwuAO3tgFodd28biI
	 HUUWM4DFusZtu866gVK/NCTHZHy7hSGv26VK4zxba3Yg3YIEoiKlcI9fTQOm3j/bsXes4
	 PoXVs/IlXsFM4j5VwSuXf0hlxlmWUOdl67NpkoaCnBZ+RIAgpFyHevrDB5MYZz/hHTQln
	 dXZRu08Zex9+CwJgM8I4HyDEkBJO4BqFWDDAS6E7vZHdnvEJG/yIOTGcve2OqQLt+tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796478119;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=uZQcOZNSVRCm2+ILWqPVGGeXhsF76Jn1JghMxXsl+2c=;
	b=g+dC5kcwTb5hPJs88jq0dw3FHi2HPqLd6qGATodil3WJ+CiL8e1+AipVxrNwFxU5lKqG
	 zqjymuZBlA18XznQN86Re3OuwY5JImv90qbS/XottstrP+Uj39tirYx6OeMonp5eOpxL0
	 9isYrdFjOJuVgD7DYF4stuFORoAks1WPu3wSheTm2WLudsi/SZJSNjpjhGrbJe0nTCd5k
	 SeqQISa87AKF5HwcFZwBL/Il05nHr4JRIHJhSpMPwMAALk2zSFwRDQhLBRmIJJzrXuoP7
	 aRJoMgywvifCJFNbKdzK41FjxMy3Jt36zSwYVT/bwhbvM/xKBIgX1RuAvNx0mbghe0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="e/jfnytx";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6959606A322
	for <linux-can@vger.kernel.org>; Sat,  5 Dec 2026 13:41:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e/jfnytx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CB581F00936;
	Sat,  5 Dec 2026 13:41:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796478118;
	bh=uZQcOZNSVRCm2+ILWqPVGGeXhsF76Jn1JghMxXsl+2c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e/jfnytxZSKON8OBCIMcO9lgJWY9e8Df6rJf3q/BEz8ZWHRHXLveSZhU0FFoEz2zi
	 hT4f2AgTGZKGA76m/5d/W9r82S7t/aaZ8ljqVtkX+M/GZ8mIdDwZtSC0hLEIPrvXId
	 uebo4sYrZeTpbOqs8QWkJCyNYWrvSCyiktKaOT8GY7/2DCcVtcMK4P2btYkE8wSeVb
	 ceG7fu4iDWlOBdYxLrWEfxXZVR7pfv5bUWvjAW8crNg8mh+EWkIstr8ewVOMd10a1e
	 GWgxcOXZopDtiWslpA8YjdABZbozcgdMdfJJ6cSgQfkEVsGIl4hz2jON5i1qcJnOuH
	 jqfA9WvvTS3/g==
Message-ID: <sashiko-outbox-251600@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can-next v6 10/24] can: isotp: check the CAN FD tx_flags
 in CAN_ISOTP_LL_OPTS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Oliver Hartkopp" <socketcan@hartkopp.net>, linux-can@vger.kernel.org
Cc: "Marc Kleine-Budde" <mkl@pengutronix.de>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261205-getsockopt-memcg-isotp-v6-10-9d42c52a90df@hartkopp.net>
References: <20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net>
 <20261205-getsockopt-memcg-isotp-v6-10-9d42c52a90df@hartkopp.net>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 13:41:56 +0000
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

commit 74e28d49a8440367be8803529dcb07349b313cc1
Author: Oliver Hartkopp <socketcan@hartkopp.net>

can: isotp: check the CAN FD tx_flags in CAN_ISOTP_LL_OPTS

This commit rejects CAN FD tx_flags other than CANFD_BRS and CANFD_FDF in
CAN_ISOTP_LL_OPTS, sets CANFD_FDF in so->ll.tx_flags for CAN FD sockets, and
updates the header comments and documentation.

> diff --git a/net/can/isotp.c b/net/can/isotp.c
> index a2817cf21cf0c..cea50bd78632d 100644
> --- a/net/can/isotp.c
> +++ b/net/can/isotp.c
> @@ -1834,8 +1834,17 @@ static int isotp_setsockopt_locked(struct socket *=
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
Does mutating so->ll.tx_flags here break getsockopt() round-trip
compatibility for existing CAN FD sockets?

isotp_getsockopt() returns so->ll directly, so sockets configured with
tx_flags of 0 or CANFD_BRS now read back CANFD_FDF or CANFD_BRS | CANFD_FDF.
This breaks callers that check getsockopt() round-trip equality, and causes=
 a
pre-bind switch from CANFD_MTU back to CAN_MTU to fail with -EINVAL.

Since can_send() in net/can/af_can.c already sets CANFD_FDF unconditionally
on transmitted CAN FD frames, leaving so->ll.tx_flags unmodified while
keeping the -EINVAL validation avoids this uAPI regression.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261205-getsockopt=
-memcg-isotp-v6-0-9d42c52a90df@hartkopp.net?part=3D10

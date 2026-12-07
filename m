Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796666524;
	b=IqqTvrUWXCqpkSk21XCYALOwN9OHl2TuElN4TdpAKTLCznOqwdi61J7LPainyYO5+jtG
	 L1qKwrN0B0QJBb4GFJcxY7F0gsnD000PhUA2c2ycX0KVN8ZeQSMn7ysxJvYTmUKyYfnTh
	 3MYloX8JrWC7FXYPtcPfVQfd62sDJZdSw+2om9utdg555miaWa2XS3H8NayPBN4ufF4WT
	 JbBLVG5AC3tlsTfNdC7YzeZ0/yo63vkmwwwbBnUK2FCen68NeyunUZtBkOlRxErurqtqN
	 Dxi0zYIrqOXhv/0F7xUWuqU/YzqWJO+dH2WS30d2pCC6nUhiP9xRP2XyqIPEr5LSYvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666524;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=2VCWXRHRO+uH0JsqHD02y9UpheC/LYabyLufH4EMInI=;
	b=HMH2i4ex9l7dIQINtGChMU1KuPNQvRHl5wNoI70JUp0K/vs2XrDkcVpbyygAlvnJGTu8
	 zqP66WwtLvqVh6DbI0DWjIUzMKhBnp7yd1PbSWjB+ruIQNaIy2IsM+UI7JUgx9/rH4MmT
	 /58UtnGWeVnKSZGhGlZwmdRsa9yeFqN+m8Vvk5enKuevyJbia8T+m4ywZ4ocHFIbOQ3w5
	 582LoamkJpcD5SJ62JMuh3ttT27hECfKzqmR4rpslMuXggmbisXeF25PPdi/vppce5w1a
	 wPot240jTg7+Kk1DMhGPMCrbuLcr7SNvDFjVoa7fT9IyUHrk5vDwVdHJaDPwfnmabAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=aXV73biu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E11A606A33C;
	Mon,  7 Dec 2026 18:02:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E11A606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=aXV73biu
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 1800C201A8C;
	Mon, 07 Dec 2026 19:01:57 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796666517;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=2VCWXRHRO+uH0JsqHD02y9UpheC/LYabyLufH4EMInI=;
	b=aXV73biusjt0Yp1wmx81gW1mZVrIVuPcAw4jlEv7xbsaF+X0KA6zNXp08ib2zKwfKLuVen
	TyTFOhg0MEXVfD8z8AiKviwSvj2DTYnOqHC2EmivG455eDNYkepaEnf8ZaIjvml9glNXY8
	5fIsmLOwUJCMRuXwauexs8g3oI0UGsS7mOBzCVoCZamTiTqh7inv7E7386ElYa5bXk2D2B
	VGh+ypsYSmu+uTqvYXzlZbIhvLERNrmF3JSAYPLW+hP5Ullc7Ju9qBXL/f30l2uDwnlKxL
	ZCioF7P7nBmkdKaHLM4wSzmLTQSdZq3L6pJdVkZ+EMgmqxUOUDU8Liiu35MGjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796666517;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=2VCWXRHRO+uH0JsqHD02y9UpheC/LYabyLufH4EMInI=;
	b=bWwIzQA93LGgVfN3x+biMoRvi2ezecKGEUM6CnNcBYwdrUfNQppXhvExsaJbNpMtFD4Zn1
	0zkDMNBWnQ9L7Sl7dFXzHUWYsgXlzZyatjeLycpoj+2y4z/xojXaIlNtUKQDF6mKl/2Iif
	t8/4FXyF8Jvbf37C32KKpUaLWOd4At5yPQgEqGYKZ9nO6X3eMAdjxmd5xGJ3iQFWZLf7aI
	XxjOWLTxxDZcZz3Jz1kP3xMjqut1QigcEmYibEB9zEjbpImKSAiRTofVphK5Jf3MLPdPSK
	ufFY/IrqHHnrvpm1s4azRszaKizAmf6qpQMcSxolotWS8F+QmMTQw028qCsELQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796666517; a=rsa-sha256;
	cv=none;
	b=bH+bkWHdzxQ8AhTnMohE0gtslUje3itPGTeNowFGPseekJXP8Vt6POqQnXTOD0V+/YsL8O
	V8lMgZMpEm9lvfcTGY+SmmlzKcvq0tF3bRH+ouKokDK6U97dPa/S8v9HXZV76Uvw0B5Cw5
	10wxlCJsYsNv4hNXQsTAO0GktAFFmfXtYUl1w2YRKP80iY9/VY0LKJcWfIvdbdUMLPEuUx
	r9gy+Tt6Z1LUxpn3DMUR/KcSWjmHyOHGUQ8pi1Ok1YN6NrzUQQ01BW2I9ujZztbOzp7Cap
	C2hFESNqdSnWDZoT0DQ6khgMbOelP8qmKoqvCvXhz6AV6nJMF8ZQwJIMtM6CCw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
Date: Mon, 7 Dec 2026 19:01:56 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org, 
	linux-can@vger.kernel.org, kernel@pengutronix.de, o.rempel@pengutronix.de
Subject: Re: [PATCH net-next 17/24] can: peak_usb: register the netdevs only
 once all channels are set up
Message-ID: <20261207-upbeat-flashy-swine-2a02f8-mkl@pengutronix.de>
References: <20261206173931.2992820-18-mkl@pengutronix.de>
 <179666533514.3148.1632499371940744479@kernel.org>
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="r2ujtm7ifpqdlnws"
Content-Disposition: inline
In-Reply-To: <179666533514.3148.1632499371940744479@kernel.org>


--r2ujtm7ifpqdlnws
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH net-next 17/24] can: peak_usb: register the netdevs only
 once all channels are set up
MIME-Version: 1.0

On 07.12.2026 17:42:15, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 1 (1)
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
>
> - [Medium] can: peak_usb: RX decoders race with register_candev() on
>   sibling channel
> - [Low] This patch moves dev_init(), dev_set_bus(dev, 0) and
>   dev_get_can_channel_id() in peak_usb_create_dev()=E2=80=A6
>
> Pre-existing issues:
> - [Low] On PCAN-USB Pro and the PCAN-USB FD family, the first channel's
>   dev_init() changes device state.

Will fix.

pw-bot: cr

Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--r2ujtm7ifpqdlnws
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaxb0kgAKCRDMOmT6rpmt
0nQOAQDw1t3Pz+jEPKEgZuZkO2JG99Ry5WAV7oIgEUeyGZiuFQEAov0MsjDiMfCg
fvDd6FaxLfXBl/ut5haG7xVO6OMXAwY=
=qjLv
-----END PGP SIGNATURE-----

--r2ujtm7ifpqdlnws--

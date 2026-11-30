Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796025850;
	b=izPOIsm3dDKLwqD99McdJR6sAGioRx5PJf/S0cnjHeJbg7oI0qFHsykii+Xevq/jI1lX
	 TrKxRGw0J3YhF804PPyM70MWmh1IR/zc+W5lBFeRdZVp+Ljj8K75XDCum5fWukVRgYe9L
	 ZYZyra7xqMq/lylnlyR91wMc1HfL/M/+VBpwjHUHRbNQPDi3Ps2Gr5CAcjU3LM+mw5W4F
	 0P8H/0nDzSxq1dUjOgbjUJy7QjXACIS387c9oApQOkeUzn445iAGYSAPswu9DzvKNv7ay
	 FEIcpjrqgggown7asA7AUbmewY99FKEk/vxj5817bAvQn3DY5Ia3+toLvtsYStckpqQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025850;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=X8l/awBiIT/TkbGpsdpnr91es9XD0H72CG8FgW/2UsU=;
	b=4MMBA9jcYAMzzN9VSXtWby21Tv5azZhGNC6vwhTlKuqvAHK29Bin0zFyu0mERlO9Hbd1
	 Rc7DykUt1jsp10oFydYclW5irDVGebDgdBcmtCIKjxrkWwXCWc8zQ0WvbU/kTpvsFGJmE
	 Cw68FvkeZssm9Gm+xWwB5Far44Mhlst8COxUmY5QHAV4n3Fd/uPv6RxIkHBbG+olHKTTf
	 bzSqFoxpBbdaDAPyp7XxM7xei+K/FP8FBYGfpfTTxTHHy76ypXKlDvMJqEIfZFj8fKUEq
	 C9Omwp1SBTkmpj8cdEk/+6WcKq0UH1EWzKuTcQzFWAWJ/SAucR/jfmODuZuQJyO1oVg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ZJzGMkCD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EC9F606A31C
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 08:04:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EC9F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ZJzGMkCD
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id A163F201783;
	Mon, 30 Nov 2026 09:04:08 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796025848;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=X8l/awBiIT/TkbGpsdpnr91es9XD0H72CG8FgW/2UsU=;
	b=ZJzGMkCDhE0g9JuBcp76tB0h4FEz+hMmVYXUJ4nJJs9xkO5NtT6RWOys+d+uX8rYEFFBlw
	Y3F1L6DgVsTDQITRBE2LTmTqc5h601nHFHtohrE97xP29ARLR7qaBzpB8D9ubwHM06WPCV
	t/K8O8sZFg7qkWQvqnyE43u5AYsbKrwPqBgBYsnH1d5hRIhJPtaQEmy4q0HWUhS8EPXnnf
	C2WnNWcTYbXdPVya0pOIgvZIm1hPRcMzQ3tsypvx9UqM5yPDKtDwxtHK/2mRF4qpudk6G5
	7T6O0h3MaRoZcjCA9kE0sk0PWpGhxprB9iLuX8pnS7hu+6n70HWv4kbSfofqUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796025848;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=X8l/awBiIT/TkbGpsdpnr91es9XD0H72CG8FgW/2UsU=;
	b=H07RQmC6x76QOvtsZerPgZf0ARbsVmIw8lCx2EoCXHkiNPdGow08NsRpXPPBgE5mF1dcfr
	ozHMm4Ws4rgXt/nkojeJc+UXuYTXEmVwg+OTGtWAX/kV4MNMU7mkUTD1ZI+993tyksyLts
	SonUmtyPeX/cl+t59aiOFnesaksp8cVFQOPq46iuhG9iyTbqAQJSuLOPwK5KDKcbkuFfa5
	wkBnlYg9uKyKzRSAwPzVG8b8Tp9qv6SJG0l+SWbzIYwX+ygD+A47a3/dbC4gkXf1TNq+AQ
	JJ0KDHsPkgvV1i+BdQ499v+nbMOjTFismwm9ZJL+s69QlcLj0rusghVLk+a7PQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796025848; a=rsa-sha256;
	cv=none;
	b=BJAz/Plh6lCNJurQRXebQw1+1RSDfqZIFMRH1f+3PwjF+h2C1pY4jDf1N6Rw69OF6hfD53
	blTKmPTTR3tYJSyIJkd3MDsICFj5tKre3ve50wYAmzFBvcjD1gTYSD1HLO4/jU4GzBw0EH
	K8Nwjldvs0h627Q+FaKDB7CogYAWZD45WxrCttVWrlNGYHIcp47QuDMGbejfgd+nSPWzGJ
	azEPWi98WSXDeldS3VZfgXJCdKZmsJ8nD5ugU6oS5tesh5RlulGu0a55PX1y3dstzUdmzv
	EYANW7BhNWQGwfBJr/9aiYhS9Fl0nc+htsTo1E3RZAlKxdhK76LyCEvlaANbLg==
Date: Mon, 30 Nov 2026 09:04:08 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: sashiko-bot@kernel.org
Cc: linux-can@vger.kernel.org, Oliver Hartkopp <socketcan@hartkopp.net>, 
	Vincent Mailhol <mailhol@kernel.org>, Oleksij Rempel <o.rempel@pengutronix.de>
Subject: Re: [PATCH can-next v11 2/9] can: gs_usb:
 gs_usb_receive_bulk_callback(): update state even if SKB allocations fails
Message-ID: <20261130-diligent-magenta-prawn-9c34f3-mkl@pengutronix.de>
References: <20261130-gs_usb-fixes-v11-0-3f052bb620d4@pengutronix.de>
 <20261130-gs_usb-fixes-v11-2-3f052bb620d4@pengutronix.de>
 <sashiko-outbox-240617@kernel.org>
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
	protocol="application/pgp-signature"; boundary="ymjijftgqbv3qv5k"
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-240617@kernel.org>


--ymjijftgqbv3qv5k
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH can-next v11 2/9] can: gs_usb:
 gs_usb_receive_bulk_callback(): update state even if SKB allocations fails
MIME-Version: 1.0

On 30.11.2026 07:45:43, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] can: gs_usb: unvalidated data[1] read in gs_update_state() on
>   short frames

Will fix.

pr-bot: cr

Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--ymjijftgqbv3qv5k
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaw0t9gAKCRDMOmT6rpmt
0rCXAP4kUCFSzcH4lK+x1UOjDS0tP7QR1hqpBNzpUr5rcFk/NgEA7VtmTKEJA5jd
UQn+HG4w89r9MkSLP6dkk9BS5GG29go=
=Fmdj
-----END PGP SIGNATURE-----

--ymjijftgqbv3qv5k--

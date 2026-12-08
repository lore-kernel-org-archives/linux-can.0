Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796765439;
	b=ecLWK0UQtrDilua9Gy8xgMFdLfI1UT/eJm9G0Ri9u0H8s3VZdmygqkEIQTmhjRU3ksyh
	 JBLwz41Dd11XDOIZO0HvSa8sV4A2ymGcH/yX56GO3B3QHjPZIfpr37WWN6mH0yalGlI4y
	 QiXsVV1xnYYxQRY/Toc6mIa0lSMPIS0rRp5oZAzN4s7sVR6qIHKytRflasZ5axbC3hbHQ
	 K/7c1J9S2/irnE8IR8sIAGY3mNCFOl0yI9aSTtLyI6j6CkcomDNXnufRes/YWQr7L5XKR
	 wsO8Xmv+JNrqB2OoFRUs/I6fjZB9FG+C7LiNwy+WYytazOQMdjTz9UyeUpyQtLdQWMw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765439;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=Gz87Hom0WWEu77saE6CAkq08h40PJjPWO2Mo9cHG1hs=;
	b=nkii4twiY3I1CpXkqIMrOHwihj9NDQ6QMYNlq209HxrRzt09Yy/ZDc7oqToXC6Ckbt0V
	 hAuRHPUQZlu+QBomrpNQxgUcrSIAaeZSpDwQE3RY06dompUzNccwL2CLgDxoH8OQDnfCV
	 HG+MCBofvknaO7SyputZojEOkr6slf7f00o0vtzCyRlaQq9K+Hjjnq1EOP2m+/Mgsm//T
	 Ry7oY0YuQyR8lJZbNC56+KjjgPQPliyjDxNYm314WRZH6yWYpKCUFA0HdaMyr7rBk6qIY
	 cDG1/4ETo3sgNmzcoj5WF1iyQMQ0bCptotZJXRqEPDjzni0a2Sd5a6lanUR2gixePSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=EnkzADIh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88758606A691;
	Tue,  8 Dec 2026 21:30:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88758606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=EnkzADIh
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 906D72022EA;
	Tue, 08 Dec 2026 22:30:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796765432;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Gz87Hom0WWEu77saE6CAkq08h40PJjPWO2Mo9cHG1hs=;
	b=EnkzADIhIcuF8GmHwuoH6miDnIRUqHm2Yt7YJCyDiAFMvG/BjUMd0Ay0pnYu9NDYXEZHxR
	RYv5sbMXE/AQkxyvVBhZD7XzAC/TX2OxlFP6p3VXZkpcYeXDKi3/k5E5tiMu9oNaMonS30
	LXgKvdgvDMU3iQcagXBZtifrTBowaKwQH1mAh9zGLj1uC5mB3rCF26ymKizwWgwfp6gjLC
	yzs64Uk7bigxEDIIaXpGgNfGEf5H7cvFKzutg0zyk7UmebdUehnbaZCj22tphlmZPZOhBB
	S6JwgE303Ckzs0aXQrhhXanuHlOQwaSdJ/e2MNMxI2Bcqa9KNB96wQiIxm5oJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796765432;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=Gz87Hom0WWEu77saE6CAkq08h40PJjPWO2Mo9cHG1hs=;
	b=TC78vwXQbadTFeoVM2/u6IIPKFxWjbPRmf67k5oLQJLh8Vx8Ws7bqIXZAVs4+7oMuOJkhR
	JVOKmjID/TANMRWPXGp14pgNoj6iMa1mLI71RSe1ajK7JVGg9+biP84E9D6DGJf5acmqqf
	b0a1RaMq6R2GS8UgDYhq43JIMXZBp6kGCMcBYpxVdR3H1jB6IXtSbI3FsQJIQIhxjA+xIc
	bFiJRbxsRTI+hw79upofM5guYfbx4Ae3Re3Fb1mxagUFmPm5L9NSee4OYJ2I3gsDgPNGVi
	swdFrfzBLU37CvGZDH5pUrU4aODIhgjVReHXWAaddsEOAtIyprgmcsh3+6e5qA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796765432; a=rsa-sha256;
	cv=none;
	b=gkfUlYDcPZYzic4taOSajvt/47AVRA10vluDdBGXTwDMroshc7ZFrRGCJsHLmpTekSHOOI
	E9hsTNLOmt5CdsVy5PbvWWtH0hgyFfHAB6ItVnT2r+7Ec3fja6nxg+j8/4eoLuJs1tHFsR
	FlpfgLPp8k7PTJR5GS8fFJ5k7C+RMCZAa4Uh3JAXfSXfFEADxig0XZ4hIsFxyPFqTReYlI
	rDwndkyg3YguyCiXmfCyADj1H/HO8Xz0A0ZaPTyuYadnzAmg/aiUAx8IDJVI69Glde1nBb
	Vnbg/lnyoHE/MshENjPBK8s5n36pMY3dcRCP4Cv/GT2BZZeEKpb1gxv2haIC4g==
Date: Tue, 8 Dec 2026 22:30:32 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: Paolo Abeni <pabeni@redhat.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org, 
	linux-can@vger.kernel.org, mailhol@kernel.org, kernel@pengutronix.de, 
	linux-kselftest@vger.kernel.org, fmaurer@redhat.com
Subject: Re: [PATCH net-next 0/9] pull-request: can-next 2026-12-07
Message-ID: <20261208-automatic-wine-stork-27fe36-mkl@pengutronix.de>
References: <20261207190408.3269333-1-mkl@pengutronix.de>
 <31c314c2-2bf4-40be-961a-107a45475220@redhat.com>
 <20261208-courageous-wandering-armadillo-e0cec1-mkl@pengutronix.de>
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
	protocol="application/pgp-signature"; boundary="wwnisbdx3jmcxzau"
Content-Disposition: inline
In-Reply-To: <20261208-courageous-wandering-armadillo-e0cec1-mkl@pengutronix.de>


--wwnisbdx3jmcxzau
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH net-next 0/9] pull-request: can-next 2026-12-07
MIME-Version: 1.0

On 08.12.2026 10:47:04, Marc Kleine-Budde wrote:
> On 08.12.2026 09:15:14, Paolo Abeni wrote:
> > On 12/7/26 20:02, Marc Kleine-Budde wrote:
> > > this is a pull request of 9 patches for net-next/main.
> > >
> > > This pull request consists of 9 patches by Oleksij Rempel that add
> > > self tests for the CAN J1939 protocol.
> > To be sure I'm not misreading this one - keeping up with the
> > incoming flow is hard.
>
> Same here. :/
>
> > This obsoletes can-next 2026-12-06 that in turn obsoletes
> > can-next 2026-12-03, am I correct?
>
> yes - I've used the "pw-bot: cr" to mark them as obsolete.
>
> > Note that you don't need to
> > resolved any sashiko reported issue: when/where it makes sense
> > solution could be deferred to follow-up (especially for net-next)
>
> Ok - however this one is broken, too. I'll send yet another PR after the
> 24h period this evening.

Here is it:

https://lore.kernel.org/all/20261208203310.3507667-1-mkl@pengutronix.de/

regards,
Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--wwnisbdx3jmcxzau
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaxh29gAKCRDMOmT6rpmt
0t3jAP956w9gQm1BVHDkIaO2hqRNZusWMRNOxv8VvAeWissltAD+IvCNSf/mOle/
3MmcMXmzU6d95uU7Vv7apYH/jS1DMQg=
=dFs7
-----END PGP SIGNATURE-----

--wwnisbdx3jmcxzau--

Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796901439;
	b=2dDfjLQWOG/ThFBVada7jwsA9fLeYGu6pjsNSP3ElJIPINJ689kf2okevac2Oq+qunxB
	 8+naT4d0G4qJxRP2koqYUXT2RzHGiRQEGazkEn4p4vSbhgONEijXKhAkgUwNCSr8ywuv0
	 27ViOIHh44JDod5d7Zk8QKk3MlY+zm9Jpf14aQp3PaIEDuXBUuQSYdMC93FYXkkLtxDwv
	 2xE/jO/8LVaWGRk4oapMLkwkp/Il4/VhJBQw08oe886RpDtLhUUOTsDzvLgvfRzbzT8kt
	 a0sjm2+Tw+7HLcGql2vOGpNaOq8y8bK1VHlPaEyT5+pNqGAq6KqAlxf/lMRz+uPYTvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901439;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=sdmckifOBXHJUYGebPh1fDFtB9VNkASD1XWeDoCfK60=;
	b=I1GPkqn1TNa/9CaodcxQTe+aISVKk2otqjAa15hcHmEEq3NqfvxwRgyccjpyqtyKaN0E
	 TlKFUQ8R8ICGGiRYlO7wodcmJbCF9d+YafSF7n1B53isgqGE8erFUs6L97t4llRMlAOQh
	 sr1FfR4Qb3SMfSGh9LDrPZ8xIkMwBAARFfBCnMBb1oYl+DlAh+UqlijITRRR0w5FoepFr
	 4j7SU6fJUitTCrjvhfUkwor4DXu4Nqx2g4a3Mi0Vak7XC6Mex4qc3GG3Vr8lnkb50SpY2
	 SQtoSg1nVDHCkrTEv7wjCFvEwCvMUoUSWPDbv6Mi/GYWXBTOW2eHWImS8l/WHxB94Jg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=YqluGjCe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A374B606A31A;
	Thu, 10 Dec 2026 11:17:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A374B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=YqluGjCe
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id D38EF20065B;
	Thu, 10 Dec 2026 12:17:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796901436;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=sdmckifOBXHJUYGebPh1fDFtB9VNkASD1XWeDoCfK60=;
	b=YqluGjCeubsOPl7UrWmA0Yn7zgNT0OkVr4rK8JAuuPI+DrmvCAfDtyWKSAskhyPnmvfObK
	eVKVkpFL4Y3Cc/b1gI3mQW5hbCQJW2qjwko1L26+hkfYWvWZ0XVc1sq6ymqOmDwRMyvFic
	mnWRZikSgI4YmcL9lfyEH4EZVPzdSZcgzgDkqWmclsvxsfcjOpedcA0v8hvNlRAYGcZzkP
	APb6APpOoWA/de59bwGIx8PrMFN3vPxzn8s4ZpMu8dUS2yZFnYbfaM3Ez7bfI4QYXlSU6R
	oWveMfD3JHbUYMkPpxKNrFSePZ2YtRT9KQAxg8ENHK7TwfS7S5RKA97zli09Vg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796901436;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=sdmckifOBXHJUYGebPh1fDFtB9VNkASD1XWeDoCfK60=;
	b=Jo2BOTaMfZIqFsLYZBaPvRoL/MN8r0zzWNAoJ8I9ClHwe8h9h9pLBOfdriAK4nseocOTJz
	X61H1GTr4PY4nyD4TVA22dOPdbfec1pzyX59/kLO5hUaJll7z7g/Tu40Yh+UJZACdxFkM/
	QoVpVka1mJuu8ZbJyJpXOTjyElD8+TuEdxGCfrKjsxWyKvYp8bLq7OuEq4EJ6EfnLbbU7v
	ghI3qx8wLku3Hg9ZdYLlurupx8MfMlQWWVIr1uXDmDD2aOM16FlmVGMJRu81tkeWlF6S/2
	xEkYRPP2MvL5mZnlKt8PNJ5+pm18qRuEwsXsL/viCN/P6CRn7EveIgxXdJmC6g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796901436; a=rsa-sha256;
	cv=none;
	b=c75Km1O/cd64w2N3gSUokvG/CGWk7a53focsr0/oe8RSIWXj6S/ZYR4dMemytcKR4O/jkF
	SXMRjxr4SBm8S7M7axFrou35JxN2J6V95qOPQ/6fFDNjpr8pCh3HXR9P+T9aHc6CdVxrLm
	ODgyhjAO9diBKCePZc9vwWMOvPok3K1FyHsyYVn8rSAj1eRemMowHGQ4fukiHmj1zm3s/g
	Tbk0uJmt0QtIonFhhAVCG9etMuFSCW8JRANd8BWF+nGno0QkP5vb6HkpT5UNt2jdLc82kc
	6y5nVi48he0YvfJEZUg3IDzcvnKy01sCZQdUGBTDIob38g/Y653GUQ8VafPqqw==
Date: Thu, 10 Dec 2026 12:17:15 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: Zelong Dong <Zelong.Dong@amlogic.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Rob Herring <robh@kernel.org>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Vincent Mailhol <mailhol@kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"linux-amlogic@lists.infradead.org" <linux-amlogic@lists.infradead.org>, 
	"linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>, 
	"linux-can@vger.kernel.org" <linux-can@vger.kernel.org>
Subject: Re: [PATCH v1 2/3] can: flexcan: add support for Amlogic A9 SoC
Message-ID: <20261210-solemn-benevolent-zebu-ee0538-mkl@pengutronix.de>
References: <20261208064513.857997-1-zelong.dong@amlogic.com>
 <20261208064513.857997-3-zelong.dong@amlogic.com>
 <20261208-masterful-juicy-roadrunner-d840ae-mkl@pengutronix.de>
 <aa11fa0b-6539-4cf7-9449-f731c61e1afc@amlogic.com>
 <20261209-serious-bumblebee-of-competition-f732c9-mkl@pengutronix.de>
 <8bd70600-dd5e-4c01-9753-ef2f7944c0c2@amlogic.com>
 <20261209-courageous-auspicious-hound-9ec504-mkl@pengutronix.de>
 <c1cf4239-3f44-49ff-9e5f-cf21d949820a@amlogic.com>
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
	protocol="application/pgp-signature"; boundary="uiyqk36e3pk3oim2"
Content-Disposition: inline
In-Reply-To: <c1cf4239-3f44-49ff-9e5f-cf21d949820a@amlogic.com>


--uiyqk36e3pk3oim2
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v1 2/3] can: flexcan: add support for Amlogic A9 SoC
MIME-Version: 1.0

On 10.12.2026 02:51:41, Zelong Dong wrote:
> >>>>> Please define a constant for the "2"
> >>>> sorry, this is a bit misleading, it should mean a count for glitch,
> >>>> which is a pulse width which will be filtered.
> >>>> so I update this macro name to FLEXCAN_TOP_CTRL_GLITCH_FILTER_CNT.
> >>> That makes sense. How did you come up with the value 2 here?
> >>   =C2=A0count =3D <3n * filter_clk_period>
> >>
> >> For example, filter clock is 80Mhz, filter_clk_period =3D 12.5ns, coun=
t =3D
> >> 2*3*12.5ns =3D 75ns.
> >>
> >> value 2 is a typical value.
> > So the value depends on the filter clock rate?

> yes.

Then you should calculate the correct value depending on the filter
clock rate.

> > At 8mbit/s a 75ns glitch filter would be half the bit time, right?
> > Should it on the bit rate, too?
> yes, at 8m bit/s, the half of bit time is 62.5ns (125ns / 2), they are
> close.

I'm not an expert, when it comes to glitch filtering, but I think a
glitch filter >=3D half of the bit time is to big.

So should the filter width also depend on the (data) bit rate?

Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--uiyqk36e3pk3oim2
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaxqKOAAKCRDMOmT6rpmt
0h7eAQC0c+Jh5kCfaDmK/Fg5C9pkYs8OJIzr9/uerw7BXsRJhAEAz/kVA0lEYBxh
Oa3FL/9bI1oG3HsiihNJwL3QHmNIHwE=
=/vI7
-----END PGP SIGNATURE-----

--uiyqk36e3pk3oim2--

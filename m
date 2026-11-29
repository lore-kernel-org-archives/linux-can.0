Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795966834;
	b=st/RSS+GaNgWii57dViWz3UbxNQ2npnTKVR9eFJDtUcWOhag5Jfa3zsCS2sK73YAjiLz
	 wKA7kWckNQriF2u5/tOnsLMdi49OjMuIngmZ/ohw8Zi72AyCZfgqk8d7k/24xfon4a0ia
	 1tT7pL+X1GlUGHyC0jRAXEVDyifVnEM2IgFZh5t9mpWhp9nLs+AxuChUNZssONGqA4px7
	 R6FaGXHVHsST3Ur5UKa1dpx42NOGgVERkGkXydJEsdPQJrGnO/BBh4KFtWjoZFAeZnqhO
	 rA2NR2HEax7Nz/AeLxoauJV9PfFtFkm8TF9BUAjxkYwcHH2HRD3LoOqleZ4y8nZmYcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795966834;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=uLJ8rg5ci+S8jkf0ceX61YJENDizLHEla+DnEoat+R0=;
	b=2Fn6KA1B1vIKK27BJKaTX0GHpHgvsXgcAUdWjgP8rdOI5sXtOJkQVwC4+yTSQZaGHzbP
	 3YjMXUMDN1ns8I9dovTaYZ8L1Smb75X1k7xO9f260LkiUT4jbZVzu7gqArIkDoypvYu9l
	 ju6fksk4EBAB//uFcTgYt4NSGZS4U8hibB8GHCowFMNXzssVqiTwi0mGxb/sWcA9xwSeD
	 dzOBLb+5uECn1O0iNWbTVnA3AZxdkREnVaVObQmh6u2W0DvwJIM5VKXaipHhL73lyjZdU
	 VxXRN6abj29m3IssuZkwulfcXUs1a7591ErvQsvyIaUQdZoH8gxzRt0kjpWTK9rOacg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=YHL1rXrI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44507606A31C;
	Sun, 29 Nov 2026 15:40:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44507606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=YHL1rXrI
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 11A8D201010;
	Sun, 29 Nov 2026 16:40:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1795966831;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=uLJ8rg5ci+S8jkf0ceX61YJENDizLHEla+DnEoat+R0=;
	b=YHL1rXrImwIFRDR70KSN/G0ABXxNv9UX++KiH7kGncjan/on4R4PPmad5IF2OF+eSYjCfd
	9bAKz9qPPNQ2/qdgIl3+p26EgW9e2D6muBpIrPrjIoIqkpG39vI4paDtWdYjdySd0KksVM
	bw13o+gGZe5QQjjZuzMqIhB33sX5e5VoQ+GYhCEqRK1/ynFAjQRcKYf9Es+s9CBPdjEjez
	s6PD3YtZRjr36xm1agtozZHPNnB6RioK5fo9sTLzOasYwRtu5LpDzoxnUNvLx9MF73ETOY
	MJdTDV800+02yM659mg3C5NoDB/U4309+UHzOn0q2yLMSHRICLTpmRfvsVNaPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1795966831;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=uLJ8rg5ci+S8jkf0ceX61YJENDizLHEla+DnEoat+R0=;
	b=GsFdnAIejE+k2sySro2TsyfpD4h/PM/7bqo7i11NnDsHQ7/NN+RkGHLcgwEdkc8yu5QHF3
	sto1eRExlerpqRyxCeKIYmLd9f2IUU3ZRM9wP/bC+UqOeYhHNYILRfw0pa9uikLfZkb9BR
	VDCCw6vGLLOHEk4UH8ED5ssSiA5BYqSAj17yPObRovrNb5Wr2Z2pnOGdyZ8Erbdz7+cAR5
	3nIkdKLfQSG/qsbr/h4dFTAmle3ZdTPgNQgbUO5CiZEl8UxNr0ObwumQKO0VbvfRXzCOw9
	wIdo5KrzvQIe0UBVdlwmhyMeWHr4xG/tGngvUIZayRCAfzQ0a+hF6ENuffQ5lA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1795966831; a=rsa-sha256;
	cv=none;
	b=ZnqxOPMemwflCZsYAudJ0QPHho8NL0cWqLuzlAEqeB4kfx+nkFGqnWtfZsRCygEOP+SmEb
	XJXNYmst+iMvJ7RwF4zCROp1dNLy9CMJ7eJPKDLx9P+IUI/TnoXtPXtpIE3KM0GqivHV3c
	0QfMIc0rexsyFAq9uv9yaOLdA2hFTKFFF25vIW9PRERRM4xjxZQu9mwoGmHuHhYri9spRC
	t5Ghhvqsi53/hmal8IIp+4BN7lgULh5z/QmewhJTngVvp/XCKgwkr1TDGDNacAxRALbV0o
	yL1OgYvHqutocIwFuSvvUHV2b6muvDIlK7h/c28oKJhEqKVbK7S1ob6GHVUkKw==
Date: Sun, 29 Nov 2026 16:40:30 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: sashiko-bot@kernel.org
Cc: Liu Changjie <liucj1228@outlook.com>, linux-can@vger.kernel.org, 
	devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, 
	Oliver Hartkopp <socketcan@hartkopp.net>, Vincent Mailhol <mailhol@kernel.org>, 
	Oleksij Rempel <o.rempel@pengutronix.de>
Subject: Re: [PATCH can-next v1 1/3] dt-bindings: can: flexcan: document the
 SpacemiT K1 controller
Message-ID: <20261129-mindful-refined-skylark-c31308-mkl@pengutronix.de>
References: <CH5PR19MB99715661A6B795896AA15DFBD8AC4F2@CH5PR19MB997156.namprd19.prod.outlook.com>
 <sashiko-outbox-239670@kernel.org>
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
	protocol="application/pgp-signature"; boundary="wabi5cksuf7etaoj"
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-239670@kernel.org>


--wabi5cksuf7etaoj
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH can-next v1 1/3] dt-bindings: can: flexcan: document the
 SpacemiT K1 controller
MIME-Version: 1.0

On 29.11.2026 14:01:06, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] dt-bindings: can: flexcan: required property order mismatch for
>   K1
> --
>
> commit ccefdbfb6523420c66f48631383414c8ba9e7248
> Author: Liu Changjie <liucj1228@outlook.com>
>
> dt-bindings: can: flexcan: document the SpacemiT K1 controller
>
> This commit documents the spacemit,k1-flexcan compatible in the FlexCAN DT
> binding schema, requiring clocks, clock-names, and resets while disallowi=
ng
> clock-frequency.
>
> > diff --git a/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml=
 b/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml
> > index f81d56f7c12a5..081237128480a 100644
> > --- a/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml
> > +++ b/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml
> [ ... ]
> > @@ -152,6 +156,21 @@ required:
> >
> >  allOf:
> >    - $ref: can-controller.yaml#
> > +  - if:
> > +      properties:
> > +        compatible:
> > +          contains:
> > +            const: spacemit,k1-flexcan
> > +    then:
> > +      properties:
> > +        clock-frequency: false
> > +      required:
> > +        - resets
> > +        - clocks
> > +        - clock-names
>
> [Severity: Low]
> Should the required list place clocks and clock-names before resets to
> match the order in the top-level properties section and canonical DT
> schema conventions?

Please change the order.

regards,
Marc

Consider switching to b4 for patch submission. Don't use outlook to send
your mail. There is a web endpoint to send the mail:

https://b4.docs.kernel.org/en/latest/contributor/send.html#configuring-the-=
web-endpoint

pw-bot: cr

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--wabi5cksuf7etaoj
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCawxHbAAKCRDMOmT6rpmt
0nK+AQCRt4w9yw6p0Cy0q3nq2r1yGZ+Ixm4iHnkJrhFW/ESgmAD/WKkbMYsfJBEv
yYbliRqgNndi0ZjxAKoK8pKe3MTvZQg=
=aoC4
-----END PGP SIGNATURE-----

--wabi5cksuf7etaoj--

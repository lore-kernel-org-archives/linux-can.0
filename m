Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797849828;
	b=0tgG+RZ5c0tbUeJyhquiYGfkc+1hh9DjQ3xrjM8w0dthPPLmqaZl7nUonoZic39Kkw7e
	 XSdizGBmcWF/bh3GvhPpyEmSVF9VFfL1o1mNtsF+w4qG3vZnfetiBIkCkydCp5wi1FWyK
	 DcgxnCFb3ez1mztuADV9se7iyQCV6g+YcAIsUzrPSQG3ZjIg3lV2+rjHUtriGMvhbdk8F
	 d0TiPYRfzvUhxxyr6ywNGjs1xy026oNN3QfkhVsTYoOsTX/1rxvwAhATNlUD96dAuOkT7
	 XX5L2qQ9qcniPI9LGvxXebHO8oqPnFCnVA8s6nz7ahl4qu6JzO60dBSXPM43rRfhfrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849828;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=b4rBEI8nh6c6rjZGMinCJYNuOrsxSPfTJaJV1JZGyeE=;
	b=w/7LubqCq293cKnYto+IFsIpF4aGPKXp8V+Op49zg4r7fjNziR3YZLfkNbI5BNcLstZu
	 R4r5TCJKqjlQGwkoM2x5nX0hOZ5+iy/EylR8b/U5CemSiVM19rfW4ezvTTC3ZzFzVd1fS
	 BvOD2AA1BvUleUpIKU9qd/GZSWIIP78+P22EE4rLBeuH3yIYUEPhSliwOmuKSoCrX/V/C
	 zQ4dvxuFSHb2k+EN/y9zycACJCCgQNqU7V+fsKFIEEVFTER6rcOZDxMHAkqKygpxBjKQ4
	 nRVhljH3jUPp+c3EE/Zk4Y3LEKqZG1EdmOWPFHbQi0f2vBdw9yTJwjxn15OYR1Ua0rg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=dHiFfTYp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CF84606A68D;
	Mon, 21 Dec 2026 10:43:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CF84606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=dHiFfTYp
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 3A7CF2016D9;
	Mon, 21 Dec 2026 11:43:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797849825;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=b4rBEI8nh6c6rjZGMinCJYNuOrsxSPfTJaJV1JZGyeE=;
	b=dHiFfTYp7iFHkmQ/ewHJE2/O041MJMbON8fb3lkO6FIScEQvKAL5EEDpP2TPyCZFeBSQT4
	Gzt6WCj0O9d/kcR9BfuoUNE1PhkuaM22vrLsh34b5z4c4IUkVarBCBSP+Q2a42jPAEuXPd
	duFDcf81ubxd87Qq4sToGktX5X6siE7xrUSuDEG6eFIQDIXSGyfkW+ybkLTcPStvE6iWFe
	KMql+rLahMBkW/e8NfeLN6WDKTEnG+VBItAyRV9NV8e6DZ1kmu/HC/lg5xM+43WW0mBeeq
	o4XiRZqy8nu02RSULCJhPbmT4H4bMSlz0J8OBMI9fG0Lg7eWt7V6s21FOZzwGA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797849825; a=rsa-sha256;
	cv=none;
	b=YIWxPOigX/KCcnC7hzQm9OIbzPLvCUt9nO96VV/ilBCBdMgOXpvxJslHFPl2Vs2goN4kr7
	7Lx3drEDjCPl4jElgk2/SLi+PcijnbOnkvHzVcyWfkDrXHpnqqbGDv+PCVYK+nMtAHepJB
	z6ihE2eA0lMbQ+CB3HOCSBklSI5aKxfTzHkjVRRZZPacuV5/nbfFgK48OHkA5M+AJXSZuv
	vVamGLlHrUS14Vqa+aG26BLWH/9RxoNrngGBam8J+ducpADzYGHWuw+gWef0ZpQBqM8Th2
	UCDQ6u3rk/kWzUZVrn/1BaAzShvJf3+RS3/UPAjK3qeX5F4Ladcmx6ShV/oeRQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797849825;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=b4rBEI8nh6c6rjZGMinCJYNuOrsxSPfTJaJV1JZGyeE=;
	b=Gb1YRUyb/8YV7bGpf4/gRntuEo0aDHbEJBOPOUxrleMRciHAHf37+3lrP2b5OfMmuoqQ+Z
	leADoD2YQg3MAuR+zKyYFTrklNAGjvKDk8Y0ZvF6eC9FQW8WIzcmX7MgO2Z9m3XCOSbxCd
	gqaLTB/Q6L3jOiJybskeYVXEmWxSVXegmO7PiTE3kROnu2aDgun16gsYt6V/mpQZIWi+NT
	vGP+i3JIBjkl0Sklj8UkWzErgwZqlg5ixwDjN5Jqmbwpm48s9ATc5KXCKBQWK/rEOWfWB5
	d1mnYYED1+p2DNttJ/uPv0DKXs3POKSJUU+M7dcpLMqLo922lKbsBlih2tThwA==
Date: Mon, 21 Dec 2026 11:43:44 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: zelong dong <zelong.dong@amlogic.com>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, 
	Rob Herring <robh@kernel.org>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
	Jerome Brunet <jbrunet@baylibre.com>, Vincent Mailhol <mailhol@kernel.org>, 
	linux-kernel@vger.kernel.org, linux-amlogic@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, linux-can@vger.kernel.org
Subject: Re: [PATCH v1 1/3] dt-bindings: net: can: flexcan: add amlogic a9
 support
Message-ID: <20261221-massive-brass-tuatara-ab378d-mkl@pengutronix.de>
References: <20261208064513.857997-1-zelong.dong@amlogic.com>
 <20261208064513.857997-2-zelong.dong@amlogic.com>
 <20261221-lurking-sticky-tortoise-aeaa7e@quoll>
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
	protocol="application/pgp-signature"; boundary="o3qmsyiq6yci7hgm"
Content-Disposition: inline
In-Reply-To: <20261221-lurking-sticky-tortoise-aeaa7e@quoll>


--o3qmsyiq6yci7hgm
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v1 1/3] dt-bindings: net: can: flexcan: add amlogic a9
 support
MIME-Version: 1.0

On 21.12.2026 11:27:11, Krzysztof Kozlowski wrote:
> On Tue, Dec 08, 2026 at 02:45:11PM +0800, zelong dong wrote:
> > From: Zelong Dong <zelong.dong@amlogic.com>
> >
> > Document the amlogic,a9-flexcan compatible. Besides the regular
>
> Why in FSL file? Your have entire commit msg to explain an oddities...

Yes :) - FTR:

The flexcan IP core [1] is used in the amlogic SoC.

[1] https://www.nxp.com/products/nxp-product-information/ip-block-licensing=
/flexcan-controller:FLEXCAN-CONTROLLER

Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--o3qmsyiq6yci7hgm
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaykC3gAKCRDMOmT6rpmt
0mu8AP9D7lBC+BFxvHc9du7CBo3yPd8R5Pfbvi/B4wISGwcixQD/WH8zY+byc0YL
qZ4Ny03XUYCLKAMHRQCmR7jikMXZwQg=
=1WXy
-----END PGP SIGNATURE-----

--o3qmsyiq6yci7hgm--

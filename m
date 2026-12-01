Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796113375;
	b=3vzvC1r0PNohob0IfBRvIA4q9P3pxkGhZk+6cb//yASztM+c2Rex0R2CcxRpgxAt0aSh
	 gTua38KCe1RNasITVHgi4yobRtfhsMhBoITcqJt75YNYW3/en0JQLcay6Xl6Ay1rfvxdW
	 dqa0nziBDtWHRh4iUHwR0ZUzL0J77wSOoTiuOuiAjXHeMvw3OXJ8pBFqfUV6GxRenOhSh
	 Ec01fpt7FtnPy8U08K0aof8p3uNicn2fHKKMFQbB7MmK82slVVvM6bGh3Sg4OLVt7EQU3
	 bKaIBAFuMXvDWtlJSMGO13ZXYjspSAxKw54UuiC4CttK8StxDerPhO5UaFelGuH4IwA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796113375;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=PLq7SvscPX2cbfl18Cp6MMrqOHeGn2BaNP7n7kGLsfg=;
	b=E2n8VkDp6HPsDdi1TXOyheecmj1d0haXsyc61mOO6i8twAZQahZXueMlWPY4Hfbvkoa8
	 uevub6NHng56/DdqAGeU/92iz5X88M7dZ6ynCm2OejhQB8I2CmnM3DPGzK5telpyf6wg6
	 NjanMfbVQjHHmz3zSCVZtXG3cTR0nFUbl/TP9p5AEDJZpLGBXwT12sERI2Qv8lcSCq8YT
	 v1ASiwMdBwpTKPkLXxNa/eqqMTYiuUg1dh3tTMALxcLyjppJGa60piWj+YNhFRTmKaSGq
	 ySNA8h/RN+V5Bgh/0i00etgMd12GykgCxpFLC2ktR9ynoZvLwQZbqXpGC3y1+KGRGWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=TpEpf9L1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB2BD606A684
	for <linux-can@vger.kernel.org>; Tue,  1 Dec 2026 08:22:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB2BD606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=TpEpf9L1
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id CD790201BD1;
	Tue, 01 Dec 2026 09:22:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796113372;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=PLq7SvscPX2cbfl18Cp6MMrqOHeGn2BaNP7n7kGLsfg=;
	b=TpEpf9L1KH77C+aw9OyWiFhOVvHi+w+EtIULojNGTNPuqfz+zOa5fWbn5Ht2gpcgAwRxjv
	JUJ1IrSFvfDqkJfv+slksap+yGKh1MRrhnkV+3fiCXEwJlhoFa9xHFa52o+MSDMHHFV8lb
	UQWyowZuX10K0bDPo4lC87jspgnSlWH995SBeLzrn7XbDvvdM3WqAiF7AYmSWemwcAEHLM
	b62SzLCm7njOxPyI+jpGZGnRjp7veSXWwaeahMJSSEZ6FBCn4A8+PlArx2qz84q7ABuKvb
	QFMRRP8o3XJfUNG6VUvBLuD3Gkp9XRS0z5UJceY0zKXGIQiVIPVehAtC9NYd6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796113372;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=PLq7SvscPX2cbfl18Cp6MMrqOHeGn2BaNP7n7kGLsfg=;
	b=Dg1ZQ7U1UNjA035GZPAV2zckH367MxsdgT1u4nSGGrOngSrCdUNYGlYG3Za3T7qRjK1QWG
	BB75Zk7pfQF9G2YNz6dW6Fyi+pM6RQVHP5SteIVa9pmJyrBE1mknw5U0yCKQQpyi/9TMkk
	9XYf2FSz1rzw8tTYNJGWOSVUAlikH9ffFnF0x2iuHCaPufLaw+StknKLmce1ySKrNLq0P1
	n/7WkjFCAzH/u6KFe3LokjNpiqE+P4Siu0szASIjEMjiw1UV4VIXM6zt45EGtifJ6J7P9T
	01OYq6xKpiYUMkHKl/bvGEFR/212vXbC29eSIzWukYWUT+CYadi1MidXdrMW4Q==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796113372; a=rsa-sha256;
	cv=none;
	b=OvqeBdBAa+KCF8/VljEMZm7RzRhV4JLctpxBEMN4UcOxQbyrinPoECy5feEp2Htax+iQgS
	R8H2N/f7t7M/q2P8Di1dzYJu6Ra6D0NaVE8NHeDn0ZD5IxVEqy9QkuMEhC9Z/u62fJwtly
	KBL7cQL5Fpke7du9zne4qHbRScoxYe/5ZxatNExKxgS1QfdyMSab542m0Rf9canIUzrMZq
	1R3UUR9d+xk+/ePHJuUH3/oQTOyQ+cYpkQlyg92rnVq8FlxlTeVPmiQ3PHmR9AayP4ZlEV
	TuT/DUyL/iZ0weGvdk1zso+MJs/dBrLATEc80nKXwE22ltKd+AGIxzBv/BJEhw==
Date: Tue, 1 Dec 2026 09:22:52 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: Dan Carpenter <error27@gmail.com>
Cc: oe-kbuild@lists.linux.dev, lkp@intel.com, 
	oe-kbuild-all@lists.linux.dev, linux-can@vger.kernel.org
Subject: Re: [mkl-can-next:testing 1/10] drivers/net/can/usb/gs_usb.c:1584
 gs_usb_probe() warn: passing zero to 'PTR_ERR'
Message-ID: <20261201-cunning-jumping-cheetah-ed2a11-mkl@pengutronix.de>
References: <20261130164854.GxDvgW5x-lkp@intel.com>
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
	protocol="application/pgp-signature"; boundary="3rsrdspyjq3t3xja"
Content-Disposition: inline
In-Reply-To: <20261130164854.GxDvgW5x-lkp@intel.com>


--3rsrdspyjq3t3xja
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [mkl-can-next:testing 1/10] drivers/net/can/usb/gs_usb.c:1584
 gs_usb_probe() warn: passing zero to 'PTR_ERR'
MIME-Version: 1.0

On 01.12.2026 08:18:53, Dan Carpenter wrote:
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/mkl/linux-can-nex=
t.git testing
> head:   5725ebed55a274653e504746eb817c357cce8f75
> commit: 1b0effd16b311489c2177d0b159de1f09a926419 [1/10] can: gs_usb: gs_u=
sb_probe(): init netdev completely before register_candev()
> config: csky-randconfig-2200-20261130 (https://download.01.org/0day-ci/ar=
chive/20261130/20261130164854.GxDvgW5x-lkp@intel.com/config)
> compiler: csky-linux-gcc (GCC) 16.2.0
> smatch: v0.5.0-9187-g5189e3fb
>
> If you fix the issue in a separate patch/commit (i.e. not just a new vers=
ion of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Reported-by: Dan Carpenter <error27@gmail.com>
> | Closes: https://lore.kernel.org/r/20261130164854.GxDvgW5x-lkp@intel.com/
>
> smatch warnings:
> drivers/net/can/usb/gs_usb.c:1584 gs_usb_probe() warn: passing zero to 'P=
TR_ERR'

[...]

> vim +/PTR_ERR +1584 drivers/net/can/usb/gs_usb.c
>
> d08e973a77d128 Maximilian Schneider 2013-12-24  1577  	for (i =3D 0; i < =
icount; i++) {
> 45dfa45f52e66f John Whittington     2022-08-22  1578  		unsigned int hf_s=
ize_rx =3D 0;
> 1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1579  		struct gs_can *de=
v;
> 45dfa45f52e66f John Whittington     2022-08-22  1580
> 1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1581  		dev =3D gs_make_c=
andev(i, intf, &dconf);
> 1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1582  		if (IS_ERR_OR_NUL=
L(dev)) {
>
> This should just be IS_ERR().  gs_make_candev() can't return NULL.
> https://staticthinking.wordpress.com/2022/08/01/mixing-error-pointers-and=
-null/
>
> e9a2d81b176109 Maximilain Schneider 2016-02-23  1583  			/* save error co=
de to return later */
> 1b0effd16b3114 Marc Kleine-Budde    2026-10-06 @1584  			rc =3D PTR_ERR(d=
ev);
> e9a2d81b176109 Maximilain Schneider 2016-02-23  1585
> 1b0effd16b3114 Marc Kleine-Budde    2026-10-06  1586  			goto out_gs_dest=
roy_candev;
> d08e973a77d128 Maximilian Schneider 2013-12-24  1587  		}

Thanks, Here's the patch:

| https://patch.msgid.link/20261201-b4-gs-usb_fix-return-value-check-v1-1-6=
93511dd12b0@pengutronix.de

regards,
Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--3rsrdspyjq3t3xja
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaw6D2QAKCRDMOmT6rpmt
0kBjAP9W8zygojhTIlobECd/mmYgGkdPvXuk42pesd6+WSIMJQD7BJR0HRHEoqlQ
9UpwTefpHCsYadYapJsm0Bo3q5i6MAE=
=4gJG
-----END PGP SIGNATURE-----

--3rsrdspyjq3t3xja--

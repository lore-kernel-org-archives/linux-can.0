Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796027226;
	b=KFkvvPP3R/yLon1SJIu4vX6foDaTbbFpkXkVPCq9LrVZPU9zOjjAjClQ/8M1Z7svEsS0
	 VvoIAI2hC5N0w/ApKt9MT7uHTLErUaC9f82FXFUVLYtyNhrigcu40Uk9BIlGpvgf6rown
	 o+mbeBJNyp552+JRJMZ1pAoWlghHJ+6tqdjk0hsvzxlJVbnPup+zmnTTXW9JReFs26jg9
	 RYtjcxph60Gnvc1H1G96qA7ULg4XkYXh0JTrbNVJCZBpsLVPLNMT9gc1m5kGPB6HVggJF
	 2/TJVF/NxmKixQL1eayjXgh1LOaPRUa29m2QRtMFYw2gmj84a9GpHY+A2v97THs252w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027226;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=guWOb7yR5xDB8kwOzwouhhaUEmoJkc1WOLdHGJmNrAU=;
	b=20683XybJQhXiG6FFFbkKXPQNnG1zkYNS3MTFAmXQMfhnBb4/xkzcK5NokGyB7j7bFCJ
	 hxOQCHfCcyuYVYSLdd7UKzAC9a4TJZ5iOlS5OTGKyS3fJD6xC9qA1jY5RsLYqxJfGkQfh
	 jAhX8hrK0CW8W1QNlfI2XRV+r/vtdOho7Xze2ZHKWreX43/vJYbo00BmNuw8vQc5/VJVS
	 8lxDJSUKukOXCiqQr8JNm4EmPneGuhdZ7B/Qg9oD5uyNFjCyPp4jqQKOVuZeQjEyxXois
	 oJZF4lxl4uuCOhGUeO49MSSGORA4QX2883aYsl7y8DuN/JvxzC14K4FdO142bJVBSZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=BWZOrK2A;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BBBA606A32A;
	Mon, 30 Nov 2026 08:27:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BBBA606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=BWZOrK2A
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id EB131200037;
	Mon, 30 Nov 2026 09:27:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796027223;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=guWOb7yR5xDB8kwOzwouhhaUEmoJkc1WOLdHGJmNrAU=;
	b=BWZOrK2AuysNYbEzIHbcks9vsPW9xj5zbr4eTqoeQeJji8JRiHdBar0lTHQx86q5yHMqYz
	SMWzyUVPHiZdsHg+yEkyuaH0ti4Zvb36/Jj3rt7UNbDeYujfUaPyy1kg8Yzd22Alkpxyk8
	qdYAxiVFARONO+M5mUpbnGgNYiNqELFxfJY+NbppWUafgGWI7pOFYeHUXwEDbgGwoGzARz
	LLbWJMSIxh1AxirWjZwiG4M7aok/wuuoVNH4TZHbyxVlB3KAjpRkUlomreUyFjglxGMD9n
	LQdJLWV4nKxh2XB+NgCeAVoQ9s5NwAZuY1CuyxiXD3M47Rce/8TbpAY1kpIc7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796027223;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=guWOb7yR5xDB8kwOzwouhhaUEmoJkc1WOLdHGJmNrAU=;
	b=FmSSklN7aYsSLPCXCHvhoAoBIgCXoiCp79qKJYmGNUyVMNso2jzXZBnIhOLRJzX1VGHRbZ
	R5tQetkmfzsZ8J4v+Psw0FgKpPoQJp5E/TeEUnSadtnzPJuJLLFR2DEfmqaprgXKG8dGCr
	ih0f6m5vVKpEX/YE5oZlqMFgH1H0tecxjzzhkoD3mtoYhJuvCpdbiVD2poE4aO6IuIRKWZ
	7xAzmaUN0L0U3W15bo+/s2B6K5v7B+QmCJ2HX9l5c1+eeMDPKTjGd7Q7L7xhU7pR0P7Q5d
	9IjMSDO+kDj1Aa3/MVqWN/QvCNOWgNqL8C1mrkAljzLx4Qkz82MG4SDx8QhIEw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796027223; a=rsa-sha256;
	cv=none;
	b=M+LcWlrvhgzWZqt7dk6lJOFMx00gw8stOv4PlULf+pFuZ4GW1g1p701Jti7JuQeAtjkeBf
	yS9xwdrFEIfKOIQnGtQzvkwPXUEK9PLF/5G1YGETSaDjHDq3T2OV0humFxaKX4My+gNhQK
	AmUnaiw8K6aNcbciOXxxWvm0GOG1Yt8LM/WZPdmG12KSAUk7jj6nmdmXy2ntdW41ZJux4d
	5VuRA5BbWyxPAoUzgVGWvXx9FK/o0DL0Ix+fO7Po95BPC7UBF1EMX59anulLmM1UYawmU1
	obxda8zneTEQDxBsGG0TYW7gvuR8b9mf+G7L/IRyBA+mth8YIxWLxAAqleIh8A==
Date: Mon, 30 Nov 2026 09:27:02 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: Liu Changjie <liucj1228@outlook.com>
Cc: Vincent Mailhol <mailhol@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-can@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, spacemit@lists.linux.dev, 
	linux-riscv@lists.infradead.org, Yixun Lan <dlan@kernel.org>
Subject: Re: [PATCH can-next v1 0/3] Add support for the SpacemiT K1 CAN0
 controller
Message-ID: <20261130-witty-casual-mastiff-6e73a5-mkl@pengutronix.de>
References: <CH5PR19MB9971562362288E6AE5F4F4B596AC4F2@CH5PR19MB997156.namprd19.prod.outlook.com>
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
	protocol="application/pgp-signature"; boundary="4geqfytrsvpdzchq"
Content-Disposition: inline
In-Reply-To: <CH5PR19MB9971562362288E6AE5F4F4B596AC4F2@CH5PR19MB997156.namprd19.prod.outlook.com>


--4geqfytrsvpdzchq
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH can-next v1 0/3] Add support for the SpacemiT K1 CAN0
 controller
MIME-Version: 1.0

On 29.11.2026 21:53:58, Liu Changjie wrote:
> This series adds the interrupt-driven application processor CAN0 on
> SpacemiT K1. The binding describes its clocks and reset. The driver
> initializes the ECC RAM with 32-bit writes and uses FlexCAN's existing
> CAN FD mailbox and interrupt paths. The SoC DTS change is separate.
>
> An earlier version of the CAN0 path on Orange Pi RV2 received
> 4,617,536 of 4,617,536 frames from a ZLG USBCANFD-200U during a
> 900-second run at 1 Mbit/s arbitration and 5 Mbit/s data rate with
> 64-byte BRS frames. This measurement predates the present can-next
> rebase and the change making reset acquisition mandatory for K1.

Can you also update the "FLEXCAN hardware feature flags" table in
flexcan.h in a separate patch?

regards,
Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--4geqfytrsvpdzchq
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaw0zUwAKCRDMOmT6rpmt
0swlAQD2Ly2xnK+uoKLUrdYzbIzvxvEBZeyhyRJlTQTh4dJTrQD/WIs2KMDiWrau
P6Z9og+FAtB2gbtwvkUmaj7qI5dMNAo=
=GfqO
-----END PGP SIGNATURE-----

--4geqfytrsvpdzchq--

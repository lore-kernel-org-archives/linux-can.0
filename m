Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797861444;
	b=QPpS3QtiTDqnGHLhnTvu18He3rtGa//9EJXIVjWnVL4V268xx08e7iALw9JKFYP8ryIW
	 iGRgo1Y9Qeo2y0/zeqwT+TKl1x7kxSmyQttADwAt/eaWnvJSTfDMtuL2LOflqqm8POWSz
	 lChyRgV8gynJbRLFBxH5zqYh/NixoZXHCWc5Cp7e70JHh0JVgLYzHfQCgsKLs/zkd/6O/
	 4LVCnuxiIAtVOQVEuSEWuLReHl1Dl0uz/Lei+xBJENVLAF/d5D8JCZbNkAGbjutCdOUrG
	 zm2YhcBqNGOi+BQb6Cotz8+C4VMSnAsr/xfxa4823pnGs3z5u2wMzXI/InRKP/1PzdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861444;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=XBHHGsYNgC1swY/1VMelGM2yWVJAK+I8UBSpn2O7+fk=;
	b=5S/dLAAkzl6EqPVHdORscn4+2HPysZQQnO6kHGRb6a3Ka7sScUDoG67C/LL3t5XAcFG2
	 58vh+/42dWgJBkn607kdiwYX92KtwwhhOfhDrvY9ipfgXCFugLuso2fRmudb2YggAG5T1
	 2wXONryeU5EhO05auqLO23Z18N7yxjRbNF4Cyi1WfECXsBAK7SwapP2U665yDolKW9FaO
	 sjCjDgxasb4uQs5L87tF2CUKTKGMx7ayG2JrM6R9GSc2QnzNKMQ0bNPEQapn9ntYmJdnG
	 kqbHqJVohAr9cCzPkUu/RGVqCEwW+C0ieMoCZY2WcLXea7LInHspiCL3bgQc32H3R6Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=a7c66ran;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B75A606A333;
	Mon, 21 Dec 2026 13:57:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B75A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=a7c66ran
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 9FF8F2010AE;
	Mon, 21 Dec 2026 14:57:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797861442;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=XBHHGsYNgC1swY/1VMelGM2yWVJAK+I8UBSpn2O7+fk=;
	b=a7c66ranatSzFCZk7dKBU81kOSLzLlGrlTH/F+mzBFHC4PrO4893Lmyck12W3fED9O09xQ
	FoxBW+7zyLgGpygmJ1XxA4Qv4lMlQcek8COTNgpciXDtURBtlAKaxdI93Fc3avt6mOkTld
	jOeligFNIIXQTUaSSPFlLABANakAVnKkEPG0NaKwBCUjw7kmTzPMjFV6oMsxSxszvCQLfU
	D1m8doxn5lPU4OhLDvoyOazvW4Y2zlEfmA9b889ioQL7ZANq4VDUZoP95xoDrIJCLAo6RA
	A7nALegX1hHXnm60DCFAJwyzEvaFV6Nwj/UkDZr/JN9ZDHfHKKN7Lx7Tmf9mEA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797861442; a=rsa-sha256;
	cv=none;
	b=QBnwu21IkyMk+4rxsje83ioHxkXkJ+DjvMLuhIMI+kczpK1FttCTZs1cLLRyHhjJhGMFsU
	k6rC1YPkC1gYwyyMu4zBswgpSpX7VMX8RtuejCOO9ns1nz4+0FjygKJCkMQ0gzgdSCHWo0
	oXuj1mAnAUk7FQ5ImNOzD0mbTOSxoEpxkocaYXBm+WDEc6WxQz//KazwVhDI9llMqw9gCC
	clqMnOHM+RF6pJlkQ4a4M/FrGBgm8Bt+IkFzgl7/g3eyKYxpsAEKdkRCycMV0vFxy9CzFE
	OXkVPYE5XgG/nRID/iNzELyYAtwDxi49Fg3iIxomjRXTZ6VCLPYvrRTbFj/X9A==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797861442;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=XBHHGsYNgC1swY/1VMelGM2yWVJAK+I8UBSpn2O7+fk=;
	b=Rk0C15gBcHm9lqrNMGPVI1sPR3hjIXgsgoz52SxfRIAcuMsZDbJmmA079RoC4akaGJilta
	LJnuaeM70IJIgQ53DLpVZH3xNAIsCZK1Gs66fAqQsrfrI4Nid9TUoBioTHTdrXg6x/4ZTg
	9J3zOUYxzfU5ZdNrGsN5bGYsYrHnBVHgZ9P2sA8yZN4Zef0LuOC/UXMqlb7FWQ+g6pYCce
	OZwpA7vHd06ne8+TXNqR+P0BmMdP2zAJp2JFQ6KrrrPMEI9RQFqfr1JtIPRdTvMmx73lpL
	wDxzSqIwh8eBrarL/JpM4IsVqJu4lLlsrPWkMI/tDxMci6TZ2XoJnd9pQK+vkw==
Date: Mon, 21 Dec 2026 14:57:21 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: shun peng <pengshun2007@gmail.com>
Cc: Yixun Lan <dlan@kernel.org>, Vincent Mailhol <mailhol@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, linux-can@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
	spacemit@lists.linux.dev, Liu Changjie <liucj1228@outlook.com>
Subject: Re: [PATCH v2 3/3] riscv: dts: spacemit: k3: Describe the five AP
 CAN controllers
Message-ID: <20261221-orthodox-stirring-mammoth-e0e648-mkl@pengutronix.de>
References: <20261221-k3-flexcan-v2-0-1fbf9acd43e6@gmail.com>
 <20261221-k3-flexcan-v2-3-1fbf9acd43e6@gmail.com>
 <20261221105315-GKA342804@kernel.org>
 <CAAYdFTckfJZfJuduRduNd+iZ9qB9ePZc+XvSVQDFKFiJkGe-AQ@mail.gmail.com>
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
	protocol="application/pgp-signature"; boundary="jaitmiqjmkjg3bcl"
Content-Disposition: inline
In-Reply-To: <CAAYdFTckfJZfJuduRduNd+iZ9qB9ePZc+XvSVQDFKFiJkGe-AQ@mail.gmail.com>


--jaitmiqjmkjg3bcl
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v2 3/3] riscv: dts: spacemit: k3: Describe the five AP
 CAN controllers
MIME-Version: 1.0

On 21.12.2026 21:26:10, shun peng wrote:
> Hi Yixun,
>
> > Could you clarify the actual reason behind to choose clock source 0,
> > or what the register bit FLEXCAN_CTRL_CLK_SRC means for SpacemiT IP?
>
> I did some experiments on CAN0 to check this:
>
> I switched the functional clock between 20, 40 and 80 MHz and tested
> both CLKSRC settings, keeping the same number of clock cycles per
> nominal bit. I also verified the CLKSRC bit by reading back CTRL1.
>
> The FlexCAN TIMER counted at approximately 250 kHz, 500 kHz and
> 1 MHz respectively with either setting.
>
> I also removed fsl,clk-source from the live DT and verified that
> Classical CAN, CAN FD and CAN FD with BRS all passed internal
> loopback with the driver's default clock source.

Please discuss with Liu Changjie why they chose the fsl,clk-source
setting.

> I haven't confirmed how the two inputs are wired internally, but
> I couldn't find a reason to override the default. I'll drop
> fsl,clk-source in v3.

Note: with loopback only testing you'll not find most of the clocking
problems, as you don't have an external reference to check if your clock
is correct.

regards,
Marc

--
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--jaitmiqjmkjg3bcl
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaykwPgAKCRDMOmT6rpmt
0oM+AP91x3PM7EhTmJQWcmfwolMKsHG92YqJKjZUZ+jXsMNqIwD+OQaEy/9XGfwJ
su5s4M8wRNiK+PYbnz9nmo0NLciregE=
=jQPN
-----END PGP SIGNATURE-----

--jaitmiqjmkjg3bcl--

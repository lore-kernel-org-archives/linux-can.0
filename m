Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617543;
	b=vJxfrvShU+huKwihVFZ1DaTEIYDQRw1SN/i3avyZGU7XSInKsw4lNvOUwVW4sc4mCQ36
	 XEkvfUqAgeuOJASvfNUVWdJeO633Qs7XaDeDeBklDFnhUBGzL9YyP4fF7lEzoJOU00Pj+
	 hoFKLWOPsHL2aITVBwqJi70j5dmRqS2c3yN8glafTQFWN6098aIuSDoYm73TjjX1DiNno
	 j1VcJfo2Jcu9pXtrwli9Y0TcZo42xmKDiGFH/Y86w+/KvEptq4RbyKiyWHwbJHeUfZWMp
	 nnKgX4i8Jb86DRdGRKLDiJ/3rBvHdx/F7VJSUft2+sX6hvqp0Gy5XWkgUo1qSFTX/cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617543;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=enThGXEzLczGeknuzq7uH1vYM321Sy3G8FIG8Ec+Lac=;
	b=oetLH3Zydp+iT7yxUMOheKu5WVYKZSP+UuIOMp4sItNPaaJgpDXbJH17gQGZSbBGG0Dt
	 0+S+UJ7nI2dbwG6DHjmA6SGILJyrCgzD9Del4DbBI5wDxoA87rerRgf2h8FkmbwYOhcI/
	 /z/LACP+bBHUQq0JRyMBMxgW3RIUBUKt2/IlZoCtgTpy0sgqfPf4TGSA4Wyla3xMhSUxs
	 N86lab8kzFMim4ebvINsHHGrap5pUbLpx49+iGYT7+XazU3EpUJsrVfvRzQzb+LRmwypz
	 rzrJiCwQVVWbD7Di4vX4gufm0u8JQV0+YBtYW+yGz/rGjWfVLpdjVZSmyZRj3C5ssNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LNo+sbjy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8124606A32D;
	Fri, 18 Dec 2026 18:12:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LNo+sbjy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C7781F000DA;
	Fri, 18 Dec 2026 18:12:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797617542;
	bh=enThGXEzLczGeknuzq7uH1vYM321Sy3G8FIG8Ec+Lac=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=LNo+sbjyK3Gv42esA/pnDm8Y7H9fgmIBXAHmdLLw989G3p986TxQMPERfdttc/46C
	 xumkCyZQ+nQpPcwfj2ddbQEJOo31TF4Eo/FuTkhoHnfF9F7ryTdkqRQJB+iu5M4Kyc
	 qp91syaPjlKCU1rtqDYmVvcfR2ncSKuidbHd5J7ZiLL9NyzqPnpsL4fdN3mGOhZ2/b
	 7uDTSeMsjjU1ygcblc46nAyf1i0EONiUPXXrwyPk/RNKTV7KbHKGz9t1eMwvCi2unu
	 Gs+3sIX5trsVmRlPwIDJspR+fQo8Hpr6nijLBKl7oV7tMuVgZnRqnLuy9BGUuOXBo6
	 QJ4RTqkuu+OVA==
Date: Fri, 18 Dec 2026 18:12:17 +0000
From: Conor Dooley <conor@kernel.org>
To: pengshun2007@gmail.com
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, Yixun Lan <dlan@kernel.org>,
	Vincent Mailhol <mailhol@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Troy Mitchell <troy.mitchell@linux.spacemit.com>,
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	linux-can@vger.kernel.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
	spacemit@lists.linux.dev, Liu Changjie <liucj1228@outlook.com>
Subject: Re: [PATCH 1/2] dt-bindings: can: flexcan: Document the SpacemiT K3
 controller
Message-ID: <20261218-thrift-crazily-540c2c85d330@spud>
References: <20261219-k3-flexcan-v1-0-420f5025a676@gmail.com>
 <20261219-k3-flexcan-v1-1-420f5025a676@gmail.com>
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
	protocol="application/pgp-signature"; boundary="nwWO7qKpzTvQkEAh"
Content-Disposition: inline
In-Reply-To: <20261219-k3-flexcan-v1-1-420f5025a676@gmail.com>

--nwWO7qKpzTvQkEAh
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--nwWO7qKpzTvQkEAh
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCayV3gAAKCRB4tDGHoIJi
0p1kAQDabmehfK8cYtWdgk/hGL2w9xpNmlB7lT1xlQ6okjDm6wEAueny9QVKmZB3
GbZx3rWYJySBOBtKtzA6Ak+7m4DcMAA=
=j6Y5
-----END PGP SIGNATURE-----

--nwWO7qKpzTvQkEAh--

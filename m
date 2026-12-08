Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796688952;
	b=37532cGNLkri4yB1tTZPibyORJb/Ro+BFp6yaViSA8Ouxq3Dhzs+0gq/OWLSU78oJSd1
	 wsojPrFvbis1tsgeKpJCePNQiMK0EduvHMhXm7OVIf17oP+43oZZiIy8B4EI1FeBTx5aE
	 oJSG1lur+mdh/rRso+CaE1n11+GsrwUdHGwAgX91mYfDnamt7rWgSInoRhI+K7DrEe4vF
	 Mn7QAo0w5Gmi0LVqcrRMiuEMtS5AT2veQ3IoK9sLMAYDg3UsaMHmshKE+4I8GFoMbDhjL
	 l4YI18sPNz/SVGvB66lNpvr+N5/54nHw2t9RXqTsgAhgT9EJbFpMHAmx0ePJlQP5+Qg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796688952;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=GwyUWw0cNZmxzUd9ECN1zUKAnZyRWv/Udqd5ThET8Y0=;
	b=J2k2sX8PmXwxaqlIPHqmYE6kLuo2gWsXESjKUjHlCjv/3CwQvWB/NzStCjgUaHwKxDZT
	 u6Xw4PgzhewGsgk9U57OjSDzM+nir9pM9QKAZqe3irx4bx3tQkoyhcs0zZiXKWvjNbWtx
	 DXr+CUNBa/PrFjRXi4z+6CxaLs1xs7JIM4nf4pzQRQ4ZUXvbF+zUEm3T8M1CpyYgo1+nv
	 CfaEo/339vGU0b2LeYVCrFyB8GwL4Ty3kU5Aye1y1MstNWs6WfbXunUm7zM9s0+m7678c
	 w0FFI8P/YyLw4/3TilR/ivU55yAbVYzZ5E4/tNDj04VKahdpJSKfl0LzTmjF8dEZXSA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=c1iQUfED;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECAF1606A31D
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 00:15:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECAF1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=c1iQUfED
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 5023320077B;
	Tue, 08 Dec 2026 01:15:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796688944;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=GwyUWw0cNZmxzUd9ECN1zUKAnZyRWv/Udqd5ThET8Y0=;
	b=c1iQUfEDxqX8hlcHTtXIClYAgOL0asYMYvtJrw8px5j5vrtj52PM05sOkb2nWtgYDEKt5h
	IwBFi6BfMVmb73AIc6rc72JVi+IVXghXhdMTpGqwYDE3qq7Qrd6whCHyJTDypr3JdVUq+3
	fqi9W6ils3bdsyIRCt87lxrq1Cbe8MQqwg8XPApeNzt+Nb6F8884E3W60Im5UcenOqPTQp
	MEq5gRrRRSxZPEbItcMAcYwurWyfQJcYVD1zKq0gY/4lbYTg5CRokF1Trd8Zpdgwe6qGj0
	4RR2ErFRCTR7Ksvg45bafrdmm38ucaZnUYHYuw3mCPkCGanMy9EqAni/dbgvfw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796688944;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=GwyUWw0cNZmxzUd9ECN1zUKAnZyRWv/Udqd5ThET8Y0=;
	b=Itt+8jSN5ZKkD2t6oxcKS1xegn2wft+EX31sP6lM5rnosjM6t0StlSLz/QwGtmUzwPiCtx
	VuhvBqbG/tjz560yNMp0fo3YY5MQ8Zb87pXo3piNB7qfWtt1yhb1xA4dtbxHK8hNbeGqlc
	KjZJ3KFqCNJZwy7VnVk3a45WNUWj/380jpJfcI3GX8vMtNcuCeI5zpI/YfvL8p/3Xwkbt1
	udE7kpQfKRL1Ieu19NoqX+XuRG2cE63dC5dmiZ3kn0d0BEUVm/pC9sDMEQh4UQHxKkYzju
	Ufa9pkBuZuUGHKkS5/c83PrJRfMdXRs/uRli6zSq9psb1sXU9iJCXp8HdHJxCg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796688944; a=rsa-sha256;
	cv=none;
	b=A77HKMxD9YzrHQEKBPzjRtVLHwsHf/YdCHh8W2drowOrgN0DM5UeC6OGPvfFhpMx355ebb
	o15PpFl06Lp84Zqe6fTKpPuOhRh1LT7GQ41OlotaAPCmwcQKZM/uOAO26Yv7VRKtHak7GU
	6a7NkuLWeFhvyc+KRx5q8IpqyYT9jGmpZWkQJnAPNmIAMSOhCAdOn/s1fcq3BahN3qftam
	APmtKTsmRWx/8fcd5NB5iLfyHgrvmuoZyZp29XoYEaaThneS9Dnv8Dc9qtDAmkkhE0HGek
	I7/a0solfwu5nz9/L3Z+bmmASWKzAngUjOd0wThXAiT9QnWzOJM0m9F0inB+2w==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
Date: Tue, 8 Dec 2026 01:15:44 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: sashiko-bot@kernel.org
Cc: linux-can@vger.kernel.org, Oliver Hartkopp <socketcan@hartkopp.net>, 
	Vincent Mailhol <mailhol@kernel.org>, Oleksij Rempel <o.rempel@pengutronix.de>
Subject: Re: [PATCH can-next 6/7] can: gs_usb:
 gs_usb_host_frame_header_valid(): drop invalid CAN error frames
Message-ID: <20261208-big-boisterous-mayfly-e0727c-mkl@pengutronix.de>
References: <20261207-b4-gs_usb-fixes-part2-v1-0-d416d3ab50d2@pengutronix.de>
 <20261207-b4-gs_usb-fixes-part2-v1-6-d416d3ab50d2@pengutronix.de>
 <sashiko-outbox-255387@kernel.org>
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
	protocol="application/pgp-signature"; boundary="cokz6nft5yimxf24"
Content-Disposition: inline
In-Reply-To: <sashiko-outbox-255387@kernel.org>


--cokz6nft5yimxf24
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH can-next 6/7] can: gs_usb:
 gs_usb_host_frame_header_valid(): drop invalid CAN error frames
MIME-Version: 1.0

On 07.12.2026 23:31:05, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Low] can: gs_usb: unused data_length parameter left in
>   gs_update_state()
> - [Low] can: gs_usb: typo exptect_can_dlc in netdev_err() log message

Will fix.

pw-bot: cr

regards,
Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--cokz6nft5yimxf24
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaxdMLQAKCRDMOmT6rpmt
0qKsAP9tkw6qWUmwdodrqoIgMFXAB1curzaz4e83Ft/DLLOFowEAiDfMth5S/ozt
is3X1a1CLgVvsyLGScmrw1ML8itgvwg=
=Th2Q
-----END PGP SIGNATURE-----

--cokz6nft5yimxf24--

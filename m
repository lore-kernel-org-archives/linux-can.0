Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796805799;
	b=qAMREKeQ5CeVsAI1tHtnHmXz6iR7unqVTBr7vAEFnNfpo68I1rcTIM6Vf4sgcpnz3oqO
	 7wdeQT0TqxGcOihZGMHZpABwtgWzYX0A3V5UWxQgMuW0eADRYgght38Vp5BNHoLZNPaho
	 I7xaf3f1Fbuagze1zSG0ZhLXEy8VkyYEDLG2D/Mc3z82AEBJNg4EE8U8GgB6JKcrdbaue
	 iUwfgKv3C3tEIu+kRLJQ294OL0bNEuoIfNt2f7qtPUWwU1FK4o6pDTN3CzhYJ+xuGkOd1
	 nxOpaLFyBixyN4FBLVxaG+7ptkPeAd/RseAMHBOrJ3iJDiyFVsp6rkpUmjOH72MjuJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805799;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=sjFH7g/lLbSNJs0YpCTyknZaiYfIHZjskgnTBGO50Vg=;
	b=O/mPE+243LsV7f/I7M2AQ8Q2qez/GDErAbCUNwH9LQXgbxp2owLweJP/3ZQNO/MwGz9x
	 0sMJTvk698pb9oS03gOgg51yPjW3pA8V+G65Gks7x+iYM2ipFoZd20c1XRjp8FjAUHBII
	 88k1/BHGYXmFe6gaQc4+iR2YlF1b7Ds/WRKlH+rk6oQ0XzYmLTLfFIo4SvfcZiXJadEiG
	 uuActV7vdEGH7wokZsRp1t8Q0PoUfWaa6ODbltmo6dTeMSC/6gn+G73JFeVrWt1otDLPU
	 5pEQUsvSzVEoGX5O9KFKfHcGKKrZV0kCV7+f5H5F1PVo/egCv4Kxy6R0+GUvfliAhEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=fP5hg87r;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A01D606A31D;
	Wed,  9 Dec 2026 08:43:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A01D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=fP5hg87r
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id AEE262021D5;
	Wed, 09 Dec 2026 09:43:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796805795;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=sjFH7g/lLbSNJs0YpCTyknZaiYfIHZjskgnTBGO50Vg=;
	b=fP5hg87rKLoSQeWTmSIHyj35LL0euTnsDwnbkc+7sWVe69zxodAjY86OsD/PV/v3AiIB4K
	IKaSjrpvX3awVi0D1rdgr6zjWAB155jiX5lTXZERUMqO+eZTH7fgb49UrhlxH/DWyAX5oC
	28mmcZSlv//PsEyJwnSrnzndbjHtUlhxD2DkQ0NoBRQtgFH8F2p/Qnx3eJMRN69lJj/NkJ
	08viWgxvWR1OlAeT1EwbV9oQRU1R5euD1pfmBqg7wiGHtuo57ZM9Ox+R/1cnAhxcncimyG
	nDB+iJgki3DCN0v+klKYdlYyUxVrI88WndWkRY6mXC+Z1rAnWkVbJxbVksA+xw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796805795;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=sjFH7g/lLbSNJs0YpCTyknZaiYfIHZjskgnTBGO50Vg=;
	b=KiyBZpW8aTfEBGx4fl5P+KHbRXEG3a0C7C2BStRTY9tizY6sE2aJYrW1zngi5FYEQsQzNI
	ppNLZK+XVy9xbCqcu9DErm81p3H/suD5uznXjI6tlHvNqw803S8aLgcuOhvJZyzkath+QV
	mBKWRP6FUXN7Udi1k/+rPMs8eOrEmuxb2bITiv/XxN2O9oGBghyPHLFp5CexKOfTU7fF6E
	R5Bdd8YtEIOJiPnNeLVayLjz3FOI06gIr0YMubw48uCAx6UYSyfLGQ+zXsZVvnOMOzKX4Y
	utdZn+rRpMyIWDTK6Qmsr55hqyRBoZ0bU07LaJnLbbM2OOMQFonw6Ma4frDJMA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796805795; a=rsa-sha256;
	cv=none;
	b=gyRH3LBFfF2hSzJfxWI8DiKf7euoMK1IQtx+p2eHvCeYRL4sXIYleM7gJFJic+wpvlb0uT
	umB558mnTTaLBKSIsSBhikKf3sO8gHA9VR0KEwDD433lktJLEd0S0kd4q+G6NtfgudNHAl
	t+GQTYdWbSDb34oxMPFfKTXccmM9EfHZpM+BrKX4RwMxXMYF45H2g88NEWiz58FVBDpWTO
	NoumcNjx05rVV+A0hYQxO45uemol3OdHP4tzkcYNDIH/7MnR/qtCKZmRDwQMO4e0UoTbt2
	lzgdWotGxy5pq4CLkMBRyyY4HBbsiBndR2F7Klm94WpJE0Z3ly2L5TrtUVGaiQ==
Date: Wed, 9 Dec 2026 09:43:15 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org, 
	linux-can@vger.kernel.org, mailhol@kernel.org, kernel@pengutronix.de, 
	linux-kselftest@vger.kernel.orgd, fmaurer@redhat.com, o.rempel@pengutronix.de
Subject: Re: [PATCH net-next 2/9] selftests: can: add J1939 test helper
 header and library
Message-ID: <20261209-easygoing-pig-of-performance-7e1479-mkl@pengutronix.de>
References: <20261207190025.3268261-3-mkl@pengutronix.de>
 <179680563498.3144.3916092785660013665@kernel.org>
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
	protocol="application/pgp-signature"; boundary="semkhpks3ptkn6bl"
Content-Disposition: inline
In-Reply-To: <179680563498.3144.3916092785660013665@kernel.org>


--semkhpks3ptkn6bl
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH net-next 2/9] selftests: can: add J1939 test helper
 header and library
MIME-Version: 1.0

On 09.12.2026 08:40:34, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0

Will fix.

pw-bot: cr

Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--semkhpks3ptkn6bl
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaxkUnwAKCRDMOmT6rpmt
0qpVAQDMiloM+S8wWWvu6DQR1/GCaSRHta0gfE7g+3i+jtC4XgEAlBCaEtD6tj32
fLfeJtBuOVNIhtORk6s8ojlKD4yN7Qk=
=ON4E
-----END PGP SIGNATURE-----

--semkhpks3ptkn6bl--

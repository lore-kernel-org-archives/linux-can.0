Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796662889;
	b=n4SWB3lh7HO9DurcALcqWhi9SmYkwbiW4ejK4uvF1H9C5GCG4eo2iGDT1QFTvU6xc7/d
	 /qgEG0nGewdRPeVEZFi1nXsQkr/T/Hmg9wks8K5PNqgYG1OR7ulBgp8qUD89cMj6dn/xt
	 NttKBBInH4cSC7OhxxCM5B4CeTaFjl5upKPfyXBLTFGLfjIU0kGmyonR2WAiMWbN+U4eX
	 b+Y5vOG6GfW3mz6jQcCM0b+COwD643LM5kVgppy8lareaTlHJnyNdHjyo3Zjhb3ZoFiX8
	 YXRiWMvRdmHqck+wYcOamSF+gln7d27shPttjzO6Km1+RLKtFhHAm08jChPxMTzblgg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662889;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=IxJfdTujnRfswl7WtAmgOUY/Lx4rqewFwRSXR0jgMA0=;
	b=g2PmFBSoS7mlS/ms1ktqOXUpjONk5IAywnAYOwNTTBLxZ3Wxj5RmB0821Hs444giUBII
	 Ooib0D/d1XGY2q9v5s0Y1/WkwSpfNTrkSr20/9+IQdq4zZV4GPV9B9h2XqU17ACc4f8OA
	 tNOD5x4ztwRJIOHf/Fks+RdMAeMs6NjeQnxGK/KqJes6b+i73VfAqFETpuSoxk3aAOUc8
	 zWWB4aS6Gy1v4v3323vagEIPH/zh1GEpKkZPfh6Q2Jf/z0x87WXwWXZs+qnN+qy6j0eWc
	 XdNTK/1ZcQGK2LAJ9aNSoZ02owRRSu0T+G+pvPzZsdyjUXSJe/ApsuThsR/8MYm8XnQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="f2vo41/+";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 292C9606A31D;
	Mon,  7 Dec 2026 17:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 292C9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=f2vo41/+
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 05DDC2017DC;
	Mon, 07 Dec 2026 18:01:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796662880;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=IxJfdTujnRfswl7WtAmgOUY/Lx4rqewFwRSXR0jgMA0=;
	b=f2vo41/+gQStLWzkBgvn50ahJLvJOz2s3f7D7x7RLqLCJIRfOcHnQJcAxq6wtN0FOdvHrJ
	7JNSJ6fI3yljLw9rgIDChgQNOBiNdK7U3j5SpLdndjrMgKi8OnC5vWUUb9xzUFaaJARBwf
	HmZvKx90YkhGkgUql7nwVb3ToeTSNxeKzudPLN84bkDC8Oq4mKuY8IxyY/hL4qav+GsXCL
	GuDGTv2JGplo1Y6VDOe+HIwPlMPoy79ZqRyrwMdevgEmMEW7nBDcRqqALILcp+AewB1p/u
	XVMYZ4JO1DH5x8c4zPjs0sMLuMPqqkpKU/hwFkLvdJDkak4RjcPvHTYyy2q/6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796662880;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=IxJfdTujnRfswl7WtAmgOUY/Lx4rqewFwRSXR0jgMA0=;
	b=THDoiaY71JxGoZkrJ4PbM6J8UXyGnXAEUpe91W9XFFwfxuqoegPA9vcyOaSi+UPJDU5hiu
	VFyf+bKzdvp5bR+Ppk0EUgb+Z+8EBLkq4kwjDsb68debINoHOwFcKYANml2LAt/+a83dEt
	OqVJ2aX6mxo80k3/B0MnmJmvpmC2p0nzh+wyPeR+vVCnYSHI9dv2gwiXoeYrziPE9FggJy
	e0QRvKIAEhlRmTRbyEdWl5R9JRGn1viJyOvod5WJjEhGNIsP/xShlmgCZDkmOC17IWPO5l
	FfY22VwFdSv1qGnjKmIU+jQppEjtww/plReCSPjzyWs2Sj4qbLlTgyFyO/xWTg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796662880; a=rsa-sha256;
	cv=none;
	b=ZQKH4EAW2QFPmL9ZdnQVP0OHqLlo7xTH4VCWntDM2Uspme12uAQRvkznT8qalOsgQs6mic
	yDcQgwdTeUwCGdqJhXu9POoFIxVZ5GsnCMnRI3j1jPt4ga0Wn/hB70UIfWXZwQlvDB9Pic
	FW0GxOltpSTbyrfd0Hi0R+zOFn/L2qAXUx3aMbwuqLmhWGI3SB3y+Bo7w7O0wtxoV2ZwXi
	ga2gBeRJ30wYbnJeQoDCqgjc9luFpSw6CDzg2+xAPZqGH3Y/r/6FpbGkBunCWT+zC9CZ5d
	Q0+Nz78XbU1hRA7pAUX/7p+UadJ2VMQomwpyH8vwPlmgzlpjYMwjUyhAzgJa3A==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
Date: Mon, 7 Dec 2026 18:01:19 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: =?utf-8?B?U3TDqXBoYW5l?= Grosjean via B4 Relay <devnull+s.grosjean.peak-system.fr@kernel.org>
Cc: Vincent Mailhol <mailhol@kernel.org>, 
	PEAK-System Linux support <socketcan@peak-system.fr>, Oliver Hartkopp <socketcan@hartkopp.net>, 
	Andri Yngvason <andri.yngvason@marel.com>, Wolfgang Grandegger <wg@grandegger.com>, 
	linux-can@vger.kernel.org, linux-kernel@vger.kernel.org, 
	=?utf-8?B?U3TDqXBoYW5l?= Grosjean <s.grosjean@peak-system.fr>
Subject: Re: [PATCH] can: peak_usb: ignore the records of a channel that is
 not started
Message-ID: <20261207-innocent-tuatara-of-fury-873439-mkl@pengutronix.de>
References: <20261207-peak_usb_not_started-v1-1-ba95ea384ee9@peak-system.fr>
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
	protocol="application/pgp-signature"; boundary="26ov3swhbuwyjs6g"
Content-Disposition: inline
In-Reply-To: <20261207-peak_usb_not_started-v1-1-ba95ea384ee9@peak-system.fr>


--26ov3swhbuwyjs6g
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH] can: peak_usb: ignore the records of a channel that is
 not started
MIME-Version: 1.0

Hey St=C3=A9phane,

On 07.12.2026 16:51:56, St=C3=A9phane Grosjean via B4 Relay wrote:
> From: St=C3=A9phane Grosjean <s.grosjean@peak-system.fr>
>
> The PCAN-USB Pro and PCAN-USB FD decoders only check that the channel a
> record is for has a device. They still handle the records of a channel
> that is set up but not started:
>
> - since commit fb9ef2260256 ("can: peak_usb: register the netdevs only
>   once all channels are set up"), all the channels of an interface are
>   set up before any netdev is registered. Once the first netdev is
>   registered and opened, its RX URBs may carry a record for a sibling
>   whose register_candev() is still running: the decoder then changes the
>   state and the statistics of that netdev, or calls can_bus_off() on it,
>   while it is being registered;

can you prepare, just in case a v10 of your series, where you squash
this fix into the problematic patch?

Note, I've updated the patch description of: "can: peak_usb: reject
records for unset channels in PCAN-USB Pro", see:

| https://lore.kernel.org/all/20261206173931.2992820-17-mkl@pengutronix.de/

Please also include this fix in your series.

| https://lore.kernel.org/all/20261206173931.2992820-11-mkl@pengutronix.de/

regards,
Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--26ov3swhbuwyjs6g
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCaxbmXQAKCRDMOmT6rpmt
0la9AQCYEMLkS+fWBAUW98tsFl6pIA9N0BefxAfze+caswPF8AEA8E63nnNv6agu
qe0uYbgB/djEF145xnZVvp4Jvrj75Qg=
=Wj7z
-----END PGP SIGNATURE-----

--26ov3swhbuwyjs6g--

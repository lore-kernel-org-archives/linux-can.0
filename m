Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797240238;
	b=DScLSbH71Aog5kP3oMUptAO2PCD2AuTxhWAfOEY2Ndul00vjnxPs6jQtiDUWC0YGHlKR
	 0LwCfG95j+GmP/gjWidMIwgNa6c3ouO5bvHVrvWcRBzh5q/4EjEwURxV8TIxq++2px9pG
	 FHUsueRX/OI29Z6ajaxyiNaiQA6sWBF8HFeYoOxZPwxJAfJmUoHiH1Q5AlBjzJsar4Aaq
	 7uO96kwFMmRI6SvOjvL8maEMF/OKS1in2ONjxOvKXlvI22YA4IXJZY66dJYoWaeaBX1uJ
	 jOn74/0PeGAQvHE+UstAHjx2sFg/lyRhyE0gkWI8/KHfGt9VyYdoK3a9IDgO1jUKBfQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240238;
	h=DMARC-Filter:Received:DKIM-Signature:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=4h/AaQbCROXFu7gCa9+dYDCcjbgEEUyBksmHQYp0ZE0=;
	b=nzuwCY5QBYO/h9hy9h0pYxHK10BX7enItAiPkTeDhu1b5a9RO1gVUQV/W4Mzq5hd8SBw
	 Mu9wT/lV0PRtE6Dp2PqgeZwyOLLd/nA5cZ/kQ3Z+ZeFkH5SXfjg7XQVDFSYQskI3HGsSG
	 cG2XBL/CJ+k7oYHSufFPZDrnwJ0ir3R5RG0422uH5nqxVU2rZeWv3mTJGiWZrm1rSX0Mt
	 7fN53ckvn/EpfGKZDQIbrc4Swy7FTsOQ9MLgGHkSmbpvz10PlT527/6+Sph/rbZV6dUHI
	 p/dANdqBWIlZ6H3A+WBMfmvsrxu3F26NL9hUU71Sg1bIzc2uribPJSMfn8Lhqz6H0Kg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=N6AGbMne;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65C20606A31D;
	Mon, 14 Dec 2026 09:23:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65C20606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=N6AGbMne
Received: from pengutronix.de (ptz.office.stw.pengutronix.de [IPv6:2a0a:edc0:0:900:1d::77])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id BE730201ACE;
	Mon, 14 Dec 2026 10:23:54 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797240234;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=4h/AaQbCROXFu7gCa9+dYDCcjbgEEUyBksmHQYp0ZE0=;
	b=N6AGbMneQ/uf6XQrg4vwvSPkRmNwOqw2hlqwp68OwFACXiiGgPRXYh+Y19yYmAPV7e2Qw6
	0GJqT0rpedfVInCrjKESLxVFXFYQp1rbVH766WEa3IdfGALIJ74LnOVpTt24tvNMfbV10K
	ZcGqU0tRsQNbCswtAJjIvGmKX6xXrnTe19tSQO7+xpSbtdNlx2304BTy5myA/OTlTPTbQp
	XEjVCg+TnN4JTp8VSJSMO2b5ib0JMqRsvZPwiIl538i16x0NzMyINW51NftqU/anjpNA3a
	JT1nhM4TtqNeX+chksHJqF6JgF9D3yOj/ZaA8vQjtmRwRGOV4NECR7ECsP4Q+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797240234;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=4h/AaQbCROXFu7gCa9+dYDCcjbgEEUyBksmHQYp0ZE0=;
	b=A+/lfbhVRPVw7StSO5gtMUpUwAKPHiOVYgK+nApJqndkxXwZKBqcHlPPKYnlyAvxDnOeMG
	RuJVZPQT06RfI+4y54ra0vKsvtI5zRr89Qkv3QEtNWR3cqAvUxHpoKAHyCP65nSObdFGSY
	e+E6ek071Hkym5payDqM1DcVPtbyfF2XQrVnlvWZyBSyOf8DSRhS9iCx0U8f2T0sUV62P6
	2AwVetnL0RnJBp5SeZuMNVoaC3jrgcWLUmylTtWzUivtTphV+gjLPApWwmv3Q24gTPzpQm
	h0I8o23zo+jhAk/Bd7wi2t/gn8W+fQiV+yJGj9Pkvpm7U51hodYioEoE1j+O4Q==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797240234; a=rsa-sha256;
	cv=none;
	b=cUlxJjqSEbj8zJGkaWmXjjgDav1TTeyi/MesGUA9EqzQfhpIKL1FS41vwAjSrpen6zzVtk
	Z8KVkWp4iYhPbeREhmejFJ/FPMMuONXbapcIF2hx4S04IJBUv3qciO1nMtYJ738fHM/tvG
	5R4HAFzLkvzIHFG2Cl7GlBWrPMVGvcVO3uExvfi0Hz3o1GsJFZqUpSmE2s0mA+wqkxvp3z
	GWVk2msQ+GyiqmANjcUU8TL3upssmtCKwj+FHDnypf2Ft9qz5SSo/za/Dnnoamsk/vx/PI
	e9QvEwp3veLKi4sMDyp/45LfcVkx0nj/OC122r9ekBIUg1o7Ba7l74FSMrGqEg==
Date: Mon, 14 Dec 2026 10:23:54 +0100
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev-bot+sashiko@kernel.org
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org, 
	linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net, 
	kernel@pengutronix.de
Subject: Re: [PATCH net-next 07/15] can: gs_usb:
 gs_usb_host_frame_header_valid(): drop invalid CAN error frames
Message-ID: <20261214-pearl-urchin-of-enterprise-49eb60-mkl@pengutronix.de>
References: <20261211164003.4117333-8-mkl@pengutronix.de>
 <179709380574.3148.15025937306719011413@kernel.org>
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
	protocol="application/pgp-signature"; boundary="hks62ynb7mmkmjxo"
Content-Disposition: inline
In-Reply-To: <179709380574.3148.15025937306719011413@kernel.org>


--hks62ynb7mmkmjxo
Content-Type: text/plain; protected-headers=v1; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH net-next 07/15] can: gs_usb:
 gs_usb_host_frame_header_valid(): drop invalid CAN error frames
MIME-Version: 1.0

On 12.12.2026 16:43:25, netdev-bot+sashiko@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue(s) to consider.
>
> Critical: 0 =C2=B7 High: 0 =C2=B7 Medium: 1 =C2=B7 Low: 0
>
> If you believe none of the issues are legitimate, please reply to each
> issue of Medium severity or higher and explain why the AI is wrong.
> If any of them are legitimate and you plan to respin, please let patchwork
> know by including "pw-bot: cr" as a separate line at the end of your reply
> (one such reply per series is enough).
>
> - [Medium] In drivers/net/can/usb/gs_usb.c,
>   gs_usb_host_frame_header_valid() now rejects every RX error frame=E2=80=
=A6


Will fix that.

pr-bot: cr

Marc

--=20
Pengutronix e.K.                 | Marc Kleine-Budde          |
Embedded Linux                   | https://www.pengutronix.de |
Vertretung N=C3=BCrnberg              | Phone: +49-5121-206917-129 |
Amtsgericht Hildesheim, HRA 2686 | Fax:   +49-5121-206917-9   |

--hks62ynb7mmkmjxo
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSl+MghEFFAdY3pYJLMOmT6rpmt0gUCax+1qAAKCRDMOmT6rpmt
0qknAP9Vccz+MDi8hput6UHltyKEumf2oI4Yv2Axql8RcyhwHQEA4ivcSJ81dnjg
9L53f1gFzgV+PNnvjkozIIgju35KyAY=
=9DuI
-----END PGP SIGNATURE-----

--hks62ynb7mmkmjxo--

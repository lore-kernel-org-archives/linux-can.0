Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796024673;
	b=4WYKJLLxGZuI/4CFkAqteo3ifRGxtLCdrSD61pGSOWQUPeSZ/nsooVMw+QNlM92VjfDB
	 h2C0Vg1NH6sg4abviop0gNk/rRIw8DmVd06zvKY8lsShS8yYvLhcMGjeNeWU5Kc5EyMhQ
	 3/NOZP7Nq1NjOCYt0XR0jJQKmVDZHOGBDy05nBJqyyzJ+cx0QW4oamNeMHOpjPtw8Jix6
	 T+UFv8x90b0B2e6MTlpTDysW0kUZ/2auUgNOuYRyTqhvj963s3jubSREl9HvAKr/WwYgG
	 nkYj25t+hzNb5Pj6Y6C69XSAHFLo5hhIxCMG5e9CbeGlsThEBzDCf3q1u8h5GhYaftQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796024673;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=3WZGMFyvbK86UWk46wtHFuIlo675NXH1+9OnW3bop1Q=;
	b=C9dLaG//zZZWhRXdDW7korvPIMD38487Ail/x/BPiDAP+l73YXCOC5AxKvAOHJfyxgve
	 B7ts+ZuFDRTrVwBWBlxxruYHEvFv8JQEFQz9O1sml7uBSeVLIREsYiXWODMUe97hj5Tzp
	 GQOKoZ57YNjJlxE0NIjww++gTpECIAHjirM2WwMPaD2WE3M0kYO2JlspAgD/gNs5bxu/7
	 UsRHs2pYN5AOmMHBcRJ4baBQKNCQ+NtqaQqP0aTuMPz4jGz9y9f8lO38iNf3tGiLuEKej
	 54XGq0GC21WwMYtMHsy3bAEwQXdRBzyScwt6Q2D1at7SYvu7nJmYMOUFrbzFHBr/NQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FkWHoXO+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 839B7606A31C
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 07:44:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FkWHoXO+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C61241F00929;
	Mon, 30 Nov 2026 07:44:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796024673;
	bh=3WZGMFyvbK86UWk46wtHFuIlo675NXH1+9OnW3bop1Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=FkWHoXO+JjE2zZCmz48KGVYqz2bntNutWWV20Py4DD7Dodz48aLjrEk1Gdx+XViDE
	 oIWNFZaVoXm15K+HgcxV8v2qF3mKJ8/AJzYLf+TvIiIR7/yLy3KKutzf8W3+3Lrxqo
	 +kKM1PwnpBcBfSrqVBol+w82gtL19IF8N413dkEmX0uDqFjjUF9P9vUFvrPak4hWJc
	 IzlEkIYIHipMXE9b/7aTqmoGd0A0KprmF5clGS2VAmmhXm+y3NVc2LwyTi8mz0ijQx
	 nWu4dbcsqYPcuGOJurJ8IJ2YzESANkRqgEqtIMwsjtU7y62L1CQs7H+RWo/e3ZT9Cs
	 +ttKCPo0ah+cA==
Message-ID: <sashiko-outbox-240615@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can-next v11 6/9] can: gs_usb: add support for context
 analysis
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261130-gs_usb-fixes-v11-6-3f052bb620d4@pengutronix.de>
References: <20261130-gs_usb-fixes-v11-0-3f052bb620d4@pengutronix.de>
 <20261130-gs_usb-fixes-v11-6-3f052bb620d4@pengutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 30 Nov 2026 07:44:32 +0000
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] can: gs_usb: commit message claims nonexistent
  gs_usb_timestamp_read() changes
--

commit 202e55027a4cbf04f3893b2a2ed84b541f0f2443
Author: Marc Kleine-Budde <mkl@pengutronix.de>

can: gs_usb: add support for context analysis

This commit enables context analysis for gs_usb.o and annotates
struct gs_usb::tc_snapshot with __guarded_by(&tc_lock).

> Tag the hardware timestamp counter infrastructure in struct gs_usb as
> guarded by the tc_lock. Fix the existing annotation for
> gs_usb_timestamp_read(), add context analysis annotation regarding the
> tc_lock to the low level timestamp reading functions.

[Severity: Low]
Does the commit message still describe changes that were moved into the
preceding patch in this series?

The __must_hold(&dev->tc_lock) annotation on gs_usb_timestamp_read() was
already removed in commit "can: gs_usb: fix hardware timestamp state for
mixed channels", and this patch only enables CONTEXT_ANALYSIS_gs_usb.o
and annotates struct gs_usb::tc_snapshot without modifying
gs_usb_timestamp_read() or the low-level timestamp reading functions.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261130-gs_usb-fix=
es-v11-0-3f052bb620d4@pengutronix.de?part=3D6

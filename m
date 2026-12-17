Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550238;
	b=whlb7IltQAMPJDHrxkufAXHxkjOmYPLxqHlrnmgPttZLiRuyYplttAP8VW/sfb26fust
	 ukNCBaDmQ8nwDOQjO0LqbDdbxlOWMEDyRH97+4mw129LCi6TShhKewlGMHb1Zfusl4wMY
	 EIo4kM54V3Kh3MbQxuu/1l/kgU7JGIyFUoX7mbeVfpgXwtFvHUoqt2piw6Qpt+SZQSxMS
	 Rrx/UKqPKrHrliK8HkmDzS+y85zMD7G3UA2ZTiH/880SQal6VwObz92Y9cNkcQFHwhspV
	 iDFTUnaNTsRBsNeeDo5ODwV4SOMIDftdYJot0F7jMEZTHD+RC4c2K9I7RdiEThEZlWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550238;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=JA0Us+1nHujEH63fpunN0448brGLNncWBUD8EJIvRZ0=;
	b=N+LyNmMYGWZrm+6s4zMimoly8rHQFuUcnp8K0NP+ZT5n8CPVVaZMumM8ADsOdFH7s+bL
	 zhIbxTuW6aVArWYjsCOnle+6bQ1zfudtRhoRDIRwnbMvx0irzaV2qIc68yyZQV0sXTqZw
	 P0tLZ8cyEx0UYcRR9ZV6sO+nnVg/9zIV86Hsbj1f3bN8pKFhmxJXm6u1VZJoqffgeuXlW
	 xpLugn3wvFf8IaABjQofawJFzJ71StdgCc/bNIUCWnO3zo9x7SmCS2EC0TYhoZ2dhAtb/
	 L/pQ//GFHKH2atqtUnDA6XPpQeMmPU9AmsViZCXSGxM96i4Sll1OZeNBMsqFTwYWMyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CjNlof7u;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB82E606A31D;
	Thu, 17 Dec 2026 23:30:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CjNlof7u
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DBB01F000D9;
	Thu, 17 Dec 2026 23:30:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797550238;
	bh=JA0Us+1nHujEH63fpunN0448brGLNncWBUD8EJIvRZ0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CjNlof7u2aYZFJ5l1xKURtR/4ADPdMmY8AQRtCquUk8dhyYo0AixV8nfY6N3jXFgd
	 mTHdIagAXI06/mhMbLrB7g9VdjNUIGIa8azOqRq3tCsVcbzgdtU7ramDiI23wF/P17
	 p1lFpTPdy9/oeE/tKDU2kbGenUxLne8JJDrH8yul2498y7dUyxJnziNOO+00UceSdh
	 X0J7vcQJHKQOc31WntoGp9oA1ohJEAzoD0vPxXbZr2zqJ55+3YFppUJBayPrIYTbF9
	 sUoCXlfyywsxd46p8tclO14b908uH4tEKiw3SfUL/SfnAkfOV8skYgH3VE7RdGRb8e
	 sJxFt+Mv/9C2g==
Message-ID: <sashiko-outbox-276386@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 2/2] can: m_can: add ti,am62-mcan compatible with
 out-of-band wakeup support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kendall Willis" <k-willis@ti.com>
Cc: linux-can@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, "Marc
 Kleine-Budde" <mkl@pengutronix.de>, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261217-temp-v10-2-383d4f46339f@ti.com>
References: <20261217-temp-v10-0-383d4f46339f@ti.com>
 <20261217-temp-v10-2-383d4f46339f@ti.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 23:30:37 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] can: m_can: out-of-band wakeup set without selecting wakeup
  pinctrl
--

commit c2c5d4a4db7f472fd7ffd98c4947d5cc163226d0
Author: Kendall Willis <k-willis@ti.com>

can: m_can: add ti,am62-mcan compatible with out-of-band wakeup support

This commit adds the ti,am62-mcan compatible with match data indicating
out-of-band wakeup support, and calls device_set_out_band_wakeup()
during suspend when wakeup pinctrl is enabled.

> diff --git a/drivers/net/can/m_can/m_can.c b/drivers/net/can/m_can/m_can.c
> index 16f80607e150e..8943d83ff19c1 100644
> --- a/drivers/net/can/m_can/m_can.c
> +++ b/drivers/net/can/m_can/m_can.c
> @@ -2622,8 +2622,12 @@ int m_can_class_suspend(struct device *dev)
>  		cdev->can.state =3D CAN_STATE_SLEEPING;
>  	}
> =20
> -	if (!m_can_class_wakeup_pinctrl_enabled(cdev))
> +	if (m_can_class_wakeup_pinctrl_enabled(cdev)) {
> +		if (cdev->out_band_wakeup)
> +			device_set_out_band_wakeup(dev);
> +	} else {
>  		pinctrl_pm_select_sleep_state(dev);
> +	}
> =20
>  	return ret;
>  }

[Severity: Medium]
Can device_set_out_band_wakeup() be called here without the wakeup
pinctrl state actually being selected?

m_can_class_wakeup_pinctrl_enabled() only checks device_may_wakeup()
and cdev->pinctrl_state_wakeup, while pinctrl_select_state() for the
wakeup state is only called in m_can_set_wol().

If userspace enables wakeup via sysfs (power/wakeup), wakeup_store()
sets device_may_wakeup() directly without changing pinctrl, and a later
ethtool WoL call returns early because device_may_wakeup() is already
true.

During suspend, device_set_out_band_wakeup() causes
ti_sci_pd_set_wkup_constraint() to skip the power-domain wakeup
constraint and power off the M_CAN domain while the wakeup pinctrl
state was never applied, breaking CAN wakeup on AM62.

Conversely, enabling WoL via ethtool and disabling wakeup via sysfs
leaves the wakeup pinctrl state active during suspend on boards without
a sleep pinctrl state, since pinctrl_pm_select_sleep_state() is a no-op.

Selecting cdev->pinctrl_state_wakeup in m_can_class_suspend() alongside
device_set_out_band_wakeup() (as omap8250_select_wakeup_pinctrl() does)
and restoring the default state on resume would avoid this mismatch.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-temp-v10-0=
-383d4f46339f@ti.com?part=3D2

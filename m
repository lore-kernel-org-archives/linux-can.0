Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768037;
	b=AtkcEH0qhcxHnA7CG2NgBvDqNCvAGy+seUd+WGcb/pYS0Z0RlvbBXmibauwqs+HXmXML
	 l71x11Xi1i5PSUfsJH36TvWls6swOXeGbwT2OUUDMcDSYkTMdbewDcqZRnSJU10IdWABm
	 ujxYIem1nfx0X1Zck+xcxB7ZFErp07oBmHIAgyg9DYjsY2+4zMN93CDe1RWz4uq7Udm3G
	 WJNGyVsgvl5mXp/MskeADXGcyT6qshHYurco8o2HszuRXeBlTD+oYdJdMbbQXPIlDW/2e
	 LRTm+4E8tBqP4VIrnQMSzqe4JxsQklgjfKXkLgRgBx/XNcqTKEfOyNHhBgSJ5pLB8ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768037;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=d+2/uo2xCNZiHSULL851Bfa+FFeiexSC2237dSH2ZAA=;
	b=GRN8Dm7FoJFcJ2B4pOp5TWs+XHbwSzkRIrQLxinxs+bbxOcA+SHvAhOH5sEVT4U/cI7U
	 qPRhEgpHCbifzh32OrjsXWuH3F2aCGPjqUaWFlYmq+ulr6kAQFwjBxflXnHucEKwFz+As
	 mqyAusW+rsUq/jW1hY/0ajv5G4pNbDbYPy1nWOcEb1G3NoK0y5cN2omotN5NNs1j8MeqP
	 97rOM882WVevs83sLfERMNCQ0TE3Rnu2NmtixTU4lfXjdVzRoDdMH2qHzcULlNQvRf8cm
	 MTtOADBMufxiGyYBTCO4mY0xYMY702WNCl/n3YMCTIiacgqowEG+FgtXMHaxGfw0BdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T6H+rYfV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E65E606A31D
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 22:13:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T6H+rYfV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C96771F0092B;
	Tue,  8 Dec 2026 22:13:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796768037;
	bh=d+2/uo2xCNZiHSULL851Bfa+FFeiexSC2237dSH2ZAA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T6H+rYfVv6vBbjNUbiNQ3F1IlgqLZt82Tokn+mtXnaxLMSvhEIep1YXLsdp0E442T
	 7wWlIMVWqY650aoITzOQp0fYgrxK/9A47eX1uKJLmeOjk4Eg4T06+SBf4eYr0ZEof3
	 4sl3SDlTEymfCeO5Ta/Bv6XebqIsu9NgG1bBXNfNj8hRBoOtzFLb9A3sVpkCtwuePZ
	 MOo0HKBKv76+v+dPXVzpNDq/0XWqf2KG6+tj0s7RqWfeDa1DGVAUQjtJX7I0sN3zAf
	 MlaVM8njWXidjdnmz6gpe40NLnHzJgqFGsTiiBYvWdcupMcWeNnHKsOOU5sjPGlnxh
	 Z8lqdWgiy1KtQ==
Message-ID: <sashiko-outbox-257606@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can-next v2 3/7] can: gs_usb: gs_update_state(): set
 CAN_ERR_CNT if device sends CAN error counters
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261208-gs_usb-new-features-v2-3-11a4a1c62dc1@pengutronix.de>
References: <20261208-gs_usb-new-features-v2-0-11a4a1c62dc1@pengutronix.de>
 <20261208-gs_usb-new-features-v2-3-11a4a1c62dc1@pengutronix.de>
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
Date: Tue, 08 Dec 2026 22:13:56 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] can: gs_usb: gs_update_state() strips CAN_ERR_RESTARTED on
  unchanged state
--

commit 8458f4cb5851562a8685484427a9f988c37cc386
Author: Marc Kleine-Budde <mkl@pengutronix.de>

can: gs_usb: gs_update_state(): set CAN_ERR_CNT if device sends CAN error c=
ounters

This commit fixes up CAN error frames in gs_update_state() by setting
CAN_ERR_CNT in cf->can_id whenever the firmware reports non-zero RX or TX
error counters.

> diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
> index 242de037f39e1..36c5025b3c5f2 100644
> --- a/drivers/net/can/usb/gs_usb.c
> +++ b/drivers/net/can/usb/gs_usb.c
> @@ -524,6 +524,10 @@ static void gs_update_state(struct gs_can *dev, cons=
t struct gs_host_frame *hf,
> =20
>  		cf->can_id =3D le32_to_cpu(hf->can_id) & can_id_mask;
> =20
> +		/* some firmware sends CAN error counters but doesn't set CAN_ERR_CNT,=
 fixup */
> +		if (hf->classic_can->data[6] || hf->classic_can->data[7])
> +			cf->can_id |=3D CAN_ERR_CNT;
> +
>  		/* clear CAN state information, will be set consistently by
>  		 * can_change_state() below
>  		 */

[Severity: Medium]
Does gs_update_state() strip CAN_ERR_RESTARTED and skip restart handling
when firmware sends a restart frame without CAN_ERR_CRTL?

For a CAN_ERR_RESTARTED frame without CAN_ERR_CRTL, gs_usb_state_get_by_hf()
takes its else branch and leaves tx_state and rx_state equal to
dev->can.state (such as CAN_STATE_BUS_OFF).  gs_usb_should_handle_can_error=
()
still accepts the frame because CAN_ERR_RESTARTED is set and passes it to
gs_update_state().

Inside gs_update_state(), can_id_mask clears CAN_ERR_RESTARTED from
cf->can_id, and the early return runs before the restart handling:

drivers/net/can/usb/gs_usb.c:gs_update_state() {
	...
	if (new_state =3D=3D dev->can.state)
		return;

	/* some firmware does automatic CAN bus off recovery, account for this */
	if (hf->can_id & cpu_to_le32(CAN_ERR_RESTARTED) ||
	    (dev->can.state =3D=3D CAN_STATE_BUS_OFF && new_state < CAN_STATE_BUS_=
OFF)) {
		dev->can.can_stats.restarts++;

		/* some firmware doesn't set CAN_ERR_RESTARTED, fixup */
		if (cf)
			cf->can_id |=3D CAN_ERR_RESTARTED;
	}
	...
}

As a result, dev->can.state stays stuck in CAN_STATE_BUS_OFF,
dev->can.can_stats.restarts is never incremented, and the error frame
delivered to userspace has CAN_ERR_RESTARTED stripped.  Handling
CAN_ERR_RESTARTED in gs_usb_state_get_by_hf() as CAN_STATE_ERROR_ACTIVE
would avoid the early return and preserve the restart transition.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208-gs_usb-new=
-features-v2-0-11a4a1c62dc1@pengutronix.de?part=3D3

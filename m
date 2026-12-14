Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797286463;
	b=VcMgzyut5jgUFfUJg2pZ7YopxReq1OX7EHcXzvuZ+Vjr5iAOINngrYpYoDvPKQLLSXf9
	 G2a1zexIy84j9pfdvKfLItv5/pCYZ11XZvSoSzSozN0F+Y1EU698nODQ/tjAbU0v2OsQT
	 DILt5k+Tck9T5RjrsrLZ3i24YGCxWHbs0jIaKk5AdlbxqYnq1AeCEZyfbDCyk+3/h06nl
	 6yWeHRmiiDn3CXQJrM8pj4Z9IPMjvCKGh7169YEQ3M8G6GlpNz4kLI14GjyA/zbcnzLqj
	 CP75dvfrPawKHkKidDijElcEEUyRKqFTU2M+fOJglP+BYRQ90l4Nn3R6c9Aq+GWEtCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797286463;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=+hYj92VwyTWGp+14AqlSeOkzhLMfTFVREgpxXLGk/sg=;
	b=FBK3W5jQw2HNloeLZkvp9kY5AxZQeRbLGk3vGErxBQvWjswXqXaojktYcnS9Jw8Bn3s3
	 X0zTaKeLWub1r3TSyDnCrV2LQXUUo80cXSEUKvTo35PavCAPJsGMbztu49wyyW1q1Cqs1
	 q/x8fmzlipR+cwf8SDzjGYOjkKmi3gsI1MSNQ7ZN4pFOgWkpCWbN42olrDdPmaNyE3n5m
	 YBLQYYa7urkBKdPiIMKF32xvzaMXrwR65UR56h3XQ/7ULXv+UpzpB2oZ/M/vIw54PPR0M
	 wQy+sqOukQvfnzDH8s3/uadC9ZA5TwuJA0U7plI9r2OsPLS/OtgfPkXqL/TNw+qjJIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n5mwFCfo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FE30606A31D
	for <linux-can@vger.kernel.org>; Mon, 14 Dec 2026 22:14:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=n5mwFCfo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E06751F01564;
	Mon, 14 Dec 2026 22:14:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797286463;
	bh=+hYj92VwyTWGp+14AqlSeOkzhLMfTFVREgpxXLGk/sg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=n5mwFCfox7py/DdaKGXtQc32fbWkj+CArm2GqgozJTqY5gxqwFOKwNkt7Frxo0OHJ
	 B1J6RC2vT+83o0foMNZbJ+vyOcB9AWx9SzPQvnT5cltyLDMaOX9kXHkuyA/mpu/LeQ
	 TOg2S3JQVDaftnNRqvk+WSSL4tvo/VmrhrR00POhrtss/S/Q0A3jjgf5BPWZ5ssSKZ
	 OmvXQD7dRqM5Nb+c96Zw+cxTkFfifohKf0hB65z9rRH37clAiSt7ujdz24EP/960AC
	 73Vt+rF/k13Nb2M3nt2j5f8rHK2PuZQBeAdwbPaJhv//FkhCql7Cq5KWrlc0YpO4wn
	 D7J1/8IYtTivQ==
Message-ID: <sashiko-outbox-269531@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can-next v4 6/8] can: gs_usb: gs_usb_get_gs_can():
 consolidate validation of struct gs_can
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261214-b4-gs_usb-fixes-part2-v4-6-df155ed6db9b@pengutronix.de>
References: <20261214-b4-gs_usb-fixes-part2-v4-0-df155ed6db9b@pengutronix.de>
 <20261214-b4-gs_usb-fixes-part2-v4-6-df155ed6db9b@pengutronix.de>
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
Date: Mon, 14 Dec 2026 22:14:22 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] can: gs_usb: gs_usb_get_gs_can() miscounts TX echoes as
  rx_dropped
--

commit 5a2512c4ef27297ccfa58eaf4ef665b4d459839e
Author: Marc Kleine-Budde <mkl@pengutronix.de>

can: gs_usb: gs_usb_get_gs_can(): consolidate validation of struct gs_can

This commit moves the header length, channel range, and netdev state
checks out of gs_usb_receive_bulk_callback() into a new
gs_usb_get_gs_can() helper, and increments rx_dropped when the interface
is not present or not running.

> diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
> index fede2baca85af..dc25d7b73e546 100644
> --- a/drivers/net/can/usb/gs_usb.c
> +++ b/drivers/net/can/usb/gs_usb.c
> @@ -679,6 +679,41 @@ static bool gs_usb_host_frame_header_valid(const str=
uct gs_can *dev,
>  	return valid;
>  }
> =20
> +static struct gs_can *
> +gs_usb_get_gs_can(const struct gs_usb *parent,
> +		  const struct gs_host_frame_header *header, u32 actual_length)
> +{

[ ... ]

> +	struct gs_can *dev =3D parent->canch[header->channel];
> +	struct net_device *netdev =3D dev->netdev;
> +
> +	if (!netif_device_present(netdev) || !netif_running(netdev)) {
> +		netdev->stats.rx_dropped++;
> +
> +		return NULL;
> +	}

[Severity: Medium]
Can this miscount TX echo completions as rx_dropped?

gs_usb_receive_bulk_callback() handles both RX frames and TX echoes on the
same bulk-IN pipe.  When a channel closes with TX frames in flight,
__dev_close_many() clears __LINK_STATE_START before gs_can_close() runs, so
arriving TX echoes hit !netif_running(netdev) and bump rx_dropped.

gs_can_close() -> close_candev() -> can_flush_echo_skb() then also bumps
tx_dropped for those uncompleted echo skbs, double-counting them.  Only
incrementing rx_dropped when header->echo_id =3D=3D GS_HOST_FRAME_ECHO_ID_RX
would avoid miscounting TX echoes and invalid-echo-ID frames as RX drops.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-gs_usb-=
fixes-part2-v4-0-df155ed6db9b@pengutronix.de?part=3D6

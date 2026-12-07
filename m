Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796686266;
	b=lLei5h/C5SD8Icv8KS36Ze04rB8FK+QMD7Iv5HtO/HleExy8L+4BKkYXpaZ8dYtrGEET
	 wCI3+2KiBF+DcIQvaQwzxOnDk/3SI6RhJwWuWlcoPFqSlfbJ4uUmmvMnZidn2TDpdUcyd
	 z5AaEQsvcNwL665n1XHRpho2XqudtZ8LiHEWNnVtQU4vI+B4v0ilRzc+zT/ktAYAjzhUz
	 zgCBaH/3foLpBaqCcKQ60DgJ1F8UGwYQ7nmD9tAFL36IyctBVLa5B4m2nJnviz8epMIA/
	 +F1tuGDVuAvYjHbCav7PXFMDy09Z0mzGYC+AhU0dKsk0h4Hj9Ss9QITU+fJZbaTszCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796686266;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=HUNRLrwd502sTJ+JgKqSqpPqI6AKUQEydWezW72C5yU=;
	b=l9167ye6MvJlQWgNpYo7EMCsK/YGq0mOyWUkd6oICFYpM6FipOQ7+rKPms2ZaMIQCPZr
	 ecSPfcmOrM3Esy+DxFScfD8M3zt8zOBbvW1bWO5ElUFbtLRkMmsZbgrJXIsApzRYGc23u
	 2qS77OZTFwjNayCq+Mpn7Nz7zcHEwMU8njPnKOGpCBMhYnVt9ADgFfW0mxqKsXvbteflN
	 gPfAW/Odlix7Gl/kAKjSemxDC8v5DH2Md8yWD7WeY3gddnQfCny4H5Or8r9doKVLgbqki
	 qGzkpjdl4iR/015/v0nZpnzxSpCiIiHdZNX7wJSJPuLQKKr7QlGBjLPlcdVQ2yxUfkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="c1/QLLn4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8B93606A31D
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 23:31:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=c1/QLLn4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 219E01F00936;
	Mon,  7 Dec 2026 23:31:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796686266;
	bh=HUNRLrwd502sTJ+JgKqSqpPqI6AKUQEydWezW72C5yU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=c1/QLLn4NEM2zSeo4JnD+L/wrSTQkHU4uFUJaXENjZC0FTgfJsFLkqzmkxszK8YHF
	 YO8tjustkGvJO4VBRQl0YrfBSjP2BEqHoxZkMvlo/XnGwtiYoRHYVBCrp1MyUFTsA8
	 i3N9BUgI/gva56JwkmgoCuK9F49Km0KG4VNjXqyG4gYl9XkESrd4qEhTLdeS0gS9xO
	 CLqMfTUbIzLHUjvStWb5URD0kOv0JB9CUuqF/bFGDe0dDeQMp29oTSBPUQpQWSXRtA
	 gxNSytQoR51e2j+xsLwFwflv7V0V/JFoAn2Yp+u1W7wAu10nj5nbby2PnYDFqnMgFz
	 yVOecs4Ef4QHQ==
Message-ID: <sashiko-outbox-255387@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can-next 6/7] can: gs_usb:
 gs_usb_host_frame_header_valid(): drop invalid CAN error frames
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261207-b4-gs_usb-fixes-part2-v1-6-d416d3ab50d2@pengutronix.de>
References: <20261207-b4-gs_usb-fixes-part2-v1-0-d416d3ab50d2@pengutronix.de>
 <20261207-b4-gs_usb-fixes-part2-v1-6-d416d3ab50d2@pengutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 23:31:05 +0000
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] can: gs_usb: unused data_length parameter left in
  gs_update_state()
- [Low] can: gs_usb: typo exptect_can_dlc in netdev_err() log message
--

commit 85b78c860c5212127061f97521f201d94eecc667
Author: Marc Kleine-Budde <mkl@pengutronix.de>

can: gs_usb: gs_usb_host_frame_header_valid(): drop invalid CAN error frames

This commit validates received CAN error frames in
gs_usb_host_frame_header_valid() to reject frames with the RTR or CAN-FD
flag set or a DLC other than CAN_ERR_DLC, and removes the data_length
check from gs_update_state().

> diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
> index 2b382341eb492..fe8f1586f7bc4 100644
> --- a/drivers/net/can/usb/gs_usb.c
> +++ b/drivers/net/can/usb/gs_usb.c
> @@ -535,7 +535,7 @@ static void gs_update_state(struct gs_can *dev, const=
 struct gs_host_frame *hf,
>  	} else if (hf->can_id & cpu_to_le32(CAN_ERR_BUSOFF)) {
>  		dev->can.state =3D CAN_STATE_BUS_OFF;
>  		can_stats->bus_off++;
> -	} else if (hf->can_id & cpu_to_le32(CAN_ERR_CRTL) && data_length > 1) {
> +	} else if (hf->can_id & cpu_to_le32(CAN_ERR_CRTL)) {

[Severity: Low]
With the data_length check removed here, is the data_length parameter of
gs_update_state() still needed?  It is no longer used in the function and
triggers -Wunused-parameter warnings on W=3D2 builds, so it can be dropped =
from
gs_update_state() and its sole caller in gs_usb_receive_bulk_callback().

[ ... ]

> +		if (header->can_dlc !=3D CAN_ERR_DLC) {
> +			stats->rx_length_errors++;
> +
> +			if (net_ratelimit())
> +				netdev_err(netdev,
> +					   "invalid DLC in CAN error frame (can_dlc=3D%u, exptect_can_dlc=
=3D%u)\n",
> +					   header->can_dlc, CAN_ERR_DLC);

[Severity: Low]
There is a typo in this error message: "exptect_can_dlc" instead of
"expected_can_dlc".

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-b4-gs_usb-=
fixes-part2-v1-0-d416d3ab50d2@pengutronix.de?part=3D6

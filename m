Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797183502;
	b=gknI7Y6mFLnP+CIkmsV1ZNzGJ70nhBzrIleEP+fUZlLMTt/aHMDLQMsSktK2xio4LtrW
	 emKcs8fOiULXC+j1qdHjNIylscc5JWP/JzKUgKke4wmEllBxu7+wvYdniVz/RX1LmhZ/5
	 iUUAgWym6U4//rJB4e02VfH4RUSzgnb4diectCj6tgbuFY+RydGU9tQhbtBZ6uWBlpT6F
	 nI3mWicYWurxJCtFmzIe7U+mYh0+SMx5DXR3hGHvhxxodZJc/Cs2o0N4u028CobLgPW2/
	 WKQl7TuzMfPHYsjtxNLL4VSPq7JS7MWm56gPlfIr+ZM/VQphvfoIn54u7OMdIUCLJgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797183502;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=MzygVuN5bvAcaJoYd6+tpSvuooMW7aJMLieRP/+Z66c=;
	b=iL3lBTeiIAw2XOfaibxCZY9l1CHSBQb96x3wcO+t4ut1n8LXrz7H1+ioRVOCmBqjkEph
	 hxZ5wZzr5J03DBuaUcXIQG2rHrs7/WRP7+lKhAxg2GcsXQ82ZDg8KNxK8pbJnDNhJX8Er
	 04P1SHZsO2wfL9Guhgk/MLLaDfEKODLghE92o46r+L+baaPWyx4fCQ0VT9oKn/qGuHfZx
	 26pNlk5ge6djpJSuNAk+tenqfyamXc+Oz1hK+fgxzTbVmw5HW/iM33AjF75ZkCIrI9mBj
	 vswZkPXdzHXqO6mXekFfDVbu3l28u/rUGtwx7wZEhB70sxQeSXn6MnBmQXcTzzVrkGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKfODEzS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C9AE606A31D
	for <linux-can@vger.kernel.org>; Sun, 13 Dec 2026 17:38:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LKfODEzS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E7821F01562;
	Sun, 13 Dec 2026 17:38:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797183502;
	bh=MzygVuN5bvAcaJoYd6+tpSvuooMW7aJMLieRP/+Z66c=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=LKfODEzS017HHmFjMncXFsdwNNtXc1lOShmKrwHITk3olb4mRknaynXat5uXh5NWF
	 MN6qyQNeI8eRT8dLUvMOlwQaQ5w8PuQYLc5aE/reUfQlde4oq5rA//LA2Oayv1TYPb
	 Nwgf1zKEuxzshGgAVbHoOC5YWJ+muIR2RBhauCxgESBfog63ojqLcTk72TH32Zga9U
	 KgMeZhcxHVZA5yH2UQh5qQyJxSNJfsQ1C2IICMnSwLVFCXT1t5tzjUZ0xMFq/JEgSW
	 9/SnssUjBO17iO0W8BA7pOvh+nEG+Rnq7hccuAXXz4+wRUXZZAWuR32pLX9DKisH4e
	 NPynyKLgszCVg==
Message-ID: <sashiko-outbox-267106@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 08/10] can: ucan: Validate error and RTR frame
 lengths in ucan_rx_can_msg()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Lee Jones" <lee@kernel.org>, linux-can@vger.kernel.org
Cc: "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261213172231.3533738-9-lee@kernel.org>
References: <20261213172231.3533738-1-lee@kernel.org>
 <20261213172231.3533738-9-lee@kernel.org>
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
Date: Sun, 13 Dec 2026 17:38:21 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] can: ucan: un-ratelimited netdev_warn() in ucan_rx_can_msg()
--

commit ee5d6182e99d33886a1dc4a4dc616d3d2cfc53f5
Author: Lee Jones <lee@kernel.org>

can: ucan: Validate error and RTR frame lengths in ucan_rx_can_msg()

This commit validates that incoming CAN error frames carry at least
CAN_ERR_DLC payload bytes and RTR frames carry a DLC byte in
ucan_rx_can_msg(), and sets cf->len to CAN_ERR_DLC for error frames.

> diff --git a/drivers/net/can/usb/ucan.c b/drivers/net/can/usb/ucan.c
> index a50e2e7e48a91..79d283e953f83 100644
> --- a/drivers/net/can/usb/ucan.c
> +++ b/drivers/net/can/usb/ucan.c
> @@ -583,7 +583,16 @@ static void ucan_rx_can_msg(struct ucan_priv *up, st=
ruct ucan_message_in *m)
>  	/* handle error frames */
>  	canid =3D le32_to_cpu(m->msg.can_msg.id);
>  	if (canid & CAN_ERR_FLAG) {
> -		bool busstate_changed =3D ucan_handle_error_frame(up, m, canid);
> +		bool busstate_changed;
> +
> +		if (len < UCAN_IN_HDR_SIZE + sizeof(m->msg.can_msg.id) +
> +		    CAN_ERR_DLC) {
> +			netdev_warn(up->netdev,
> +				    "invalid error frame len: %d\n", len);
> +			return;
> +		}
> +
> +		busstate_changed =3D ucan_handle_error_frame(up, m, canid);
> =20
>  		/* if berr-reporting is off only state changes get through */
>  		if (!(up->can.ctrlmode & CAN_CTRLMODE_BERR_REPORTING) &&
> @@ -604,6 +613,14 @@ static void ucan_rx_can_msg(struct ucan_priv *up, st=
ruct ucan_message_in *m)
>  				    canid, canid_mask);
> =20
>  		canid &=3D canid_mask;
> +
> +		if ((canid & CAN_RTR_FLAG) &&
> +		    len < UCAN_IN_HDR_SIZE + sizeof(m->msg.can_msg.id) +
> +		    sizeof(m->msg.can_msg.dlc)) {
> +			netdev_warn(up->netdev,
> +				    "invalid RTR frame len: %d\n", len);
> +			return;
> +		}
>  	}

[Severity: Low]
Should these new netdev_warn() calls use netdev_warn_ratelimited()?

ucan_rx_can_msg() runs in the per-message loop of ucan_read_bulk_callback()
in atomic USB URB completion context.  A faulty device sending packed short
error or RTR frames can trigger dozens of warnings per URB, flooding the
kernel log and adding latency in interrupt context.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213172231.3533=
738-1-lee@kernel.org?part=3D8

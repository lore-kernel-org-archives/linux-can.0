Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284583;
	b=CqJ9gXpb7LgjXRsAmfXNGOe4+gzzWM0ukCEDrdlqzlm3U9Abr52AiGj2YFaq349JCeq6
	 OoSrg/Dgr+Nmos3p1HJ6mTPHM+vbjDy8wsLd1ysVpHfLJ6SeaAIiy3k/iKsOnKULC7UXX
	 Rur9XAVt8yGGZInRZNf4AchehVyB1/zCsys9FzazCmTw90200ubuKvnJ+gNUV6XtXg+Ry
	 fu4kHlZ/6uEbDB7oPGmyiflmYc2ER03vvMaZdsiXekbR12P3s9oSFOkg7MVZZusIUWKJW
	 67Z2zFnjQ+LUN9yEQ+Er87Rt0sbaLwq6bVgzC563rUGxo3zySf0xvSO93BYVLGYFkvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284583;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=AN39vR9PxnQh8Qtpn8SLrXCZSpuAa5KU7HvhSbV6Is4=;
	b=jiqagHsEBsofnzxucu6yatOM+6GbTUcb1E0m7faQWVb9jos7bQ/Lr5Wp2AqBGEP68Gog
	 YAzQwFxmkW4TfbV/+2n1gP7Zugr1GeHmts5s0igZP0082ZPlub3IdRMaeNZr6pCiI/sqt
	 1gk0EXTK5Q7wVVrXMPyam+zw9dqTY5ECVnHIRhurNh2M7/vfmqoutbyVqmJ3msGA7htwV
	 ksK9Ks1vvxEzmrK2LVh6G21aSHv1+TThTOeuuqYkGW4cBfzb4xECZ1hFsbFIvGFc9vOsM
	 +vPR0+syD6iRydjL1qi43E99TcfXvshfJm4tLUEyyBkrQDutrYjYrJyBpy+YUTSDo6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZBdZ+GmQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F047606A683
	for <linux-can@vger.kernel.org>; Mon, 14 Dec 2026 21:43:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZBdZ+GmQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFE551F01565;
	Mon, 14 Dec 2026 21:43:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797284583;
	bh=AN39vR9PxnQh8Qtpn8SLrXCZSpuAa5KU7HvhSbV6Is4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ZBdZ+GmQRHV+qMNYN47mr7NvQvp8LipMGa9DrtT6fwskzOl1ZIJg4m282AQECwPFP
	 W/KwNCahsV90awglbgNA5i5aB/F9tBZhV4UMS8UQTmbLB9qAMjAg8s6FWFUTZQqq9P
	 vSdpKsJiEjfZOuy0y1attriWrTCgUxQyczXfmiBgz3vCaUard4HNOVHoU+/rPTRCEB
	 IgRdCpQce3ZQD3WXVQJbABmF099+K9c7bm/xys1HLMlgYN2z0varLPDkLbppjpsMoW
	 91VKeqPJvpeyv0ccC8j7b/eym9OEeRemtAR01dsQNR6DDIqSBuyQMfEk9ODORdURp3
	 9kQPwH60CaUog==
Message-ID: <sashiko-outbox-269504@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can-next v3 2/8] can: gs_usb:
 gs_usb_host_frame_header_valid(): drop CAN frames with invalid DLC
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261214-b4-gs_usb-fixes-part2-v3-2-1844aebdb3da@pengutronix.de>
References: <20261214-b4-gs_usb-fixes-part2-v3-0-1844aebdb3da@pengutronix.de>
 <20261214-b4-gs_usb-fixes-part2-v3-2-1844aebdb3da@pengutronix.de>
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
Date: Mon, 14 Dec 2026 21:43:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] can: gs_usb: OOB read in gs_usb_receive_bulk_callback() on
  invalid DLC
--

commit 69e0162ad444dd4b8e5929e7b24b0adf4911e68a
Author: Marc Kleine-Budde <mkl@pengutronix.de>

can: gs_usb: gs_usb_host_frame_header_valid(): drop CAN frames with invalid=
 DLC

This commit adds gs_usb_host_frame_header_valid() to drop received CAN
frames with a DLC greater than CAN_MAX_RAW_DLC, jumping to check_overflow
so RX overflow flags are still processed.

> diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
> index 56325a38875c0..7bfe043337ef2 100644
> --- a/drivers/net/can/usb/gs_usb.c
> +++ b/drivers/net/can/usb/gs_usb.c

[ ... ]

> @@ -685,6 +717,9 @@ static void gs_usb_receive_bulk_callback(struct urb *=
urb)
>  	if (!netif_running(netdev))
>  		goto resubmit_urb;
> =20
> +	if (!gs_usb_host_frame_header_valid(dev, &hf->header))
> +		goto check_overflow;
> +
>  	minimum_length =3D gs_usb_get_minimum_rx_length(dev, hf, &data_length);
>  	if (urb->actual_length < minimum_length) {
>  		stats->rx_errors++;

[Severity: High]
Can this jump to check_overflow cause a slab out-of-bounds read of
hf->canfd_ts->timestamp_us?

At this point only sizeof(hf->header) has been checked against
urb->actual_length, so jumping to check_overflow bypasses
gs_usb_get_minimum_rx_length() and the urb->actual_length validation.

On a non-FD device with GS_CAN_FEATURE_HW_TIMESTAMP, an invalid-DLC frame
with GS_CAN_FLAG_OVERFLOW and GS_CAN_FLAG_FD reaches gs_usb_rx_offload()
-> gs_usb_set_timestamp().  That reads hf->canfd_ts->timestamp_us past the
end of the 24-byte classic_can_ts RX buffer allocated in gs_can_open().

Even when parent->hf_size_rx covers the frame type, a short URB with
invalid DLC and GS_CAN_FLAG_OVERFLOW reads uninitialized or stale heap
memory past urb->actual_length into the skb hardware timestamp.

Jumping to resubmit_urb here instead of check_overflow, or validating
urb->actual_length first, would prevent reading past the received data.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-gs_usb-=
fixes-part2-v3-0-1844aebdb3da@pengutronix.de?part=3D2

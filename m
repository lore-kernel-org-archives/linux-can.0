Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797284727;
	b=PLnOrqkSxcaaYmDgmxmjBZc2wiEoKvOsvNF/LjEr473MOsIqoXP2k6j1Z7v5ck89SnIH
	 GFQ8K4WEggbVFWu6P4nS5h9lLWcfh7rpd0HpEpyRAoI/FeQorEdey/Rjt7EebMSQuEeZj
	 AlTC9QMtu3btSBtLHw0T7t95ljld0vPQ3rp6Bac5+MR4ja5hF6nA0j/fO3nFMXLAxrOsA
	 D0fWMMoD+XDNJSPrWOMehXJS1vhlYBcyK42APujQBPvs8mQlN5tDA97U0f19qBDZ4P2tq
	 gZcChe7lubFKzR8v2rL47xu/8uwnv9OSkrz7OzeEe06UJ1Cy8G4/2S1TjfpWAYwVqag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797284727;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cna+iQ6ev1NDsyrAKNPYCRHVvdEjKleWTcywmCKhZho=;
	b=3GLf8WgmMQkkQVHarmJ8WFsqfGHk67cGfRQ1ZNwswxp4jKVHq4KhxUv/JFOMRnrpsyQn
	 NiMdIVY53U3F6VStrs5xE5LlfabLIDcGHx9HLqDGMd6884H83DlHtTfsTvdsUfzFrkcMo
	 a976c9UcfO+DdWu5Ra7zVU6AbNrLpRRweMbmpo0Dzs0J7QDJNgF7G9UL/CgLQlxtmXvxR
	 vs+ODti+saDhQWD3E0kDKNeeg4tT1xW4zqzdzUjloQAuOT+MBF19WQIDMMcSiy7hXw9Bn
	 WR9L+UFiaJEbkPRZ5DFcHDTgfJHZ7OopnZCz2FN+ZtR5wOCKAdlKXBUp9+gS7gakA3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gldRmVyS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D53F606A321
	for <linux-can@vger.kernel.org>; Mon, 14 Dec 2026 21:45:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gldRmVyS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A97891F00936;
	Mon, 14 Dec 2026 21:45:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797284726;
	bh=cna+iQ6ev1NDsyrAKNPYCRHVvdEjKleWTcywmCKhZho=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gldRmVySZvJVnCATLsQyibkw7/1HfsR+J/z1yHicZtwNQPWz5bL6qqDmD5JJ+m7WI
	 M8Hf70cSAh6pUKwbElGw5HxZwoTvg+KYh3eXleADWmwS1j+w/vTjiZIa35az0265Mt
	 EQ9vQKi3vtQPIfRyRZf2maIoHbuPsck/J5u8IROYxumrhaZyAgnLh3sMg7XHHR7JLN
	 UriV4UaaKvioojraO25S4CB0kY5CFtmGSoKCqOqLRaDcsAAaBavFdcYzNEtEbcyUFD
	 3onjNUWTG7XJ6Ti1sVYyVD9Ty4zKMIxbPNaIO3PHHtv56vkg+HbIb/qd9kqAjHpnF5
	 E9I0SvzPJJnpg==
Message-ID: <sashiko-outbox-269509@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can-next v3 6/8] can: gs_usb:
 gs_usb_host_frame_header_valid(): new function to validate the host frame
 header
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261214-b4-gs_usb-fixes-part2-v3-6-1844aebdb3da@pengutronix.de>
References: <20261214-b4-gs_usb-fixes-part2-v3-0-1844aebdb3da@pengutronix.de>
 <20261214-b4-gs_usb-fixes-part2-v3-6-1844aebdb3da@pengutronix.de>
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
Date: Mon, 14 Dec 2026 21:45:26 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] can: gs_usb: OOB and uninit timestamp read via early
  check_overflow jump
- [High] can: gs_usb: missing return NULL in gs_usb_get_gs_can() on
  stopped netdev
- [Low] can: gs_usb: commit message claims to add existing header
  validator
--

commit 724b15d7debd0877c4c615e082a6f822a76143f7
Author: Marc Kleine-Budde <mkl@pengutronix.de>

can: gs_usb: gs_usb_host_frame_header_valid(): new function to validate the=
 host frame header

This commit moves the out-of-range echo_id check into
gs_usb_host_frame_header_valid(), removes the bounds check from
gs_get_tx_context(), and routes out-of-range or unused echo_id frames to
check_overflow instead of directly to resubmit_urb.

> can: gs_usb: gs_usb_host_frame_header_valid(): new function to validate t=
he host frame header
>
> Add a new function gs_usb_host_frame_header_valid() to validate the header
> of the struct gs_host_frame of the received URB.

[Severity: Low]
Should the commit subject and description be updated?
gs_usb_host_frame_header_valid() was already added earlier in this series
by commit "can: gs_usb: gs_usb_host_frame_header_valid(): drop CAN frames
with invalid DLC"; this commit only adds echo_id validation to it.

> diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
> index 3a873635d1995..8614378aa5a71 100644
> --- a/drivers/net/can/usb/gs_usb.c
> +++ b/drivers/net/can/usb/gs_usb.c

[ ... ]

> @@ -644,6 +644,16 @@ static bool gs_usb_host_frame_header_valid(const str=
uct gs_can *dev,
>  	struct net_device_stats *stats =3D &netdev->stats;
>  	bool valid =3D true;
> =20
> +	if (header->echo_id >=3D GS_MAX_TX_URBS &&
> +	    header->echo_id < GS_HOST_FRAME_ECHO_ID_RX) {
> +		if (net_ratelimit())
> +			netdev_err(netdev,
> +				   "out of range Echo ID (echo_id=3D%u (0x%08x), max_echo_id=3D%u)\n=
",
> +				   header->echo_id, header->echo_id, GS_MAX_TX_URBS - 1);
> +
> +		return false;
> +	}

[Severity: High]
Can returning false here cause an out-of-bounds or uninitialized read of
timestamp_us in gs_usb_set_timestamp()?

In gs_usb_receive_bulk_callback(), gs_usb_get_gs_can() only checks that
urb->actual_length is at least sizeof(struct gs_host_frame_header) (12
bytes).  When gs_usb_host_frame_header_valid() returns false, the callback
jumps directly to check_overflow, skipping the
urb->actual_length < minimum_length check.

If hf->flags has GS_CAN_FLAG_OVERFLOW set and the channel supports
GS_CAN_FEATURE_HW_TIMESTAMP, check_overflow calls gs_usb_rx_offload() ->
gs_usb_set_timestamp().  On a non-FD device with hardware timestamps,
gs_can_open() allocates 24-byte RX URB buffers, so a 12-byte packet with
GS_CAN_FLAG_OVERFLOW | GS_CAN_FLAG_FD causes gs_usb_set_timestamp() to
read hf->canfd_ts->timestamp_us 52 bytes past the end of the kmalloc
buffer.  Even without GS_CAN_FLAG_FD, a short URB under 24 bytes reads
uninitialized or stale kmalloc memory past urb->actual_length into
skb_hwtstamps(skb)->hwtstamp.

> @@ -788,21 +798,16 @@ static void gs_usb_receive_bulk_callback(struct urb=
 *urb)
> =20
>  		gs_usb_rx_offload(dev, skb, hf);
>  	} else { /* echo_id =3D=3D hf->echo_id */
> -		if (hf->echo_id >=3D GS_MAX_TX_URBS) {
> -			netdev_err(netdev,
> -				   "Unexpected out of range echo id %u\n",
> -				   hf->echo_id);
> -			goto resubmit_urb;
> -		}
> -
>  		txc =3D gs_get_tx_context(dev, hf->echo_id);
> =20
>  		/* bad devices send bad echo_ids. */
>  		if (!txc) {
> -			netdev_err(netdev,
> -				   "Unexpected unused echo id %u\n",
> -				   hf->echo_id);
> -			goto resubmit_urb;
> +			if (net_ratelimit())
> +				netdev_err(netdev,
> +					   "unexpected unused Echo ID (echo_id=3D%u (0x%08x))\n",
> +					   hf->echo_id, hf->echo_id);
> +
> +			goto check_overflow;
>  		}
> =20
>  		skb =3D dev->can.echo_skb[hf->echo_id];

[Severity: High]
Can gs_usb_receive_bulk_callback() still reach this echo and RX path on a
stopped or detached netdev?

Earlier in this series, commit "can: gs_usb: gs_usb_get_gs_can():
consolidate validation of struct gs_can" moved the
!netif_device_present(netdev) || !netif_running(netdev) check into
gs_usb_get_gs_can(), but omitted return NULL inside the branch:

drivers/net/can/usb/gs_usb.c:gs_usb_get_gs_can() {
	...
	if (!netif_device_present(netdev) || !netif_running(netdev))
		netdev->stats.rx_dropped++;

	return dev;
}

On a multi-channel adapter, the shared RX URBs stay active while another
channel is up, so a stopped or closing channel continues through
gs_usb_receive_bulk_callback().  This can race with gs_can_close()
resetting dev->tx_context[] and flushing dev->can.echo_skb[] (risking a
use-after-free or double free), queue SKBs into dev->offload.skb_queue
while NAPI is disabled, and overwrite dev->can.state from
CAN_STATE_STOPPED.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214-b4-gs_usb-=
fixes-part2-v3-0-1844aebdb3da@pengutronix.de?part=3D6

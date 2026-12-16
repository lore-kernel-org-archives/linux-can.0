Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425570;
	b=f+393YmlN3IJPM+RS2QYdCsh8zuy5rleGifuWzrINGPz07rn2W2/GvDI7S84d96h6cTr
	 dG1RJja8Cqw23WxiHp6a5NcH7Z243Z003QzbhtRHGFfXbKViJI8VdwbTrrvGW75S8zdq3
	 opLLkVW61gdhK+PMibW4C3hFNdXA/hrl+6ol7XmcnZPu/XkjWRS7jqWPMveP/wNREGYWF
	 d8EUWcT+x21pI9gCvzR1IisO/cUOkI8lP3HZTs7wfd2uz95XvLsU99wR05dutaZ/7Ymwx
	 HrZ/M2f2p5LbRcQMI0vsDVll4bHzgJSMtApHL3ICR/YENBpGtgDAaC8Nyl/xZ5+g4/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425570;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=+9dVAVKxZR9sCVR6oDEnis7c/zTOELhWg/CMRqTahzM=;
	b=5HgIKsZd5pRucmp3Bg1I/2VBmksplK2I+1abBcwTQp2WgLEi1TCsA3Occ2Tu96lBiABn
	 dDwVKFiqJenBX/uCUfZpzaTgZEimPAyJmZtR0lbmt2O9Xi53YP+5U9i8Zo/tADI7EQSP/
	 VmmMS1RgoLWrHAzVFxXUVcDc49gbxxtCx++aGVVUZDmGPHnUBrHi+XPaWyZWCgpTsQSGl
	 t6VHCop0NF2gOGQFrxwz/c5TluNI/YQO3Jjci5a3hDozTO5r2wIvpiSTJrskJYy6uitmP
	 o2uq3xgiWzcfN1C6www/Z6Ob/W8+tFxnKDjxEaT3LJXhp7TtBuuHNM58Tr4RWet5/mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xfru0kn3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20603606A329
	for <linux-can@vger.kernel.org>; Wed, 16 Dec 2026 12:52:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xfru0kn3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 978FB1F00936;
	Wed, 16 Dec 2026 12:52:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797425570;
	bh=+9dVAVKxZR9sCVR6oDEnis7c/zTOELhWg/CMRqTahzM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Xfru0kn3GD4yGbRP99rteuwygk0jPInMmCudj7vj8ULxvEPUQ/RVNlJNd284xod/r
	 c3zYaKbM0frrZho0vcSdqy7lwSGptZSw/LJjYNdtc+WseV+9CVLnbTQZ85Qjy+FDte
	 mo9k4pFFa6bvG8VExSRsdyuXcQC+Y/86S9A1w7O0N4mUjBS+lNq0PUidj3gG8kZhAi
	 w4j1VYxud7whSJJAoYXqQboU5VRk7ci3llKm08nvrDBZRCS9hA6j3bTgtnP+2KIkgS
	 z6utqpPthV3xqsU6Ab3CQQoZqPAN3UXa57boZNzQI1VZtb2bLFxPclwbHItTsq4ZiR
	 vUGlT9KXwzxvg==
Subject: Re: [PATCH can-next v3 2/8] can: gs_usb:
 gs_usb_host_frame_header_valid(): drop CAN frames with invalid DLC
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: mailhol@kernel.org, max@schneidersoft.net, wg@grandegger.com,
 kernel@pengutronix.de, linux-can@vger.kernel.org, kuba@kernel.org
Date: Wed, 16 Dec 2026 12:52:49 +0000
Message-ID: <179742556915.3133.731436649626743969@kernel.org>
In-Reply-To: <20261214-b4-gs_usb-fixes-part2-v3-2-1844aebdb3da@pengutronix.de>
References: <20261214-b4-gs_usb-fixes-part2-v3-2-1844aebdb3da@pengutronix.de>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] This fix opens a new path where a frame whose length was never
  checked reaches the HW-timestamp read, which allows an out-of-bounds…

--

can: gs_usb: gs_usb_host_frame_header_valid(): drop CAN frames with invalid DLC

This commit adds gs_usb_host_frame_header_valid() to check the header of
a received struct gs_host_frame. RX frames with a DLC above 0xf are now
dropped with an error message. When this check fails, the code jumps to
check_overflow so the RX overflow flag is still handled.

> diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
> index 56325a38875c0..7bfe043337ef2 100644
> --- a/drivers/net/can/usb/gs_usb.c
> +++ b/drivers/net/can/usb/gs_usb.c

[ ... ]

> @@ -685,6 +717,9 @@ static void gs_usb_receive_bulk_callback(struct urb *urb)
>  	if (!netif_running(netdev))
>  		goto resubmit_urb;
>  
> +	if (!gs_usb_host_frame_header_valid(dev, &hf->header))
> +		goto check_overflow;
> +
>  	minimum_length = gs_usb_get_minimum_rx_length(dev, hf, &data_length);
>  	if (urb->actual_length < minimum_length) {
>  		stats->rx_errors++;

[Severity: High]
Can this goto lead to an out-of-bounds read of the RX buffer?

Before this patch, check_overflow could only be reached once the
actual_length >= minimum_length check had passed. With the new jump, the
only length check left in gs_usb_receive_bulk_callback() is
actual_length >= sizeof(hf->header), which is 12 bytes.

The device controls the overflow flag, so the check_overflow block still
hands this unvalidated frame to gs_usb_rx_offload():

check_overflow:
	if (hf->flags & GS_CAN_FLAG_OVERFLOW) {
		...
		gs_usb_rx_offload(dev, skb, hf);
	}

When GS_CAN_FEATURE_HW_TIMESTAMP is set, gs_usb_rx_offload() calls
gs_usb_set_timestamp(). That function reads the timestamp at an offset
selected by the device-controlled FD flag, with no length check:

	if (hf->flags & GS_CAN_FLAG_FD)
		timestamp = le32_to_cpu(hf->canfd_ts->timestamp_us);
	else
		timestamp = le32_to_cpu(hf->classic_can_ts->timestamp_us);

When no channel is FD-capable but HW timestamps are supported,
gs_usb_probe() sets hf_size_rx to 24 bytes:

	hf_size_rx = struct_size(hf, classic_can_ts, 1);

Consider a 12-byte frame with echo_id == GS_HOST_FRAME_ECHO_ID_RX,
can_dlc > 15, and flags = GS_CAN_FLAG_FD | GS_CAN_FLAG_OVERFLOW. It would
fail the new header check, jump to check_overflow, and then read
canfd_ts->timestamp_us at offset 76 of a 24-byte kmalloc() buffer.

Before this patch, the same frame went to resubmit_urb. Its
minimum_length is struct_size(hf, canfd_ts, 1), which is 80 bytes, so it
always failed the length check.

When the buffer is big enough (hf_size_rx of 80 bytes), the timestamp is
still read from bytes past actual_length. The buffer from kmalloc() in
gs_open() is not zeroed, so those bytes are stale data from an earlier
transfer, or uninitialized heap on the first URB. That value is then
attached to the error skb as a hardware timestamp, which userspace can
read through SO_TIMESTAMPING.

The later patches in this series seem to widen this. "can: gs_usb:
gs_usb_get_rx_data_length(): new function decode the RX'ed data length"
also sends short reads (data_length < 0) to check_overflow. "can: gs_usb:
gs_usb_host_frame_header_valid(): new function to validate the host frame
header" and "can: gs_usb: gs_usb_host_frame_header_valid(): drop invalid
CAN error frames" send out-of-range echo IDs and FD-flagged error frames
there as well. Meanwhile check_overflow still calls
gs_usb_rx_offload(dev, skb, hf) unconditionally.

Would it work to validate the frame length before any jump to
check_overflow? Alternatively, check_overflow could skip the timestamp
read when the frame length has not been validated.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261214-b4-gs_usb-fixes-part2-v3-0-1844aebdb3da%40pengutronix.de

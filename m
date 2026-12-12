Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797093807;
	b=GRyZAdibZBB5UJZ7+gXJgGh3WW8yhlfWkC2GTZnGKV200D9oR7bysg6POIByse/4wd+X
	 wGo8rSP9J6wjKlbV8kpPP9jjuqv6XJWzNObbnERqjjblm/6QTVVVXUH7nWuh0NhNY5z+f
	 rR5hwaJoiL2GxAOLJ7puhHrcp5eXjTJE6iqaNSCHDRv3QGjNHWRE8jf6IpafoZhPjTL4w
	 3tL4PGqZVXRqTCjt0Aw4jsHS/2UfAcIRQChONYCFNltG4RfPiYCmxV83JNdHBrcvbY1i2
	 WAOLlNuoGLoyoSc6NhwEG8SOkM4EZ6GoVyCsImid3CB74leu2Psfx9kA22UpphpYMIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797093807;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ySuyBVWNtn6Ryis9P3Q4DrfoNQKP7CzsXvzmLEa471E=;
	b=vIwNQ10x05K1+/5O+rLsIaz7WbasWd5uZqmfNjoeA/miWKs66irRlP8qBmpvKfYSC3jp
	 jrUjorQxy3xcUJV/tC0KIfRJP4L2xkiK6mqbc4kJ5SEGndcfj3eOOr3XHYb5z5iFGi0JU
	 s6+LUIosQJBDD11b82GdRagoX9UltTTuOHPw8q/sAaZz8b063YwQMVE4sj2UDCXOUp1pu
	 cbydoBuQUWKuHOHN1/BhZuMbPumMdEsHjGWf597VYdRyJs3iC4wLvRCFwIblL4UziYr5x
	 A16lMVFyDMDV1H0C3OLq+QCqirrrx0G8D8vZH1jzRDi/kbm1pUC3RNw8A6GpnJwizug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pf1dG1Ec;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10252606A31A;
	Sat, 12 Dec 2026 16:43:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pf1dG1Ec
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30D771F00936;
	Sat, 12 Dec 2026 16:43:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797093806;
	bh=ySuyBVWNtn6Ryis9P3Q4DrfoNQKP7CzsXvzmLEa471E=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Pf1dG1EcV53GS0qxULx8TRt6mqmN3C72pf94THHGabXJvj8NNdJeECwJYMo7Coyl5
	 vcfkXj/8jYfJY0XpFtYokaD6vUWdDY4tTWpd1he+1H4RvaQa0ZOlVNTdg5uMDf3HoB
	 c6e50GwVYo4DKCV20UWFKboP28VX57iFy5p60U0u3IASBew8QLhHyL6GPnO+DfwPXy
	 dE7o15nIRUQhCO6eqD513PBvIriPqtOoAb/GBv7B17H4I3Yc7MHnoTGsZ3xAQ18lS4
	 ajpr8aI2G58LlPY1pvhMtULvWGk6Kruotao6qEskH5/GiXxx9Kxrb/kejlr+baSEPp
	 lG8A4XtIgzOFg==
Subject: Re: [PATCH net-next 07/15] can: gs_usb:
 gs_usb_host_frame_header_valid(): drop invalid CAN error frames
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net,
 kernel@pengutronix.de
Date: Sat, 12 Dec 2026 16:43:25 +0000
Message-ID: <179709380574.3148.15025937306719011413@kernel.org>
In-Reply-To: <20261211164003.4117333-8-mkl@pengutronix.de>
References: <20261211164003.4117333-8-mkl@pengutronix.de>
X-sashiko-severity: Medium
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

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In drivers/net/can/usb/gs_usb.c,
  gs_usb_host_frame_header_valid() now rejects every RX error frame…

--

can: gs_usb: gs_usb_host_frame_header_valid(): drop invalid CAN error frames

This commit makes gs_usb_host_frame_header_valid() reject RX CAN error
frames that have a DLC other than CAN_ERR_DLC, that have the RTR flag set,
or that have the CAN-FD flag set. When that happens, the URB is
resubmitted. Because this check now exists, the data_length guard in
gs_update_state() is removed.

Link: https://patch.msgid.link/20261208-b4-gs_usb-fixes-part2-v2-7-8ea2abd349a5@pengutronix.de

> diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
> index 54130a0b5f5ab..4b14c6fcb5d69 100644
> --- a/drivers/net/can/usb/gs_usb.c
> +++ b/drivers/net/can/usb/gs_usb.c

[ ... ]

> @@ -677,7 +678,44 @@ static bool gs_usb_host_frame_header_valid(const struct gs_can *dev,
>  		return false;
>  	}
>  
> -	return true;
> +	if (!(header->echo_id == GS_HOST_FRAME_ECHO_ID_RX))
> +		return true;
> +
> +	/* checks for RX'ed (non-echo) CAN frames */
> +
> +	if (header->can_id & cpu_to_le32(CAN_ERR_FLAG)) {
> +		if (header->can_id & cpu_to_le32(CAN_RTR_FLAG)) {
> +			if (net_ratelimit())
> +				netdev_err(netdev,
> +					   "invalid RTR flag in CAN error frame\n");
> +
> +			valid = false;
> +		}
> +
> +		if (header->can_dlc != CAN_ERR_DLC) {
> +			stats->rx_length_errors++;
> +
> +			if (net_ratelimit())
> +				netdev_err(netdev,
> +					   "invalid DLC in CAN error frame (can_dlc=%u, expected_can_dlc=%u)\n",
> +					   header->can_dlc, CAN_ERR_DLC);
> +
> +			valid = false;
> +		}
> +
> +		if (header->flags & GS_CAN_FLAG_FD) {
> +			if (net_ratelimit())
> +				netdev_err(netdev,
> +					   "invalid CAN-FD flag in CAN error frame\n");
> +
> +			valid = false;
> +		}
> +	}

[Severity: Medium]
When this returns false, gs_usb_receive_bulk_callback() jumps straight to
resubmit_urb:

    if (!gs_usb_host_frame_header_valid(dev, &hf->header))
        goto resubmit_urb;

Does this also throw away state information that never depended on the
payload?

In gs_update_state(), the CAN_ERR_RESTARTED and CAN_ERR_BUSOFF transitions
are decided from can_id alone:

    if (hf->can_id & cpu_to_le32(CAN_ERR_RESTARTED)) {
        dev->can.state = CAN_STATE_ERROR_ACTIVE;
        can_stats->restarts++;
    } else if (hf->can_id & cpu_to_le32(CAN_ERR_BUSOFF)) {
        dev->can.state = CAN_STATE_BUS_OFF;
        can_stats->bus_off++;

Before this patch, these branches ran for any DLC. The old data_length > 1
guard only protected the CAN_ERR_CRTL branch, which reads
classic_can->data[1].

With the early reject, take a bus-off or restart error frame that has
can_dlc != 8 or has RTR set. It no longer updates dev->can.state or the
bus_off and restarts counters, and it is not delivered to userspace.

The check_overflow block in gs_usb_receive_bulk_callback() is skipped as
well. A GS_CAN_FLAG_OVERFLOW indication in such a frame's header does not
increment rx_over_errors and does not generate a CAN_ERR_CRTL_RX_OVERFLOW
error frame.

The commit message names candleLight, CANtact Pro, cannectivity and the
original Geschwister Schneider firmware as conforming. gs_usb_table also
binds CES CANext FD, ABE CANdebugger FD and Xylanta SAINT3. Has the
firmware on those devices been checked too?

If any of them sends a bus-off error frame with a different DLC, the
kernel's view of the controller state would no longer match the device.

Could gs_update_state() still be called for the transitions that depend
only on can_id? Alternatively, could the commit message mention that state
tracking and overflow reporting are lost for these frames?

The follow-up commit "can: gs_usb: gs_usb_host_frame_header_valid(): drop
CAN frames with invalid DLC" keeps the same early reject path, so the
behaviour is the same at the end of the series.

> +
> +	if (!valid)
> +		stats->rx_errors++;
> +
> +	return valid;
>  }

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261211164003.4117333-2-mkl%40pengutronix.de

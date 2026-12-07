Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610842;
	b=bZ9f1arF9aAKkYnRfWFIbZYuCYCivYrHQTSbnlbBmL8oID0F+UGpNM/g7nWAxopGuTzp
	 1niT0bY0hTVblaHh535osGcFzmuL+Alw/3OjmMMV0kwccEr7IDK4ZcEbtcjEQkvHrK+zg
	 lTGCiquS2AJ14e0H580iy4+dZMRC+hs/yhJrlZ587qL1LQwJU3ZhtHiCo9aVaR/MM6Mf3
	 3f1co3lL4mpsHbdk/6/gLYoWaSwfni1cWPHpwiVnLhK6RuIn+5tbN6ltIiTBpu+kS+K48
	 kwTwDutkMOJalD8B6L6vVTFj7gYaerdloGxPqwPf3+O5aw1q8ySSXEbzvYW786Phd6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610842;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ynpp6ByrDC+Ru7wRMAp2wn0pnsU+uWiDChixNkyzduM=;
	b=aMrRGDpZRA/tlF0+F88BfuVBw4y5ifdwTVZiTBP7eZHyKFzsguy9kbwhCTRt9Nz0srh+
	 ADibbieQNAikOZ5IUEFXHQ2OfDBwKpHZ07SOGNo7rrsaNs1jPIL6udPqqB8shzS4pR5zr
	 jWDl0s14e4ecnkwRIIOxDWfz6qubGlvEA0t9pjKjMlg83Od8b7IzDrWSxnaPnelYMUk4c
	 lL+i6Snnutoc2j8E8emaSvCncr7Ek10yYtpEcUKMGS7sRvPFR0vmRILiAewCC3uHdYY85
	 Mz45UKFTDnd0zNO4C/c291vHQ8aNxAYUdgY+kK4Nmwu4vCraaTG3UrV0tuegn21BdIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H3K1for9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64FE4606A31F
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 02:34:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H3K1for9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C1E3D1F00936;
	Mon,  7 Dec 2026 02:34:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796610842;
	bh=Ynpp6ByrDC+Ru7wRMAp2wn0pnsU+uWiDChixNkyzduM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=H3K1for963If90SzcQLkGVzzjI4GeypvpLoAF3/+jSggxDWp3ORuNSqsSjkz5/9TH
	 T5eEvM8/kdzGz7UvqCDzb5dI8l80SaaUmIHB75KMW0W1f6H1IJrYLw7p6PMRYYzNSG
	 FDnMnqEycujB941jh6KGHBEmoPKOqbs7c3QxqnVREanTeXxE5FUXNNbtlcerdxsVvO
	 8Qer0Bw+mdbnzFzcStt+TzpVE6hOJHHHXMiF1e0FPn2UkaMbLXtEm9NtjJFq/tYnhf
	 blKW+Etr3ffQaJeg6RLdZml26uO1g4bDjEzeNJW0i+gWDpNMJvf+7a9cxsk7jAg9nm
	 Hry2L0uyP8ggg==
Subject: Re: [PATCH can-next v6 12/24] can: isotp: ignore
 CAN_ISOTP_CHK_PAD_DATA without CAN_ISOTP_RX_PADDING
From: netdev-bot+sashiko@kernel.org
To: socketcan@hartkopp.net
Cc: linux-can@vger.kernel.org, mkl@pengutronix.de, sashiko-bot@kernel.org,
 zihanx@nebusec.ai, o.rempel@pengutronix.de, kuba@kernel.org
Date: Mon, 07 Dec 2026 02:34:01 +0000
Message-ID: <179661084128.3144.7898609737805882841@kernel.org>
In-Reply-To: <20261205-getsockopt-memcg-isotp-v6-12-9d42c52a90df@hartkopp.net>
References: <20261205-getsockopt-memcg-isotp-v6-12-9d42c52a90df@hartkopp.net>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] check_pad() in net/can/isotp.c fixes a bug that dates back to
  commit e057dd3fc20f ("can: add ISO 15765-2:2016 transport protocol"),…

--

can: isotp: ignore CAN_ISOTP_CHK_PAD_DATA without CAN_ISOTP_RX_PADDING

This patch changes check_pad() in net/can/isotp.c. When
CAN_ISOTP_CHK_PAD_DATA is set without CAN_ISOTP_RX_PADDING and without
CAN_ISOTP_CHK_PAD_LEN, check_pad() now ignores the flag, as
iso15765-2.rst documents. Before this, it rejected every received frame
with EBADMSG.

> Ignore CAN_ISOTP_CHK_PAD_DATA without CAN_ISOTP_RX_PADDING in this case
> as well, as documented. This only affects a flag combination that has
> never been able to receive any PDU. Therefore the patch has no Fixes tag.

[Severity: Low]
Should this patch carry a Fixes: tag after all?

The branch being changed has been there since check_pad() was added:

Fixes: e057dd3fc20f ("can: add ISO 15765-2:2016 transport protocol")

On older kernels, this flag combination still reaches check_pad() from
isotp_rcv_sf(), isotp_rcv_cf() and isotp_rcv_fc(), because
ISOTP_CHECK_PADDING includes CAN_ISOTP_CHK_PAD_DATA:

net/can/isotp.c:isotp_rcv_sf() {
    ...
	if ((so->opt.flags & ISOTP_CHECK_PADDING) &&
	    check_pad(so, cf, pcilen + len, so->opt.rxpad_content)) {
    ...
}

On those kernels, SFs and the last CF are still dropped with EBADMSG,
and every FC still aborts the transmission.

The commit message shows the change carries no regression risk. It does
not show that stable kernels are free of the mismatch with the
documentation.

Documentation/process/submitting-patches.rst asks for a Fixes: tag when
a patch fixes a bug introduced by a specific commit. Would adding it,
and possibly Cc: stable, let the documented behaviour reach stable
branches?

> diff --git a/net/can/isotp.c b/net/can/isotp.c
> index 01079ce4fa458..bf2f29500ade9 100644
> --- a/net/can/isotp.c
> +++ b/net/can/isotp.c
> @@ -435,8 +435,8 @@ static int check_pad(struct isotp_sock *so, struct canfd_frame *cf,
>  		if (so->opt.flags & CAN_ISOTP_CHK_PAD_LEN)
>  			return check_optimized(cf, start_index);
>  
> -		/* no valid test against empty value => ignore frame */
> -		return 1;
> +		/* no rx padding content => ignore CAN_ISOTP_CHK_PAD_DATA */
> +		return 0;
>  	}
>  
>  	/* check datalength of correctly padded CAN frame */

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df%40hartkopp.net

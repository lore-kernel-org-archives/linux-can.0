Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787163;
	b=PpvT7G71k/ZGCBamlnSBkkHdEJ3YqGPhpxVV7Zpy4nhc+8JLy8CXEJFdqVBMXn30R8nQ
	 +CiqMnsgz8IRIW8hdn4BYy9JqNoW29u9aCIIgdqsE98Vz9CWXgqQXR0q6spbMqTc3u1HI
	 sE2k4tgovMlxznMCX2pNVBz0Z2LVhWfP7fIS5nng1X55H3hRTl4gaQm2bSmI2VEXVLc/q
	 qB744YtzQ7pBd2AllmCPbtS+sCbIrDG/o9ZM9iSMGjyMKbXcTYxWlX+OoD9JYlkmW0hvh
	 Mkz1Zv0wvx4L1zFiBaDLoI+dR94wlvYiqJqUARbqlxJGwk7YCPzs15Dja/3xEgj+x8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787163;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=8Bi/rg9RiabVLHxaFpKa089ZowEUQiOEKZaLvCLesAU=;
	b=4zWkHlsxq6vfKvmXXpTnPxvYxjB37VYhed/6wIhMUSjGTOm6S7W3j+CZi4kC0yp44Ni7
	 RkI5dRY3ffI1J0YvyxHzDiIrU8yeT/nZCOo0X1AesTiNekSDop7xwzK5qOzR+rrJKGXo5
	 so20E9YVZB7HUxhj080h10Ft7z2pczfXT236WDOQpEKoYvVyAFHVEE9wkXVincvnYBylK
	 emZ0tKKF2xfRJo+O6PtFp78NXabYItWMmM0Q0CUzbohTaxzJC0vFP1NygOjJhiWSaXNx9
	 N5tMfnwD9xibBHrjeyAJpRqX0I0Wn7Tib2/GZ61V+WirCkTEJGKggOb5P2HnpPjloAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eHISE88X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5FC0606A31D
	for <linux-can@vger.kernel.org>; Wed,  9 Dec 2026 03:32:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eHISE88X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F6B61F0092B;
	Wed,  9 Dec 2026 03:32:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796787163;
	bh=8Bi/rg9RiabVLHxaFpKa089ZowEUQiOEKZaLvCLesAU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=eHISE88XsAm0oOMgPRKgkz0Z/15ycazeb8Cm9pT9J0GNkDbdF/wiDMuhhLxY4NeBd
	 uqUf9Rt9bLm25iVaQrBl4NUb1jqFkzZFSRyWJ/0E2J/DP7+qH9+PAZWyAxOe0AnRKe
	 1LkgrcFemSFYH7fMEW0ojndbBYGeFr3J6xa1vl/bF2wn/2PIvtano+PnLZQfn4CeaG
	 ZNdWjZSLn8I8sSr95vEZ/nC5JE6RrpHxV33iwVLhBcIinw0Vvw4BexTyHWShX/+sIl
	 5aIKFi4GdSpuxx3e+Am3d4+IP3XrlkK/qtRje318N50tDHPoRwznTNxDMRifvdtHqi
	 8JzxfpLKfwcCg==
Subject: Re: [PATCH can-next v7 07/24] can: isotp: limit the frame
 transmission time to the N_As/N_Ar timeout
From: netdev-bot+sashiko@kernel.org
To: socketcan@hartkopp.net
Cc: linux-can@vger.kernel.org, mkl@pengutronix.de, kuba@kernel.org
Date: Wed, 09 Dec 2026 03:32:42 +0000
Message-ID: <179678716256.3144.8171221060575774955@kernel.org>
In-Reply-To: <20261207-getsockopt-memcg-isotp-v7-7-7f0eff3b5354@hartkopp.net>
References: <20261207-getsockopt-memcg-isotp-v7-7-7f0eff3b5354@hartkopp.net>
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

- [Medium] The patch makes setsockopt(SOL_CAN_ISOTP, CAN_ISOTP_OPTS) in
  isotp_setsockopt_locked() (net/can/isotp.c) return -EINVAL for…

--

can: isotp: limit the frame transmission time to the N_As/N_Ar timeout

This commit makes setsockopt(CAN_ISOTP_OPTS) return -EINVAL for frame_txtime
values above the ISO 15765-2 N_As/N_Ar timeout of 1 s. The check runs before
the options are applied. The unit and the new limit are also documented in
isotp.h and iso15765-2.rst.

> diff --git a/net/can/isotp.c b/net/can/isotp.c
> index e10f4f7bf7116..d327b56333a07 100644
> --- a/net/can/isotp.c
> +++ b/net/can/isotp.c

[ ... ]

> @@ -1747,6 +1748,11 @@ static int isotp_setsockopt_locked(struct socket *sock, int optname,
>  		if (hweight32(opt->flags & ISOTP_ALL_BC_FLAGS) > 1)
>  			return -EINVAL;
>  
> +		/* frame_txtime must not exceed the N_As/N_Ar timeout */
> +		if (opt->frame_txtime != CAN_ISOTP_FRAME_TXTIME_ZERO &&
> +		    opt->frame_txtime > ISOTP_MAX_FRAME_TXTIME_NS)
> +			return -EINVAL;
> +
>  		memcpy(&so->opt, opt, sizeof(*opt));

[Severity: Medium]
Could this break existing userspace that passes a frame_txtime between
1000000001 and 0xFFFFFFFE ns to CAN_ISOTP_OPTS?

Until now those values were accepted and applied. The new check in
isotp_setsockopt_locked() sits before the memcpy(), so the whole
struct can_isotp_options gets rejected. That means none of these are
applied either:

  flags (padding, addressing, broadcast modes)
  ext_address
  txpad_content / rxpad_content
  rx_ext_address

One example of a possible user is the frame_txtime command-line option of
the can-utils isotpsend/isotptun tools. Any unprivileged user can open a
CAN_ISOTP socket and reach this path. The commit message also gives no
evidence that nobody sets frame_txtime above 1 s today.

Is there a functional reason for the 1 s bound? frame_txtime is only added
to so->tx_gap, in isotp_rcv_fc() and in the CF broadcast path of
isotp_sendmsg(). The echo timeout is cancelled before the gap wait starts:

net/can/isotp.c:isotp_rcv_echo() {
    ...
	/* cancel local echo timeout */
	hrtimer_cancel(&so->echotimer);
    ...
	/* start timer to send next consecutive frame with correct delay */
	hrtimer_start(&so->txfrtimer, so->tx_gap, HRTIMER_MODE_REL_SOFT);
    ...
}

isotp_txfr_timer_handler() only restarts the echotimer when the next CF is
sent. So a gap longer than 1 s never triggers the N_As/ECOMM timeout.

The later commit "can: isotp: add N_Ar timeout monitoring for FC" says
that frame_txtime "only remains in use as an extension of the STmin value
for the gap between the consecutive frames".

The same or larger gaps can also still be set through CAN_ISOTP_TX_STMIN
together with CAN_ISOTP_FORCE_TXSTMIN, and that value is not checked:

	case CAN_ISOTP_TX_STMIN:
		so->force_tx_stmin = *(const u32 *)val;
		break;

The commit message recommends this route itself. With that in place, what
does the new frame_txtime limit protect? Would it be better to keep
accepting the old range, so that existing CAN_ISOTP_OPTS callers don't
start getting -EINVAL?

> diff --git a/include/uapi/linux/can/isotp.h b/include/uapi/linux/can/isotp.h
> index bd990917f7c43..a2e5aa6f9e82d 100644
> --- a/include/uapi/linux/can/isotp.h
> +++ b/include/uapi/linux/can/isotp.h
> @@ -74,6 +74,7 @@ struct can_isotp_options {
>  
>  	__u32 frame_txtime;	/* frame transmission time (N_As/N_Ar)	*/
>  				/* __u32 value : time in nano secs	*/
> +				/* max. 1 s (N_As/N_Ar timeout)		*/

This comment changes the documented uAPI contract of frame_txtime for
values that were accepted before, so the same question applies here.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354%40hartkopp.net

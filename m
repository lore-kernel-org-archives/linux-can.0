Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850651;
	b=HPsI6BeEaccRGhK1ixEpQ3onl1i8P0AiBJwRdlkaaVyYmk+GxGBWUFQ1IoW+zg+BwB0K
	 QWKit5ohB+pD+KKUz8kMgDzfPdfiFjDjIo8IYoKViYKVPkka8eMXFj3AwU+Jd4Malr5kM
	 kVFPL7gAtN+c5XcH2wtOSEiL7FgrQZ2ex7lvh/YR2pf+4JNFRCS9H3Nn8Pc5I+ku4fjRF
	 q/0lIvkXHp3aEtyi+tRjJ0khcv/aXeIUrFotVIhxOObh554oQ6Idz05FKlEN1YeTMi16J
	 H/gRPM1UZqQoQeaWVedDTSWlAdbjuy6MiU9D8l1iFAOwsc5gXmt657YT7vbLMOb7SkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850651;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=y2f26eDZGXUP6su5plKGiZcYTmFrhGpOYM17cHObjok=;
	b=mRqchor8LcNJzDU7wH/xU1GPbmxw3LLucoYiJVSGWZgIA++9aNqo7kA93jtxKc1CL2uN
	 SO2sYCVdL9DBGO7P9ZZ8Agc1g47rv84BnlLixxFDpX02pQnBQ2EiuXROIuD34dHa6AFYt
	 MPrelO9byyR7EoH72u3gS+mJSwsqTFGYkr5HwgdJILV9YwwSoDJI8ibaKwMrTf8zHL6Ps
	 5gnokgX99y8Dp2cKPpF07eSrMqqBWF4idBB41cRGPq1x+vfyfD/YOE48w21Wp9iPHTldc
	 u8+fZmacKSsWdxr6jzzJ57yB8bAaFczDK8tDAXPo3/0KW6N0Opq8dOGP31WxdRlnbYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BAmqj65m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C3A8606A32D;
	Wed,  9 Dec 2026 21:10:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BAmqj65m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA52D1F00936;
	Wed,  9 Dec 2026 21:10:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796850651;
	bh=y2f26eDZGXUP6su5plKGiZcYTmFrhGpOYM17cHObjok=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=BAmqj65m65kHsXYfNGpZ059HucDWZATvETVno+TbaP7agznhOFZZIWHRKQ18HXuyS
	 dSd5o46Pn/sz3JpGGaUmtwkpyrWKith9OM0yJfB0Wzn8cGrqU8nJIwpbpwZNJB8C4g
	 q6MeBV1oeboRyTI399gbwYMEZB5v5Kiwz3VOtgGUwiQi7+XHbil8+9XYEtXmPe3U5v
	 MMkH9zwhi7Tpxc43/XZMW8GPihzDS298S7qh7wbrhaq6RCiNJTZ/rklVmrrbw46ow3
	 PHKTJICQcJu1n3JIh2OEOHXLVGoi3ZLx4YnqvIQyxicg+w3YBfEobMAvWNrI4MENZC
	 Fe0vYtr+9RFag==
Subject: Re: [PATCH net-next 28/33] can: isotp: introduce
 isotp_invalid_canid() to verify proper CAN-IDs
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net,
 kernel@pengutronix.de
Date: Wed, 09 Dec 2026 21:10:50 +0000
Message-ID: <179685065022.3148.17376712947265086740@kernel.org>
In-Reply-To: <20261208203310.3507667-29-mkl@pengutronix.de>
References: <20261208203310.3507667-29-mkl@pengutronix.de>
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

- [Low] The commit is labelled a refactor ("Move duplicated code into a
  separate function as preparation for the CAN XL support"), but it also…

--

can: isotp: introduce isotp_invalid_canid() to verify proper CAN-IDs

This commit moves the duplicated CAN-ID sanitizing code in isotp_bind()
into a new helper, isotp_invalid_canid(), to prepare for CAN XL support.
It also moves the rx CAN-ID check into the so->conf_lock section. That
check depends on the broadcast flags, and a concurrent setsockopt() can
change them on an unbound socket.

Link: https://patch.msgid.link/20261208-getsockopt-memcg-isotp-v8-19-9048c0f3919d@hartkopp.net

> diff --git a/net/can/isotp.c b/net/can/isotp.c
> index d625172612ff4..e2badaffb6ced 100644
> --- a/net/can/isotp.c
> +++ b/net/can/isotp.c

[ ... ]

> @@ -1611,28 +1628,10 @@ static int isotp_bind(struct socket *sock, struct sockaddr_unsized *uaddr, int l

[ ... ]

> -	/* sanitize rx CAN identifier (if needed) */
> -	if (isotp_register_rxid(so)) {
> -		if (rx_id & CAN_EFF_FLAG)
> -			rx_id &= (CAN_EFF_FLAG | CAN_EFF_MASK);
> -		else
> -			rx_id &= CAN_SFF_MASK;
> -
> -		/* give feedback on wrong CAN-ID value */
> -		if (rx_id != addr->can_addr.tp.rx_id)
> -			return -EINVAL;
> -	}
> -
>  	if (!addr->can_ifindex)
>  		return -ENODEV;
>  
> @@ -1656,10 +1655,21 @@ static int isotp_bind(struct socket *sock, struct sockaddr_unsized *uaddr, int l
>  		goto out;
>  	}
>  
> -	/* ensure different CAN IDs when the rx_id is to be registered */
> -	if (isotp_register_rxid(so) && rx_id == tx_id) {
> -		err = -EADDRNOTAVAIL;
> -		goto out;
> +	/* check the rx CAN identifier when it is to be registered.
> +	 * The flags are read under so->conf_lock as setsockopt() may
> +	 * change them until the socket is bound.
> +	 */
> +	if (isotp_register_rxid(so)) {
> +		if (isotp_invalid_canid(rx_id)) {
> +			err = -EINVAL;
> +			goto out;
> +		}

[Severity: Low]
The code change here looks correct, but should the commit carry a Fixes:
tag?

The commit message presents this as preparation for CAN XL support, and
the locking change is only mentioned under "While at it". It does fix a
real race, though.

Before this patch, isotp_bind() called isotp_register_rxid(so) before
mutex_lock(&so->conf_lock), and that result decided whether rx_id was
sanitized. The flags were then read again under conf_lock to decide
whether to call:

    err = can_rx_register(net, dev, rx_id, SINGLE_MASK(rx_id),
                          isotp_rcv, sk, sock_i_ino(sk), sk);

isotp_setsockopt_locked() only refuses option changes once the socket is
bound:

    if (so->bound)
        return -EISCONN;

That means a concurrent setsockopt(CAN_ISOTP_OPTS) could clear
CAN_ISOTP_SF_BROADCAST or CAN_ISOTP_CF_BROADCAST between the two reads.
An rx_id that was never sanitized would then be registered.

One example is an SFF id above 0x7FF. Another is an id with CAN_ERR_FLAG
set; CAN_ERR_FLAG equals CAN_INV_FILTER, so the subscription becomes an
inverse filter and isotp_rcv() gets every frame except rx_id. The
rx_id == tx_id check could also be bypassed with ids that differ only in
bits that SINGLE_MASK() masks off.

Since this is a behavioural fix, could the message add a Fixes: tag for
the commit that put the rx_id sanitizing before the lock? Or could it say
explicitly why no Fixes: tag is needed, as other patches in this series
do (for example "As only ... there is no Fixes tag")?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208203310.3507667-2-mkl%40pengutronix.de

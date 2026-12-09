Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787169;
	b=OKCrcR4gsr0y4pAEQAa6kQ2m1B9yKEyHe6RI5rvO36WAI2/H+DrP8tvrYjnAeWBXy273
	 96YkrPygvG/H8HmLVx8g3Rl4CeOOFafuQIe8lf2CIt3DKaxOy1DE3IKG0NoMLxcFW164m
	 n/HmJf/bIaHfFSIqqoAAD+xYOlopykiTlP9ZO2ntqMBI7JaDAELH8Zq2Wm8sQEM/N+5iY
	 7jSAl+pP+mk2FrkevpALIC4tKoxE0Kjlo0TpA8tTfRe9w7XzDPAwAeyHh3M7vdS27w9jX
	 OGNzj9H3Wz+H9tGbiZ065I1K8WrbaZ342IG0RBQ9JKz+syNHKoUs9E5aVhb3ZM4V+YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787169;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CVKlzY59ouYqxs/9Bed5UcA16Bip07JubF5F+YKmt/0=;
	b=RwM/EEJfAJGotJdNC8MwoETgHjGTKmEOtvWrnQzBDzehlnbwxevWCs6YrU/uF7/WEP3z
	 2RhbwPxd+xm4/Md3nqXhxHu3JhOJuGl39WGGRnWY4blCqvgK8XrVEC3fue7Pi+h8g0bHZ
	 X8pj8lkTeU28AST5dMnit/DYFpHQMyV151OCuI+KZIRM5IQivZkeTFflUsacw6rMTKEkb
	 httbBm/kITu+gqeXoL7bQXCAKRRQgfuhvCe7pgrv3hq5ErDdLL6y17pqTS5M8GiM/rH4q
	 qpXxV32hJfJQfcYLcNr8eTZqBslFgh+F2yg8OIbbm1+rrFY4zuyu8Ow2SVf0GpJ5Lrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=em4fuuWz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A92D606A31D
	for <linux-can@vger.kernel.org>; Wed,  9 Dec 2026 03:32:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=em4fuuWz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C75F31F0092B;
	Wed,  9 Dec 2026 03:32:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796787169;
	bh=CVKlzY59ouYqxs/9Bed5UcA16Bip07JubF5F+YKmt/0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=em4fuuWzIkTAYK8OeHGfCeQ95fffd1/Ld4B1agybJedfKX7Q1SaIPalBS4aq71m5J
	 1JEiyLJenB0Jlz9/k9dsgSXVsngLBnH2ITGrmpPnnxb385IDD4zUaujc3uzFZzvbje
	 QkYo6rcaKqeYX10Wx9px+NARl738AB84pwwy94/6M8XfoAqpNybUuNmk/f1cTn3s0L
	 jQkNsYCQTBnY8S0FE+jCF+wJDViYiO8otPZ1yUc7jo6u98oaP7WaBAScrajj8FhpAv
	 9SdXfgDOhem29xJdtRU5S3ZOE2jjKFUq1hwylwbBq8Dmac6KMylKWDTSuLzts/fEaS
	 ZptBB/8+j9rHg==
Subject:
 Re: [PATCH can-next v7 24/24] can: isotp: introduce CAN_ISOTP_MIN_TX_DL
From: netdev-bot+sashiko@kernel.org
To: socketcan@hartkopp.net
Cc: linux-can@vger.kernel.org, mkl@pengutronix.de, kuba@kernel.org
Date: Wed, 09 Dec 2026 03:32:48 +0000
Message-ID: <179678716836.3144.3879134960734713618@kernel.org>
In-Reply-To: <20261207-getsockopt-memcg-isotp-v7-24-7f0eff3b5354@hartkopp.net>
References: <20261207-getsockopt-memcg-isotp-v7-24-7f0eff3b5354@hartkopp.net>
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

- [Low] The commit message overstates how far the conversion goes.

--

can: isotp: introduce CAN_ISOTP_MIN_TX_DL

This commit adds a separate CAN_ISOTP_MIN_TX_DL define (equal to
CAN_MAX_DLEN) to the isotp UAPI header. It uses the new define for TX_DL
and LL_DL related checks in isotp_rcv_ff() and isotp_sendmsg(), and keeps
CAN_MAX_DLEN for CAN_DL checks of CAN frames.

> Use CAN_ISOTP_MIN_TX_DL where a TX_DL or LL_DL value is checked and keep
> CAN_MAX_DLEN for the checks of the CAN_DL of a CAN frame.

> diff --git a/net/can/isotp.c b/net/can/isotp.c
> index adfa0bccfc134..fa0b8157aa1de 100644
> --- a/net/can/isotp.c
> +++ b/net/can/isotp.c

[ ... ]

> @@ -1259,7 +1259,7 @@ static int isotp_sendmsg(struct socket *sock, struct msghdr *msg, size_t size)
>  	}
>
>  	/* take care of a potential SF_DL ESC offset for TX_DL > 8 */
> -	off = (so->tx.ll_dl > CAN_MAX_DLEN) ? 1 : 0;
> +	off = (so->tx.ll_dl > CAN_ISOTP_MIN_TX_DL) ? 1 : 0;

[Severity: Low]
This isn't a bug, but is the commit message accurate about how far the
conversion goes?

The CAN_ISOTP_LL_OPTS case in isotp_setsockopt_locked() still checks the
user-supplied TX_DL value against CAN_MAX_DLEN:

net/can/isotp.c:isotp_setsockopt_locked() {
    ...
	if (ll->mtu == CAN_MTU &&
	    (ll->tx_dl > CAN_MAX_DLEN || ll->tx_flags != 0))
		return -EINVAL;
    ...
}

This is the same TX_DL > 8 comparison that this hunk converts in
isotp_sendmsg(). After the patch, the two identical comparisons use
different macros. That looks like the mix of intent the commit message
says it removes.

Should this check also use CAN_ISOTP_MIN_TX_DL? If it was left alone on
purpose because it bounds TX_DL by the Classical CAN frame size, could
the commit message say so?

There is a related but weaker case further down in isotp_sendmsg(). The
SF_DL ESC optimisation still uses CAN_MAX_DLEN:

	if (size <= CAN_MAX_DLEN - SF_PCI_SZ4 - ae)
		off = 0;

Its RX counterpart in isotp_rcv_ff() was converted:

	sf_max = CAN_ISOTP_MIN_TX_DL - SF_PCI_SZ4 - ae;

The comment above the isotp_sendmsg() check describes it as fitting into
an 8 byte CAN frame (CAN_DL), so CAN_MAX_DLEN may be intended there.

Runtime behaviour does not change, because CAN_ISOTP_MIN_TX_DL is
defined as CAN_MAX_DLEN.

>
>  	/* does the given data fit into a single frame for SF_BROADCAST? */
>  	if ((isotp_bc_flags(so) == CAN_ISOTP_SF_BROADCAST) &&

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354%40hartkopp.net

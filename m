Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796434038;
	b=bPq8OqHzXamNteMVvOolVGRnpNqQWR07tfuz5vIgKJzhsdJHFOm07dTlIdnzJ4k9UuOh
	 hWt0bNjbvqPDas78+pVzeujsHoW3nRzTebWwvq4z6FQxUAXM9Fo6QlWRciwSDdDMkDP+A
	 wahr9GXIUnIdlNm5mtmHIjTeNvgibnqCS+kgwFIaWazMz9wUlSvjv1UrRMEcxGpsAdoMd
	 TzOJ9bzRHnEuja84u4vRF49XFTRk7/UFngqdEcqZS1ovcApeSevxIPRNdCgUtbZIDH9jU
	 8uWwpt+g8oeCxbgS3En1z0M8H1OGsxZBurVMQBLXdrD6Q/9whd8oj2wqLEY/Soh69Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796434038;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=wrIfIDsGfllFQei7kGF67h8kfkAls8eEXsGaagA+5fA=;
	b=lnRSN45B13l/USonsT4V+u7pT3c3LlQBWjlY8sNYrauF47WXlEOTdASBbaaE3v6+XdTU
	 Px63hfLjTAC8GrEQO/+Zqv8y3HW6EJ00BNvhmm27lgbZSLKVaQthTuEGQrNGdh/Yr1hTa
	 fEpLnOJm3gcWnUhkw3iD8sfrwpqXVkUZHuSu0l9fTToSSYt4P/GoUkP02uGClazfvYvP4
	 97zHfb+lqKyGM7GI08rclPdBBunpml0WFOeXt2En5XyDjky1tQVyz1DO4xBN5d/T67j69
	 ounpl9N4ESw2JPjw/tKuQMbU/E1b47cbYHpggnvDQ6VuYVuxNBZ+EPBhkgg+kZqgi/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VDEBows9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 414E8606A322
	for <linux-can@vger.kernel.org>; Sat,  5 Dec 2026 01:27:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VDEBows9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B1171F00936;
	Sat,  5 Dec 2026 01:27:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796434037;
	bh=wrIfIDsGfllFQei7kGF67h8kfkAls8eEXsGaagA+5fA=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=VDEBows9ii7daXAgJZDrk0xOmHeC/UrfC2MupnOWNBb+GEbfuqjWIzzU3/iO7x825
	 NDiOZ7COuN2CyzHR0d76mSsNbu+U68UGfy0PyLrgKjl5puINRvEzftITXHvLfLfQgq
	 9rWdY7M2+0H2I8RBRlO2HJGUotHNtieKyXt3vaESKw7Lr1A4LWtAXnbr8E/9Y+7T7+
	 NIly6063sEcOy5uIQvsHP35foHjGiPBg09kG2iTMGgaF57v8dF2dkgkgXjy0IKYAnG
	 xwqbq7Bha4WPl8ZVZrjBrkB8J2Sy5i/j7MGncrQqiaooLvpw1BJeIPBgBR6cpKPaUN
	 rVgUzIOyUgLdA==
Subject: Re: [PATCH can-next v5 03/24] can: enable memcg accounting for user
 triggered allocations
From: netdev-bot+sashiko@kernel.org
To: socketcan@hartkopp.net
Cc: linux-can@vger.kernel.org, mkl@pengutronix.de, kuba@kernel.org
Date: Sat, 05 Dec 2026 01:27:17 +0000
Message-ID: <179643403714.3142.15232541098339111515@kernel.org>
In-Reply-To: <20261203-getsockopt-memcg-isotp-v5-3-bbe89b3d3b71@hartkopp.net>
References: <20261203-getsockopt-memcg-isotp-v5-3-bbe89b3d3b71@hartkopp.net>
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

- [Low] can: commit message gives outdated rationale for sk_alloc() in
  can_create()

--

> diff --git a/net/can/af_can.c b/net/can/af_can.c
> --- a/net/can/af_can.c
> +++ b/net/can/af_can.c
> @@ -153,11 +153,11 @@ static int can_create(struct net *net, struct socket *sock, int protocol,
>  		goto errout;
>  	}
>  
>  	sock->ops = cp->ops;
>  
> -	sk = sk_alloc(net, PF_CAN, GFP_KERNEL, cp->prot, kern);
> +	sk = sk_alloc(net, PF_CAN, GFP_KERNEL_ACCOUNT, cp->prot, kern);
>  	if (!sk) {
>  		err = -ENOMEM;
>  		goto errout;
>  	}
>  

[Severity: Low]
The code change itself is fine. The commit message, though, gives a
reason for using GFP_KERNEL_ACCOUNT in sk_alloc() instead of dedicated
slab caches via proto_register() that looks stale once the earlier
patches in this series are applied.

After the raw_getsockopt() and isotp_getsockopt() rework, both copy
the option values into a stack-local val before calling copy_to_iter()
or copy_to_user(). For CAN_RAW_FILTER the copy goes through a temporary
kmemdup() buffer instead. j1939_sk_getsockopt() already uses the local
tmp, and bcm has no sockopt handlers at all. So no in-tree CAN protocol
copies socket options directly out of its socket structure any more.

The direct usercopy into a CAN socket structure that remains is in
isotp_sendmsg(). There, memcpy_from_msg() writes into so->tx.buf,
which points at the inline so->tx.sbuf in struct isotp_sock for PDUs
up to DEFAULT_MAX_PDU_SIZE. That copy, plus protocols registered
through can_proto_register() in general, is what would need a usercopy
whitelist with a dedicated cache.

Could you update that paragraph so it states the actual reason?
Otherwise anyone reading the history later will look for direct
sockopt copies from the socket structures and not find them.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261203-getsockopt-memcg-isotp-v5-0-bbe89b3d3b71%40hartkopp.net

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796610841;
	b=rOEI+YlUL2yck01nyOuhbOhk132ivf1bzcHGilX2lYK5++rJI56bqHTbmnpDkflo+mxg
	 mgbfqCDmo8xF6qn1PTyuievOLWNus9Aq9O7XbQisc6Q/wK0EJLEO34jpIOkbKUCQIbRq1
	 GKel3Vd8BUqRShuPFmiuG8SnPhxZ9snbMvtB68KBbiyhaVHKdm9hji+Rlw/d5lYDo178a
	 ntI76F+L0YMe1j7OBA6zys48tDXSeQmeTEKcd5VcrH9fr4WNUhPUS9oznE9anxcSCQ6z4
	 zQTnM7uNWraIlHC3uiAO7q37PYI5rNZD20tmufG/HM5Etbj5SRpNzg9hhF9qy2amNIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610841;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=7nL9KhyEtKC0j7sCf38BGA8JzIwuqcsJoTiRMUS05/4=;
	b=03oupKF7Iv6xAMmIKKkYwpbGYza9/C+eTTkUsNIfGOgZ2gEQADgMTQKnAu5O5eOnHjNf
	 okcTvX5kyGeUWUJKCJFfufTqHv4Nlk4p7W3zeZZ70Yq86OqOXDiap+qbAxaPI/uTsqRhJ
	 YmwBxWpq4Ni6+bzrhnsWR6lSEfM+J0C1nbffYz8JpHEthUuXWkIWZmgLq5JgG9L36+9P2
	 RRzYhFEoO24bwdu98KKUtiobqHY+my6uUUihLfHBzXg7OOlvP8kUwClhGCAEL9Fhfi5I+
	 K6JLbFzeobD/e8SkcmJUwtAvnTrsMLEgDOlsKM2tBtM7AkVpfVLl45EGmA5sdgFLACw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFVF4hYy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F221606A31F
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 02:34:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NFVF4hYy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B36A91F00936;
	Mon,  7 Dec 2026 02:34:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796610841;
	bh=7nL9KhyEtKC0j7sCf38BGA8JzIwuqcsJoTiRMUS05/4=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=NFVF4hYy2M8ZT7QMZisvKjRbrejcxkzBRxGzDbgLIz0ySG7H+i0WXGh5DylMaggo5
	 Q2oFTRMutWU6Z3MyAL2WrTTlES+3A3oIyjkscpqTOPetlRvZ/8eVVSpIjV1ifRJ8EK
	 lYASssDnuZU6dI/0hGdR0x4OUz72wQWM9O4BHgI4v4kXab7i0L6PAxUvJhMc77kWB3
	 u2Jad4YRq6NMfTnDNTzKOB20JTMYq9QdMQfseIZeNUn4ka33pQGjhfTf2LLaaCm48y
	 3509JqdmjpuB010PSpglBU5RkStKWuvvbfDXiCjiasta/GvEXvImsKbzCpFgPBZHhG
	 ZDEDoagcpgUJA==
Subject: Re: [PATCH can-next v6 10/24] can: isotp: check the CAN FD tx_flags
 in CAN_ISOTP_LL_OPTS
From: netdev-bot+sashiko@kernel.org
To: socketcan@hartkopp.net
Cc: linux-can@vger.kernel.org, mkl@pengutronix.de, sashiko-bot@kernel.org,
 zihanx@nebusec.ai, o.rempel@pengutronix.de, kuba@kernel.org
Date: Mon, 07 Dec 2026 02:34:00 +0000
Message-ID: <179661084028.3144.14241315512387452484@kernel.org>
In-Reply-To: <20261205-getsockopt-memcg-isotp-v6-10-9d42c52a90df@hartkopp.net>
References: <20261205-getsockopt-memcg-isotp-v6-10-9d42c52a90df@hartkopp.net>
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

- [Medium] can: isotp: isotp_setsockopt_locked() mutates tx_flags
  breaking getsockopt()

--

> diff --git a/net/can/isotp.c b/net/can/isotp.c
> --- a/net/can/isotp.c
> +++ b/net/can/isotp.c
> @@ -1832,12 +1832,21 @@ static int isotp_setsockopt_locked(struct socket *sock, int optname,
>  
>  		if (ll->mtu == CAN_MTU &&
>  		    (ll->tx_dl > CAN_MAX_DLEN || ll->tx_flags != 0))
>  			return -EINVAL;
>  
> +		/* allow only CANFD_FDF and CANFD_BRS for CAN FD frames */
> +		if (ll->mtu == CANFD_MTU &&
> +		    (ll->tx_flags & ~(CANFD_BRS | CANFD_FDF)))
> +			return -EINVAL;
> +
>  		memcpy(&so->ll, ll, sizeof(*ll));
>  
> +		/* compat: CAN FD frames are always marked with CANFD_FDF */
> +		if (so->ll.mtu == CANFD_MTU)
> +			so->ll.tx_flags |= CANFD_FDF;
> +
>  		/* set ll_dl for tx path to similar place as for rx */
>  		so->tx.ll_dl = ll->tx_dl;
>  		break;
>  	}
>  
>

[Severity: Medium]
Setting CANFD_FDF in so->ll.tx_flags changes what isotp_getsockopt()
returns for CAN_ISOTP_LL_OPTS. Since the option was added in 5.10,
val.ll = so->ll has returned exactly what userspace wrote. A CAN FD
socket configured with tx_flags = 0 read back 0, and one configured
with CANFD_BRS read back CANFD_BRS. With this patch they read back
0x04 and 0x05.

Callers that compare the getsockopt() result with what they set will
start failing. That includes a memcmp() of the struct, a check for
tx_flags == CANFD_BRS, or treating any non-zero tx_flags as "BRS on".

A pre-bind read-modify-write that only switches mtu from CANFD_MTU to
CAN_MTU and tx_dl to 8 also breaks. It now gets -EINVAL from the
existing CAN_MTU tx_flags != 0 check, although userspace never set a
flag itself. The commit message says this is not a use case, but it
used to work, and the kernel now injects the bit that makes it fail.

What does the mutation buy us on the tx side? isotp_send_fc(),
isotp_send_cframe() and isotp_sendmsg() all copy so->ll.tx_flags into
cf->flags and then go through can_send(). can_send() already does
cfd->flags |= CANFD_FDF for every CAN FD skb. The mtu == CANFD_MTU
field in the same struct already tells a getsockopt() caller that the
socket is in CAN FD mode.

The new -EINVAL check alone gives the tightening described in the
commit message. Could the |= CANFD_FDF be dropped, so the stored value
stays what userspace passed in? Or is there a reason the FDF marker
has to show up in getsockopt() that I'm missing?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261205-getsockopt-memcg-isotp-v6-0-9d42c52a90df%40hartkopp.net

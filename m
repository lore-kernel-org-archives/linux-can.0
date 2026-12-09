Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787165;
	b=iR2mP8Ij0cQRYR/AHh//TrqReaWkt+kqmp65bs5LnKI1Elhvf1lB7pOfAJR6c+W3N73w
	 keTKhTMPtM12pbjI1kev95fo0pJf1lCpUe6XuDbIfvdyZsym7Yu6ey+3G5R1jp22n36yE
	 3575OeTmcqcj0/ASAVxSZmUOxbkKuOPnlRW02m+sC5C8nJ8pvdemgQ8UYsPLNlfzjrJgi
	 gHI1Cb15Gi+EdXzSGQFcgmti7l3RElWsJ6JoMZuV3NVJz9UDxIo4dTxwbOL1P34b711yU
	 Uj3xmp5PVVW25ug1LO2WAVtbHtdVERH6GjZFAnDDTCJ2ciGIjw/r9RCSHhUCXqcVPMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787165;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=d/Kf4UXoTfJykRTDF/Zzf36ZwYnXMt3ra6vMbIQlcBQ=;
	b=OrdY2ulyDj0yxkS0+RS098MAibsR4hB1xhde0sjSH6U1uTwLVBPVJXzS0L9KXvVb1oQg
	 XEderHKrMa1eXUVraLH8K/3f1W6xhQxkLswepkCKUHLBVV9BfYEZJRk1/xOlQfUuueSHV
	 pa+Wq+7aFdWoTKMEA8i7o+oFxulmw1oAlDZpd5bA6eEJogoJ7AX48psvoOU+oLQNiQk7V
	 3LSjT+f1fbeymCeC0/mmt8rA/jUs0LkzapeEpok6auHAXWy4CMpfj5Z0K3s21gagFBO2F
	 GPvveCEPqJy/YEmT5QG71MaIXspyg81D8NiJuMqpvFuUA4dtFSe7s2zdneU4iW6Ft/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8IUeYKh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE24A606A31D
	for <linux-can@vger.kernel.org>; Wed,  9 Dec 2026 03:32:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z8IUeYKh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 764021F0092B;
	Wed,  9 Dec 2026 03:32:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796787165;
	bh=d/Kf4UXoTfJykRTDF/Zzf36ZwYnXMt3ra6vMbIQlcBQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Z8IUeYKh0i/tlVz3WtronHW48l16qsaSRbFUR8M8CgUsnY/h0sDxYK0U3qtz64bZO
	 6mP/Kt0uPG6z+R4dilaLTqfXEbykCZgJPk+ZRBxiWBydo4jVvKTiDUla+2SaKXVI4l
	 hVJbUq8P48YgnkdI6fW7ZrjMXpSRZyVOkpb/dob7S8GYBqwnwMxCmwpGof9izei/pw
	 fFHQiYlycc88Dbm1KDo0siJjEwPzYW+6O5EsQZdFlcBSmUfnfAqi/NOV9j6vLzadfc
	 eT+lE9Z76T7pFHk/M2zDq+Q0S+L2gw58W/66HfJazRT3WDkYBiPSQF4dM0DL7Ujof5
	 Ns9AIZ7VItPkw==
Subject: Re: [PATCH can-next v7 10/24] can: isotp: check the CAN FD tx_flags
 in CAN_ISOTP_LL_OPTS
From: netdev-bot+sashiko@kernel.org
To: socketcan@hartkopp.net
Cc: linux-can@vger.kernel.org, mkl@pengutronix.de, kuba@kernel.org
Date: Wed, 09 Dec 2026 03:32:45 +0000
Message-ID: <179678716503.3144.4484125602237442855@kernel.org>
In-Reply-To: <20261207-getsockopt-memcg-isotp-v7-10-7f0eff3b5354@hartkopp.net>
References: <20261207-getsockopt-memcg-isotp-v7-10-7f0eff3b5354@hartkopp.net>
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
> @@ -1834,12 +1834,21 @@ static int isotp_setsockopt_locked(struct socket *sock, int optname,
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
OR-ing CANFD_FDF into so->ll.tx_flags here changes what
isotp_getsockopt() hands back for CAN_ISOTP_LL_OPTS, because it copies
so->ll to userspace unmodified. Since CAN_ISOTP_LL_OPTS was added, an
application that set mtu = CANFD_MTU with tx_flags = 0 or CANFD_BRS
has read back exactly 0 or CANFD_BRS. With this patch it reads back
0x04 or 0x05 instead.

Anything that checks the round trip will now fail. That includes a
memcmp() against the struct it wrote, out.tx_flags == CANFD_BRS, or
using out.tx_flags as a boolean for BRS. No error is involved, it is
just a value change on valid input.

The second effect is in setsockopt() itself. A pre-bind
read-modify-write that switches from CANFD_MTU with tx_dl = 8 back to
CAN_MTU, without touching tx_flags, now hits the tx_flags != 0 check
for CAN_MTU and returns -EINVAL. The commit message says this is not
a use case, but it does not address the plain readback case above.

I also don't see what the mutation buys on the wire. isotp_send_fc(),
isotp_send_cframe() and isotp_sendmsg() all copy so->ll.tx_flags into
cf->flags and then call can_send(). can_send() already sets
CANFD_FDF on every CAN FD skb. A getsockopt() caller can also tell
FD mode from ll.mtu, so it does not need the FDF bit for that.

The new -EINVAL check on ll->tx_flags & ~(CANFD_BRS | CANFD_FDF)
already covers the stated goal of rejecting CANFD_ESI and undefined
bits. Could you keep that check and store tx_flags as userspace
provided it? If there is a reason getsockopt() really has to report
FDF, please spell out in the changelog why the readback change for
existing valid users is acceptable.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354%40hartkopp.net

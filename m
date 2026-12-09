Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850647;
	b=BC6uCtOnt1CsSeMUlutoQvGG6rRyxpME62RW2Rf0SMckaWzqNzrpND7dVQWTpuXHLz5r
	 X15UsitHFQskN17e+qpfCyklei6slhOQsGSOIn1yt/4xYDYD4uFCVPJOlge9t7Wr2HTc7
	 nXpijQGVtVV7ibqbmwXjd1ZSp9SXFxUFSXhCL8LOVLPfM88Dz3nDDfqDoRe2CCBR0auim
	 IYE5QNQlobhwx8iHhDTwY7KF0uSTQQ1T3HhQaCjTF5zSv94hl/ripU7Dv40IM735z7SrX
	 f15NtnAGppkIq+GgIxb+lzb+gpTiUSzXmRpRqR5E8dbpK3Bx6hWO90jBMbwTAk1GSfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850647;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=qAInmM+5P16UIzpF+QcUqjCJiwgY3gPVfo8fHMAsdOw=;
	b=fNuIPiKDwiSabXgePGaDkn1VkRXYUc/Fi8OEVDfxt8go4DLpnak0MiDX7WHw6ZMuVhpg
	 WO/THpYiclxP1v3MpsiwJ5pdLnqKN/0uHW362d+Tc//qx0HzK8T0O6gr7/p8btY5KiJ0o
	 0p8SPi6cHDQahi8gYKgaMd/+Oa6NFsbK6gmSdH6LYvj+sYc5VHT7wvGXUYopE7MWeDU4p
	 cWQ8ZoqGh2kBkO1ThsyKQ8aqMzM4sNAhes4fLiqAl7szcKZ1YgVKZXr5aKC98+XSe3gGM
	 ClhNhQvdJ7tOuNte97HVdNzd5c5hIYM2ke5JOOCipxFgPMkAS9MvSP9otnWt7RXfYXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gATSRlUC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 182F4606A331;
	Wed,  9 Dec 2026 21:10:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gATSRlUC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C1BC1F00A12;
	Wed,  9 Dec 2026 21:10:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796850646;
	bh=qAInmM+5P16UIzpF+QcUqjCJiwgY3gPVfo8fHMAsdOw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gATSRlUCq7+oC8yDvm3cryGjDoTDd1AWyTY8Kp1McKV6Zx5gzL9MhwMF5Zht3YT8R
	 yzwbL8S5GXwA5E0XLV9m03hGCGLNMXmwDgVD0CWz13aZU0Cs36DFkScRV29mqIRuLp
	 mWEfV05WGyLGoNankmhinuWmKunP9PDGX/kz52DesD2X9jhCfGicEoCkZ5NAAj0lOf
	 w2lhWUB/MMyHDfHNY+QYKlRY9HcOb26o6FfHRv6FJzzF2TYev+w/ASEkM/dEun8rWn
	 3E/6McsHwzYGt2iW9lRfb7Xr6n/gE0FzLeTGl3cTFaa03Jm7mn9BrCZfzjwBl3Yrat
	 XRBc8u525JKzQ==
Subject:
 Re: [PATCH net-next 18/33] can: isotp: add N_Ar timeout monitoring for FC
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net,
 kernel@pengutronix.de
Date: Wed, 09 Dec 2026 21:10:46 +0000
Message-ID: <179685064604.3148.15818393426280452519@kernel.org>
In-Reply-To: <20261208203310.3507667-19-mkl@pengutronix.de>
References: <20261208203310.3507667-19-mkl@pengutronix.de>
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

- [Low] The commit message says "This adds missing functionality and is
  no bug fix" and does not mention a side effect on the tx path.
- [Low] Several places now describe the rxtimer armed by isotp_send_fc()
  as N_Ar supervision for every FC.

--

can: isotp: add N_Ar timeout monitoring for FC

This commit adds N_Ar timeout supervision for the flow control frame on
the receiver side. It tags the FC skb with a uid and matches the local
echo in isotp_rcv_echo(), so the CF timeout (N_Cr) now starts when the FC
transmission is confirmed. The documentation is updated to list -ETIMEDOUT
for a missing FC local echo.

Link: https://patch.msgid.link/20261208-getsockopt-memcg-isotp-v8-9-9048c0f3919d@hartkopp.net

> diff --git a/net/can/isotp.c b/net/can/isotp.c
> index 86be58a1a11c9..523f0412ce483 100644
> --- a/net/can/isotp.c
> +++ b/net/can/isotp.c

[ ... ]

> @@ -315,6 +319,10 @@ static int isotp_send_fc(struct sock *sk, int ae, u8 flowstatus)
>  	}
>  
>  	csx->can_iif = dev->ifindex;
> +
> +	/* set uid in tx skb for the FC echo */
> +	can_set_skb_uid(csx);
> +

[Severity: Low]

This isn't a bug in the code, but should the commit message mention what
this change does to the tx path? The commit message says:

    This adds missing functionality and is no bug fix.

Before this patch, isotp_send_fc() never assigned a uid. can_skb_ext_add()
zeroes it:

include/linux/can/skb.h:can_skb_ext_add() {
    ...
	if (csx) {
		csx->can_gw_hops = 0;
		csx->can_skb_uid = 0;
	}
    ...
}

The FC is sent with can_id = so->txid and is owned by sk. Its echo
therefore reaches isotp_rcv_echo() and passes the skb->sk != sk filter.
Only one check was left:

	if (READ_ONCE(so->cfecho) != csx->can_skb_uid)
		goto out_unlock;

An FC echo with uid 0 passes this check whenever cfecho == 0. In
full-duplex use (no CAN_ISOTP_HALF_DUPLEX), this can happen during an
active tx transfer while the socket is also receiving a multi-frame PDU.

In ISOTP_SENDING with tx_gap != 0, cfecho is 0 while txfrtimer is pending.
A stray FC echo would cancel the echotimer, clear cfecho and restart
txfrtimer, which delays the next CF. If it races with
isotp_txfr_timer_handler(), it could also clear the cfecho tag of the CF
that was just sent. That CF's echo would be lost and its N_As supervision
skipped. This interaction already existed before the series.

In ISOTP_WAIT_FIRST_FC, after the FF echo has been consumed, a stray FC
echo would restart the N_Bs txtimer and silently extend the FC timeout.
The FF echo handling came from "can: isotp: add N_As timeout monitoring
for SF/FF/CF".

Giving the FC a non-zero uid removes both interactions. Could the commit
message describe this behaviour change and its dependency on the
preceding N_As patch?

[ ... ]

> @@ -352,7 +363,7 @@ static int isotp_send_fc(struct sock *sk, int ae, u8 flowstatus)
>  	/* reset last CF frame rx timestamp for rx stmin enforcement */
>  	so->lastrxcf_tstamp = ktime_set(0, 0);
>  
> -	/* start rx timeout watchdog */
> +	/* start rx timeout watchdog for the FC transmission (N_Ar) */
>  	hrtimer_start(&so->rxtimer, ktime_set(ISOTP_TIMEOUT, 0),
>  		      HRTIMER_MODE_REL_SOFT);
>  	return 0;

[Severity: Low]

Does this watchdog actually supervise the FC.OVFLW transmission?
isotp_rcv_ff() sends the overflow FC after it has already set rx.state to
ISOTP_IDLE:

net/can/isotp.c:isotp_rcv_ff() {
    ...
	hrtimer_cancel(&so->rxtimer);
	WRITE_ONCE(so->rx.state, ISOTP_IDLE);
    ...
	if (so->rx.len > so->rx.buflen) {
		/* send FC frame with overflow status */
		isotp_send_fc(sk, ae, ISOTP_FC_OVFLW);
		return 1;
	}
    ...
}

isotp_send_fc() still sets so->fcecho and arms the rxtimer. However,
isotp_rx_timer_handler() only acts when rx.state == ISOTP_WAIT_DATA:

	if (READ_ONCE(so->rx.state) == ISOTP_WAIT_DATA) {
		/* we did not get new data frames or the FC echo in time */

The FC.OVFLW echo might never arrive, for example if can_send() fails
after so->fcecho was set. In that case the timer expires silently and no
-ETIMEDOUT is reported. so->fcecho also keeps a stale uid until the next
isotp_send_fc() or bind().

The commit message says FC echo tags are only processed in
ISOTP_WAIT_DATA, so this may be intended. Still, the updated row in
Documentation/networking/iso15765-2.rst and the isotp.c header comment
make no exception for this case:

    -ETIMEDOUT   timeout of data reception or FC local echo

Should the comment and documentation limit the N_Ar claim to FCs sent
during an ongoing reception (CTS in ISOTP_WAIT_DATA)?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208203310.3507667-2-mkl%40pengutronix.de

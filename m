Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787168;
	b=kqIegFUpqAQv0oPekh23G5xi490rC74+85TnYyQoo3mbDaLolcnHS/usJDgRH05er2gs
	 QjJXrdxpBTOvCGM76T+Noqd8tF6/uu+vNK2hSAKUWxUjC+aSqr1kEZFaMgybaZ50V7s/R
	 No9wyKftoor4RY+iXEX2Z2WJ/koQk9CEsfBugpSXRh9z25RlKOfW4mIHOYQCqfaLL8U9T
	 UoMmEOsnI09m4qKbsciWwP7lSNhftb99aSdYXBis5PoU60KmO3aisBPFWQFksVSDbbVDw
	 KzuDm/Y/zQpe3+1Fo18JpkI7y3TTOjU8e5hBU9/oaNvkmlgjJ55cS8XurftbNcz3m6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787168;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=aY4/92qGNJG9uSKb0dlPE4FOQtR/wEwUi62OuJ09XRM=;
	b=PYBETsg5LF2Lm1GW7cYVp5O8Q1lHjk0gvIxSSBSeqMIyjQio/j/D/YEcRBCdBNqjk+bS
	 SrmP4OIHXJcJ2ISLpxqfMsDoMn1gFQhGZq4oYrzqUuVTaQDZSNvIUdw9EjiqVlaVmJS8g
	 72LBktWSyh3nzG6sxuv5Dq/ZAXkrQ/omMwgtpzOWyF7Ay3wQVT0hSLaE5Bs4E64Z4rk1x
	 fJGvNXyak75F8M0GswlNTU4RaQ8nGawgaBTcjXqQGLk9bPbm1gFH5GgNHD1m/U9lD5BUT
	 hsLK1kCOMtSZhQo3gQtkDB7bPU7Ki9Qm0i48HbD+vvuzo+SQt6MKPEbs0sGJLhsidvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H3QzOpXG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2978606A31D
	for <linux-can@vger.kernel.org>; Wed,  9 Dec 2026 03:32:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H3QzOpXG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AB571F0092B;
	Wed,  9 Dec 2026 03:32:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796787167;
	bh=aY4/92qGNJG9uSKb0dlPE4FOQtR/wEwUi62OuJ09XRM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=H3QzOpXGRCM5/2NR+GUnVtCwhFHV9Pu1BajducaixwjlyR0udsbR2H+Ciby6NlaOg
	 xo6x3zEoMKN6bLqhXhyPByXADr711RSYTy1VSRWQffuiEifaYOx6C9tG+NpolLjqOv
	 GIXr4j3GyPDLNroFUa6iuO0TMNvnHGTZgtNrpCSsA/45RwAvA/d7fOjyR4vcxGp1B2
	 9CirFrFQI2CsxAAL5yOC1ObA0uPEEKKBuCWfbXqUT2R6gy3682Zzacf4ztYbOsIvkT
	 ez3PuWmEJj5l3FAiL3PYPnl3JljobtYOahDQX26SA5ifAsljA0+pEcI/DnmmZac4CL
	 mrVIZ1GGNcc+Q==
Subject: Re: [PATCH can-next v7 13/24] can: isotp: drop frames without N_PCI
From: netdev-bot+sashiko@kernel.org
To: socketcan@hartkopp.net
Cc: linux-can@vger.kernel.org, mkl@pengutronix.de, kuba@kernel.org
Date: Wed, 09 Dec 2026 03:32:46 +0000
Message-ID: <179678716669.3144.959133260604598383@kernel.org>
In-Reply-To: <20261207-getsockopt-memcg-isotp-v7-13-7f0eff3b5354@hartkopp.net>
References: <20261207-getsockopt-memcg-isotp-v7-13-7f0eff3b5354@hartkopp.net>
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

- [Low] The commit "can: isotp: drop frames without N_PCI" fixes a
  receive-path bug that users can hit, but it has no Fixes: tag.

--

can: isotp: drop frames without N_PCI

This patch makes isotp_rcv() drop CAN frames whose data length is shorter
than the address extension plus the N_PCI byte. Before the patch, those
bytes were read from beyond CAN_DL, and the frame could be handled as an
SF, CF or FC.

> diff --git a/net/can/isotp.c b/net/can/isotp.c
> index 2b35e91fa9ff5..94b1aa56e490f 100644
> --- a/net/can/isotp.c
> +++ b/net/can/isotp.c
> @@ -796,6 +796,10 @@ static void isotp_rcv(struct sk_buff *skb, void *data)
>  
>  	cf = (struct canfd_frame *)skb->data;
>  
> +	/* frames without N_PCI (and AE) are no N_PDUs */
> +	if (cf->len < ae + N_PCI_SZ)
> +		return;
> +

[Severity: Low]
This looks like it fixes a receive path bug that a remote node on the bus
can trigger. The patch has no Fixes: tag, though, and the commit message
does not say why it was left out. Should it carry this tag:

Fixes: e057dd3fc20f ("can: add ISO 15765-2:2016 transport protocol")

If not, could the message say why there is no Fixes tag, as other isotp
patches in this series do?

Before this patch, CAN drivers built rx frames with alloc_can_skb(), and
that function zeroes the payload:

drivers/net/can/dev/skb.c:alloc_can_skb() {
    ...
	*cf = skb_put_zero(skb, sizeof(struct can_frame));
    ...
}

So a DLC=0 data frame on the bound rx CAN ID has an N_PCI byte of 0x00.
With ae=1, the same is true of a 1 byte frame that carries only the AE
byte. isotp_rcv() decodes either one as an SF with SF_DL=0 and calls
isotp_rcv_sf(sk, cf, SF_PCI_SZ4 + ae, skb, 0).

isotp_rcv_sf() resets the rx state machine before it checks the length:

net/can/isotp.c:isotp_rcv_sf() {
	hrtimer_cancel(&so->rxtimer);
	WRITE_ONCE(so->rx.state, ISOTP_IDLE);

	if (!len || len > cf->len - pcilen)
		return 1;
    ...
}

Doesn't this mean one empty frame from any node on the bus silently
aborts a multi-frame reception in progress, with no error reported?

The commit message only says that such frames are "processed with the data
bytes beyond CAN_DL". It presents the change as ISO 15765-2 compliance
cleanup. Could it also mention the reception abort, so stable maintainers
have something to go on?

The later patch "can: isotp: check the data length of the last CF" also
depends on the check added here ("isotp_rcv() ensures cf->len >= ae +
N_PCI_SZ"). That matters for the order of any backports.

One more note, about something this patch does not claim to fix. Without
extended addressing, a 1 byte frame {0x00} still reaches isotp_rcv_sf()
with SF_DL=0 after this change. It still resets an ongoing reception,
because the state reset happens before the SF_DL check.

>  	/* if enabled: check reception of my configured extended address */
>  	if (ae && cf->data[0] != so->opt.rx_ext_address)
>  		return;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354%40hartkopp.net

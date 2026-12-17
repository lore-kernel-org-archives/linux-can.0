Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531415;
	b=nA8nNxlUZcPdQHWlFTEi1tPIwlklWCfFrOqqoN7TGg5q3BVfyRro88KYD1oSjsG2kyBI
	 XlI58e72iCsKmyqz7oU1GUvJiD4lNKPc8jv47Ykffg6+wWhXeRUiCelRJYZJuTWtfA9je
	 mSVTIG+0kchnPk5ggolA7QMDav3s3n903MI65lXEYUlY1ckexkXr3mHFY2moE6A+71DUe
	 pvHZSS+wkhxxBLC+Ghp29x8KvHW8dG6nJ1v2BsSINKwUdjDtIEbdAYmMfoXDYsF1On+QE
	 ljKclB/fEWUlr3bLAbjy0pruaep3OadMJ81W4uoQcCijYYZ9EpGowpS2WoAuWk0FKEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531415;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=CNSCCqEOClEHRKUTUmXWb7DPjVQdrdLj98lS6hZ8Aq8=;
	b=JB0d/dJB9Wj4Iq9StAPV+qoJPl1BhZYzsLLOhDQsq86K5sTpf+3drnRRl8oyrYvDW1pM
	 t5E7Rbba/tcdpYxkSs0n10/la/SXyqNOHlRsaCOqvi+KC7Z0wKTLjzPva6zyoVHL6PF5C
	 4i3K1CNyhEKa/Lz+na5nLpj5uu8A4FIp5xBtVVmJs2mxMCDpeuQt4hX8NJVDzCLEq+35R
	 Mv/Nuk82Bg0dEpdyv8CWz/rQlZTdcPYG7SesnLe0MLJS1wx3ZQATkLL5hqu0XZWzNxwWJ
	 7F62R4dNyUyjtbwzcLV2TqsC6oEwUjhqRX4aIFdjMvYgABTH+Iw+rQcjm79coijI1Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RCuQLz4z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F141606A339;
	Thu, 17 Dec 2026 18:16:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RCuQLz4z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 316231F000DB;
	Thu, 17 Dec 2026 18:16:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797531415;
	bh=CNSCCqEOClEHRKUTUmXWb7DPjVQdrdLj98lS6hZ8Aq8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=RCuQLz4zcnXxbKCP5R7iws43oR180/znhLcrRdFJazvhJJH3ubuoBCARr8ol5rct3
	 2lUUy9InnfDcSMS6HNhBTIm/0yOtG4zzES5ExKgWfLjEvVq9gKSPwWyKQvUvmfKBFx
	 U57ogYu4ZgS9MmBhMnogLiOrdksfdyiewvpvZznOMcEYy71J5UBcTNxramnASlbNlM
	 fGLsw3FT2UylbscDCxFKEMiZirbTYd8USnZhU5hKeZNTevAVzcXxVOtvnJoM+iFtpZ
	 XaXEmi9LNZR0O9BLZeMt7/tBhqFWutpilEBCmowKufPYj6lZkBgD06SpE0YZMHZMf/
	 WqAVPJ6ZUat9w==
Subject: Re: [PATCH RESEND net v10 10/10] can: rockchip_canfd: serialize
 timecounter timestamp conversion
From: netdev-bot+sashiko@kernel.org
To: 1579567540@qq.com
Cc: mkl@pengutronix.de, kernel@pengutronix.de, mailhol@kernel.org,
 heiko@sntech.de, socketcan@hartkopp.net, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org,
 corbet@lwn.net, skhan@linuxfoundation.org, rdunlap@infradead.org,
 wg@grandegger.com, linux-can@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org
Date: Thu, 17 Dec 2026 18:16:53 +0000
Message-ID: <179753141375.3144.9802801215053634027@kernel.org>
In-Reply-To: <20261216-rockchip-canfd-restart-close-v10-10-5343c16241a2@qq.com>
References: <20261216-rockchip-canfd-restart-close-v10-10-5343c16241a2@qq.com>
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

- [Low] The patch carries `Fixes: 4e1a18bab124` and a plain `Cc:
  stable@vger.kernel.org`, but it cannot build or work on top of…

--

can: rockchip_canfd: serialize timecounter timestamp conversion

This patch takes timestamp_lock around timecounter_cyc2time() in
rkcanfd_skb_set_timestamp(). The timestamp worker's timecounter_read()
can then no longer race with the RX, TX completion and error-frame
conversions. It also updates the comment on timestamp_lock in struct
rkcanfd_priv.

> diff --git a/drivers/net/can/rockchip/rockchip_canfd-timestamp.c b/drivers/net/can/rockchip/rockchip_canfd-timestamp.c
> index 7c7b95343aa8b..76d522ee972e7 100644
> --- a/drivers/net/can/rockchip/rockchip_canfd-timestamp.c
> +++ b/drivers/net/can/rockchip/rockchip_canfd-timestamp.c
> @@ -15,13 +15,16 @@ static u64 rkcanfd_timestamp_read(struct cyclecounter *cc)
>  	return rkcanfd_get_timestamp(priv);
>  }
>  
> -void rkcanfd_skb_set_timestamp(const struct rkcanfd_priv *priv,
> +void rkcanfd_skb_set_timestamp(struct rkcanfd_priv *priv,
>  			       struct sk_buff *skb, const u32 timestamp)
>  {
>  	struct skb_shared_hwtstamps *hwtstamps = skb_hwtstamps(skb);
> +	unsigned long flags;
>  	u64 ns;
>  
> +	spin_lock_irqsave(&priv->timestamp_lock, flags);
>  	ns = timecounter_cyc2time(&priv->tc, timestamp);
> +	spin_unlock_irqrestore(&priv->timestamp_lock, flags);

[Severity: Low]
Can this patch be backported on top of 4e1a18bab124 alone, as the tags
suggest?

The commit message has:

    Fixes: 4e1a18bab124 ("can: rockchip_canfd: add hardware timestamping support")
    Cc: stable@vger.kernel.org

However, 4e1a18bab124 does not have priv->timestamp_lock. The field,
its spin_lock_init() in rkcanfd_timestamp_work_init(), and the locking
around timecounter_read() in rkcanfd_timestamp_work() all come from the
previous patch in this series, "can: rockchip_canfd: prevent timestamp
work from rearming after bus-off". So does the locking around
timecounter_init() in rkcanfd_timestamp_start().

Without that patch, a backport would not build because
priv->timestamp_lock is undefined. If someone fixed the build by just
adding the lock, the worker would still never take it, so the race
would remain.

The commit message also says the conversion uses "the same lock as
timecounter_read() and timecounter_init()". That is only true once the
prerequisite is applied.

The prerequisite also carries Cc: stable and the same Fixes tag, so an
in-order stable pickup would normally get both patches. Could the stable
tag record the dependency anyway? Other CAN stable fixes do this with:

    Cc: stable@vger.kernel.org # depends on "can: rockchip_canfd: prevent timestamp work from rearming after bus-off"

>  
>  	hwtstamps->hwtstamp = ns_to_ktime(ns);
>  }

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261216-rockchip-canfd-restart-close-v10-0-5343c16241a2%40qq.com

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850649;
	b=LUidTTTs7vv8dMvhEYrvEDHy/k76MWC4hzaf0B8jStQKJ9n15gvtZDhFNVsJqb5YGVI/
	 lVn42EMbq+R7bt/r4oSrCuMIwz/2m+t+Sh6p6KZ7MIT+25s1qWBMxkD3ChY/ui+MAZPC7
	 /TbTGeoZK/BFJPIxmcdFpwNqpAGjbeHb/fAEFiRefQoiyg4mOubsbvvA0/Bo7nI7D2dBK
	 6irfEdZw5a93yloTlKYmlzMLfwtgtclKmh48KY5FGeWee176moEzYcXfIMf5ww4h42dFy
	 e9E7BalKm8CsZGSHt0faZhQhfUhj7YeWSfWu2zV1gbdClhB1QPQhVIxRw4/wa3v15hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850649;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=E7IbROGOO/9M9+KS3cnUJJbn3rYB1+uWUSVjNVlN1lE=;
	b=KQWgdnS3c40ChUjzjpc5e4QP2ncnqM+3louT7SGQKSHSi2CmKZmm+15wj+XX4txk2vaq
	 pO7ARszbwIa2MX5RGCMXXxFKZHGAvJp4o2uh8VIDn54VOpAlftyGRS1Ilc8+2ZgWBuCKs
	 AZwUmHUbPxtabICy4f0tiSxQjtFxOFHIhOGVoVcKsTJ1c80acDgxamY79V1jdv5Ia03WD
	 fbpR514PZQhywyKEL4rWun7Dik//olY6zDyIA4+yHL5CbXRWtBAzLIhhIPolpfbPbPNBl
	 4D8fLHlutFDUVYSoOSKg/ofeolwhHoHVM9RAwumd0drAmS99jZ2bQPwQ6BY8WnQ+lEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J6ztfp3z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42160606A686;
	Wed,  9 Dec 2026 21:10:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J6ztfp3z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F84D1F00936;
	Wed,  9 Dec 2026 21:10:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796850648;
	bh=E7IbROGOO/9M9+KS3cnUJJbn3rYB1+uWUSVjNVlN1lE=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=J6ztfp3zV8E7bJEPBec5/rCINMS4qCAjTKeymUmc8TJRgqIowQ50YGkfzWoqVm8Uo
	 uHeX71YINesUuQs9Tga92cORfjhtXT4Oo5aLhqPgVzHPmuTPeknBtFX8NhqVO88xwV
	 NzhI81Pee611FIcCH2kb+nD3+s4EnuBwsFqmDmoZh4VaPav0CgK06aUy4ijCqNmgfT
	 yOA21H5E2iPpF6hLdAlJ3wHst39ryrkOSzYuUVz0uZ/ICt8Stoffr+goLh4p7EPp+4
	 CI7H2015/nVh8qAEX+ryiPzlz4IVSV432KfEVIV7BUVBOp97kkjljIAr0ZGQrnMqVS
	 L1opO1oTnXBgA==
Subject: Re: [PATCH net-next 24/33] can: isotp: check the minimum FF_DL
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net,
 kernel@pengutronix.de
Date: Wed, 09 Dec 2026 21:10:48 +0000
Message-ID: <179685064810.3148.12610630176188257683@kernel.org>
In-Reply-To: <20261208203310.3507667-25-mkl@pengutronix.de>
References: <20261208203310.3507667-25-mkl@pengutronix.de>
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

- [Low] The commit message of "can: isotp: check the minimum FF_DL"
  contradicts its own trailers.

--

can: isotp: check the minimum FF_DL

This commit tightens the FF_DL check in isotp_rcv_ff(). The check now
compares against the maximum SF_DL for the sender LL_DL, the same way
isotp_sendmsg() does on the tx path. First frames whose FF_DL would fit
into a single frame, or into the first frame itself, are now ignored.

Link: https://patch.msgid.link/20261208-getsockopt-memcg-isotp-v8-15-9048c0f3919d@hartkopp.net

> As only FFs that do not comply with ISO 15765-2 are affected and the
> copied FF data stays within the receive buffer, there is no Fixes tag.
>
> Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
> Fixes: e057dd3fc20f ("can: add ISO 15765-2:2016 transport protocol")

[Severity: Low]
The commit message body and the trailers disagree here. The body says
"there is no Fixes tag", but the trailer block has a Fixes: tag for
e057dd3fc20f, placed between the author's Signed-off-by and the Link:.

Stable tooling uses the Fixes: trailer, not the prose. So this patch
will likely be backported to every stable tree that has isotp.

The change also alters rx behaviour in isotp_rcv_ff(). With normal
addressing, first frames that were accepted before are now silently
ignored: FF_DL 6 and 7 for LL_DL 8, and FF_DL 61 and 62 for LL_DL 64.

hrtimer_cancel() and WRITE_ONCE(so->rx.state, ISOTP_IDLE) run before the
new check. Such a frame therefore also aborts any reception already in
progress.

Which one is intended? If this should go to stable, the sentence about
the missing Fixes tag should be dropped. If it should not, the Fixes:
trailer should be dropped. The tag itself does point at the commit that
introduced the original check.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208203310.3507667-2-mkl%40pengutronix.de

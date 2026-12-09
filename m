Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787166;
	b=ZKCFdjM26uU31oYO8PA6Kh+vGRMBdhasSlqKHwkRqjfu8iVrvQZpQ0i7WMXJev4a4S/y
	 EnAsZYbrLVmZGe0ktVCRGLNOs8nkREfWLZP6SSUKJfqmvWLLKjgz7b9kvC/x9aKhTBiUX
	 MocQ8kylblWWvJiAsxeXbZJ//XSHc5nMMu6k+WvYx4l+iRxv9+dnbUjE8kPnesPGVsN3n
	 Y/iDE7+M6kGay9kpS2FUuv0Xmi3S4vX/xtECNs17w/qiHX2Yn4jYFbVDbOFOoNvC4hcr6
	 OA+r9bXRNb8tg5yOU5oRCEnc7+eiIF1w3Dhr1RyHwqgpa7bN93NVMD4s9eiEernxB1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787166;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=lmIdGYRs15SfySx/n/pxhTUVxNEcg09zpROvY0uk0R0=;
	b=Bw+BCiQx1vw+vH+HmMr0xvknOzcrHpwcTPd3nYGzLZ8wY3QrNK2guzxfKjIj2A/5otVz
	 jlOWQYk2OFQ/JGVHXRN9rsje6B4SbHcjm17Eg9DZgmcoFcmN1odM/YwKv0oWTsyXP2yoZ
	 YlrpN+fxJaPQdnrIdp5T2LFUpKvmQFPOe0uEY5F3QWcY9GObh0qiaQ2Ol5X3JULoyf+Qk
	 fR5XlfynOexEjhQ8I11D/tPbEq0x93uCY9jT/FvuQPwbYpFpPMbDexUw9qd6pfxoDEL5g
	 HaZR6LzqOw2zeGaix+XMZkWGPcPWfLszB5zc4M61XfiFVBM9UrfAaCbOmwaMam6yCog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S0tqyxEt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4098606A31D
	for <linux-can@vger.kernel.org>; Wed,  9 Dec 2026 03:32:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S0tqyxEt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BD3E1F0092B;
	Wed,  9 Dec 2026 03:32:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796787166;
	bh=lmIdGYRs15SfySx/n/pxhTUVxNEcg09zpROvY0uk0R0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=S0tqyxEtfRQq+C2BUkCmBY4UNR/jU04ZmYEpT+XxAkImUKCTv+ancEWc1ZcsarSG4
	 hcKFFo6KHkIwdzwHsNJhmarnQrvjKz6KMnzn5fYrhIAMN69DAYopW1ZbEoP+DOhx/U
	 tVwjBf03YgbiTn9nC8R4pW/TRWxcfVWxI1Hq7gCYHOpyRPpoLMChW0Jh/9+vvD7K4z
	 jfqwtIONi8BsLMekgi5yWCQRTUJsLCMVtv1HonWytEEQ3fxVNAu3kagkjXlQHV0kp9
	 vmu4OzkLU+7lDDdFt8OMxQxx9fIOisUb3jrH5WQskrO6l0HxDpoIhrjNhMnSVKjM5J
	 SmSJsiK7Jasdw==
Subject: Re: [PATCH can-next v7 12/24] can: isotp: ignore
 CAN_ISOTP_CHK_PAD_DATA without CAN_ISOTP_RX_PADDING
From: netdev-bot+sashiko@kernel.org
To: socketcan@hartkopp.net
Cc: linux-can@vger.kernel.org, mkl@pengutronix.de, kuba@kernel.org
Date: Wed, 09 Dec 2026 03:32:45 +0000
Message-ID: <179678716586.3144.2528631651287615073@kernel.org>
In-Reply-To: <20261207-getsockopt-memcg-isotp-v7-12-7f0eff3b5354@hartkopp.net>
References: <20261207-getsockopt-memcg-isotp-v7-12-7f0eff3b5354@hartkopp.net>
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

- [Low] This patch fixes a user-visible bug that has existed since ISO-TP
  was first merged, but the commit message says it deliberately leaves…

--

can: isotp: ignore CAN_ISOTP_CHK_PAD_DATA without CAN_ISOTP_RX_PADDING

This commit changes check_pad() in net/can/isotp.c to return 0 instead
of 1. The case is CAN_ISOTP_CHK_PAD_DATA set without CAN_ISOTP_RX_PADDING
and without CAN_ISOTP_CHK_PAD_LEN. That way the flag is ignored, as
Documentation/networking/iso15765-2.rst describes, and every received
frame is no longer rejected.

> Ignore CAN_ISOTP_CHK_PAD_DATA without CAN_ISOTP_RX_PADDING in this case
> as well, as documented. As this flag combination has never been able to
> receive any PDU, no working setup depends on the old behaviour.
> Therefore the patch has no Fixes tag.

[Severity: Low]
Should this patch carry a Fixes: tag after all?

The return 1 in the !(so->opt.flags & CAN_ISOTP_RX_PADDING) branch of
check_pad() goes back to the original ISO-TP merge:

e057dd3fc20f ("can: add ISO 15765-2:2016 transport protocol")

Since then, this flag combination has gone against the documented
behaviour in iso15765-2.rst:

    CAN_ISOTP_CHK_PAD_DATA: check padding bytes on the received frames
    against rxpad_content; if CAN_ISOTP_RX_PADDING is not specified,
    this flag is ignored.

isotp_setsockopt_locked() accepts this combination for CAN_ISOTP_OPTS.
On those sockets:

- isotp_rcv_sf() drops every SF with EBADMSG.
- isotp_rcv_cf() drops every final CF with EBADMSG.
- isotp_rcv_fc() aborts every multi-frame transmission with EBADMSG.

The commit message says no working setup depends on the old behaviour.
Doesn't that make the fix safe to backport, rather than a reason to skip
the tag?

Without a tag, stable kernels probably won't pick this up. They would
keep a documented option combination that leaves the socket unable to
receive any PDU or send a multi-frame PDU.

Would something like this fit?

Fixes: e057dd3fc20f ("can: add ISO 15765-2:2016 transport protocol")

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207-getsockopt-memcg-isotp-v7-0-7f0eff3b5354%40hartkopp.net

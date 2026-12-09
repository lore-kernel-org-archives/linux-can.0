Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850648;
	b=Q3+EWKMCox7LDsSnsITl3FxSyodePozidnVCfQmjqFCJt0ZwP7fIhIUfWam9I+ECPh4p
	 m5dSA+lONbXpHYQVLpEtkKArMoOXu/m8XUw/JbA9lXppaMiw1NoSjj21J821EHyaZvhXL
	 SyqkAj2fJdNGmWf09CPXYlyAd0fsWM5J5rpg2KtbRYdqvWqxlGoYBHUFqRo7teOXuerK7
	 UaJQBg0DFEQVC4K2ky4mcFxjAJAS/4lcZLC1xFwHIkVJjfj1Nn7CZDMhYz+dl9FiDSKo5
	 2bLXfzVE8PfMaUn1VWMUiQnevA20WwFsvxYWXBsey4AonUkELsnpa1UKqSh6hiXio2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850648;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=QxCtVIuPIEF/jx8CU58rKmPlkXFx6sivkpzPyw1pLVI=;
	b=r2lzxNWmWXmNvaQovNQ8ngO36RzNMQqIW3kxWE0jvzNPWNpgSrYHff4nglpa8MOie0az
	 6s4idm1WrEnj+sgkSQ2VgMxXikfnoiOqt3RH2GTPh+NBPWm3fzKIrhfeuD3qktfE8gEed
	 EvDtXWsq70/xQHSvp34hsaNYBL97fISQRqa2MlJ1W0gyKAZZ2NnSMo+e/FAIpNYISHL5A
	 jzHNpDYCGkUjRbLytDPLToaWIvqmhesgbf8vC9Y0PyTMI+FT3KP/daRXL6cYXhrrvA6dI
	 U3mDG56q0ryMgCxv4YRTXQeMpRXhwVUxUCZufbYDIeXjPKCoy2TsKzD3s3if/LIB9eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="h/WvAR0x";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5807B606A685;
	Wed,  9 Dec 2026 21:10:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h/WvAR0x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 859A11F0092B;
	Wed,  9 Dec 2026 21:10:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796850647;
	bh=QxCtVIuPIEF/jx8CU58rKmPlkXFx6sivkpzPyw1pLVI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=h/WvAR0xf66ITg9E+hiGgCvUZ97u0sgfdeEQ1OD7x9I9h27e4vXy+m1HDZn2VjQjs
	 jSHvFGB8Kr+L/knezFSW7ZQCt9389UFB4tUy/SrCGo+WEpjq4XG6BK0Llqp7u91R0g
	 mLhtNg4JxuM4sUIxpSZ/imUOPrJLMG3zFUtigWMlRoeaJrE0CXM/nYVl31+muEmSRn
	 NagNQ0aLvpbTijuHi5dee5HVXJ6nAKBfZ1u2nefhB5cqAPTVYeDPVasc1+TyziqLLj
	 VoZE9KE0XiiTrJnXwCb7KAe71RALnMCo2EW8hPXEtB+Nu8FSBoufh5wvBs93hknOs4
	 hKaTNRwalk4jQ==
Subject: Re: [PATCH net-next 21/33] can: isotp: ignore CAN_ISOTP_CHK_PAD_DATA
 without CAN_ISOTP_RX_PADDING
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net,
 kernel@pengutronix.de
Date: Wed, 09 Dec 2026 21:10:47 +0000
Message-ID: <179685064712.3148.11855483507019418872@kernel.org>
In-Reply-To: <20261208203310.3507667-22-mkl@pengutronix.de>
References: <20261208203310.3507667-22-mkl@pengutronix.de>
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

- [Low] The commit message contradicts itself.

--

can: isotp: ignore CAN_ISOTP_CHK_PAD_DATA without CAN_ISOTP_RX_PADDING

This commit changes check_pad() in net/can/isotp.c to return 0 instead
of 1 when CAN_ISOTP_RX_PADDING is clear and CAN_ISOTP_CHK_PAD_LEN is not
set. CAN_ISOTP_CHK_PAD_DATA is now ignored in that case, as
iso15765-2.rst documents. Before this change, every received frame was
rejected for that flag combination.

Link: https://patch.msgid.link/20261208-getsockopt-memcg-isotp-v8-12-9048c0f3919d@hartkopp.net

> Ignore CAN_ISOTP_CHK_PAD_DATA without CAN_ISOTP_RX_PADDING in this case
> as well, as documented. As this flag combination has never been able to
> receive any PDU, no working setup depends on the old behaviour.
> Therefore the patch has no Fixes tag.
>
> Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
> Fixes: e057dd3fc20f ("can: add ISO 15765-2:2016 transport protocol")

[Severity: Low]
This isn't a bug, but the commit message contradicts itself. The body
says "Therefore the patch has no Fixes tag.", yet the trailer block
contains a Fixes: tag.

The tag itself looks accurate. The replaced lines in check_pad() came in
with e057dd3fc20f:

	/* no valid test against empty value => ignore frame */
	return 1;

Stable tooling keys on the Fixes: trailer. It would pick this patch up
for trees containing e057dd3fc20f, while the body says no Fixes tag was
intended.

Should either the sentence or the tag be dropped, so the stable intent
is stated only once?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208203310.3507667-2-mkl%40pengutronix.de

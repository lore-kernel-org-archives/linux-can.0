Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850644;
	b=JJ4VfvUrjtPNgnuIdwzoylcJYbDIB2h95gHwkkWzPCHvNTcj63TozijfXvAK2aN1YSpB
	 Q/7+cSvOwrpnIvNmN7qkaLv6i3y1YLjJ9eOUmm/vwEvqHmb8t2pcfgSmGJxlELMAJQozQ
	 6QkU296c1I8z/AC1N4aSW3jZBO4YiLHsPVrwHPqkbiw8RRbIgo6NFTds9SC3GuO9nl6pc
	 PALCT6wXqQKzaw9BNHHykZ7+Vfow8z3RDqVcYFsS8OmfT38Ffug6hQ6RhmDjApmNcANTB
	 333Xx/aA8PqaS8UlQHczyVBJf+67ICoeiuRC98qRoztsSFMWJ9cJsocSFVqO+kYYNCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850644;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=HBu+l+jtnxKf0/JhtNHF0Fiadydm6/XDCOYjqfvPEnc=;
	b=LAuEaHgSxvaf4243dxRtz56AHO2zkNi3cga6LZGnVRoFt56kTCCZn4368zWPAc66wHYF
	 x+bvkmxnIPyMraCENO7WRrcnqiP+WgSU1dgJtKKbJd3shnjBsOfu5YJXmvaakW1BqOm4B
	 yGmYK4X+Jhltlr3nPM18UVh8LIuR+peVqfJPI8WMvh5NOzM3GVvpOtRqmOZDnymsWslDM
	 77qZa9X0UDy+Avj6glHfusg9Ofe5dDbp1h+LXFXORCy7cgBC3f14EahknaaNxFzif4NPj
	 ajPqd+GM5JRt3n7rTFP6+nhB0gpDmPWWSCkSz6gl0CCeAjDWOlOEnkmvYxaStx7UB7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mCLHEQh8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11BFF606A325;
	Wed,  9 Dec 2026 21:10:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mCLHEQh8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3DFF51F0092B;
	Wed,  9 Dec 2026 21:10:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796850643;
	bh=HBu+l+jtnxKf0/JhtNHF0Fiadydm6/XDCOYjqfvPEnc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mCLHEQh8B4FvbnHCg5GxT6sZs8YU6+nQ6P5kZ5kgdR+CwuvsgFrmGKVeaIbTeIxGT
	 F36hQtCJ7pLFcss4zbvN1TAl2i2gJ53ruoSeIZREJBEQtviC/iInrZAsLqNCTUgLec
	 yR1/BNg4EcUH6T3pW0IR20Vu64TLzZ5mxeyjpClrQVyBAmuF2obTf069zGXUIwx8Pu
	 lx8+3Qr6rZVDMJjot3pVekDrdjADpya9jOAHlJEVE+xqxeyBygh91qgyE2sKoD9WXQ
	 +tDvO85qazfH1b+sk88CBwbmy4TDSHs2cQGSguLckQGvNiw8id6bdmm7AQjLRqwho5
	 yPEs9eYu5/YGg==
Subject: Re: [PATCH net-next 14/33] can: isotp: check the CAN_ISOTP_OPTS
 values before applying them
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net,
 kernel@pengutronix.de
Date: Wed, 09 Dec 2026 21:10:42 +0000
Message-ID: <179685064280.3148.13846309352551287436@kernel.org>
In-Reply-To: <20261208203310.3507667-15-mkl@pengutronix.de>
References: <20261208203310.3507667-15-mkl@pengutronix.de>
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

- [Low] The commit message of "can: isotp: check the CAN_ISOTP_OPTS
  values before applying them" contradicts its own trailers.

--

can: isotp: check the CAN_ISOTP_OPTS values before applying them

This patch moves the broadcast flag check in isotp_setsockopt_locked()
in front of the memcpy() into so->opt. A setsockopt() with
CAN_ISOTP_SF_BROADCAST and CAN_ISOTP_CF_BROADCAST both set now fails
with -EINVAL and changes no socket options. The check uses hweight32(),
so more flags can be added to ISOTP_ALL_BC_FLAGS later without touching
it.

Link: https://patch.msgid.link/20261208-getsockopt-memcg-isotp-v8-5-9048c0f3919d@hartkopp.net

> As this only changes the handling of an invalid flag combination, there
> is no Fixes tag.
>
> Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
> Fixes: 9f39d36530e5 ("can: isotp: add support for transmission without flow control")

[Severity: Low]
This isn't a bug, but the commit message contradicts its own trailers.
The body says there is no Fixes tag, and then a Fixes: line follows the
author's Signed-off-by. It may have been added when the patch was applied
without updating the paragraph.

Stable tooling acts on the trailer and ignores the prose. That makes this
patch a backport candidate for every tree that contains 9f39d36530e5
(v5.19 and later).

> Since commit 43c973a0887d ("can: raw, isotp: copy socket options
> outside of lock_sock()") the option values are copied from user space
> into a local buffer before the lock is taken. Check the broadcast flags
> in this copy and reject an invalid combination before so->opt is
> changed.

The new check depends on 43c973a0887d. That commit changed
isotp_setsockopt_locked() to take the pre-copied const void *val buffer,
and the new check reads that buffer:

    const struct can_isotp_options *opt = val;

    if (hweight32(opt->flags & ISOTP_ALL_BC_FLAGS) > 1)
        return -EINVAL;

Trees without 43c973a0887d copy straight from user space into so->opt.
They have no local copy to check, and this patch will not apply there.
The message names 43c973a0887d only as background, not as a stable
dependency.

Which one is intended? If the "no Fixes tag" paragraph is stale, could a
dependency note on 43c973a0887d be added? If the Fixes: line was not
intended, could it be dropped?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208203310.3507667-2-mkl%40pengutronix.de

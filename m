Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796454466;
	b=iVO3piM91Gdh2NBW52Qlwrb2LT1NSqj1Qweit57Lj3vYYh91+o6RhueN/vcZzgZcUbPe
	 IS1Eb8uayWvpie6jOoy7B2d3rQMxqqCu7BIH8f1PDJuSQkcccRijTIf72GS7KhIl5zBEB
	 tYdAjHW4jFJ6AGl38MX6eJ9sG9LS4shVGYsN7/62VcyKBX8MpNddZqssXyMVsQFmLCP+G
	 pCsuD7ptbQ9J0sarm6zoepazKkrlSgy2B3AjPw9xKBA7PxZk9kTnOBHE5F9/heEVYnonf
	 waQ4ZjNii3cd5yIFSka0G+xkd4MePtFuzuARSzzzBGepMNe4ZuADmeIPX1jIdSqMqkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796454466;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=t9TExQVXoq4rO5NtRu59THfyd9rbXmemm098vXcFsco=;
	b=4TaqEkC3C/O0G8LjTyxrVyQUJ1xDwRuh0Q1xzCv+b0dLHRlR9mDZ20bVLR5peT1CtfOn
	 JJNPZHUdhHZnV9TYNImYFrUJTF6FVzYfEBDscDd3CBPdqKbtLKmjpLyP47jbhpvzC7Z9t
	 lvbroV9pr0SoxLLpGjvFtfdRfirKbRh/M50c0c1P1uO1qoh8ekpOQ3pZv1+YaOePU4T2z
	 0n5ntVBI6gv9PRU/f9SjFnG5J2GyydU6XZq2fonURI9R3L1PstFgiL6oTZxDcq1Wtm/k0
	 t7+N2pkDdA4GQaSH3JrZZSRS7FGP4yhqzwp3KtDSmoMTlR1B1uyrOKgGoT15Bc97twA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IB0zQnPO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F26606A322
	for <linux-can@vger.kernel.org>; Sat,  5 Dec 2026 07:07:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IB0zQnPO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53CC41F0092B;
	Sat,  5 Dec 2026 07:07:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796454465;
	bh=t9TExQVXoq4rO5NtRu59THfyd9rbXmemm098vXcFsco=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=IB0zQnPOR8X9aIG59BYDXaa7jmK88FLVPmuxlzRUiSV+1EEO5NGsqjfWX7rjY+XOi
	 7u/qf+r12HxG8U27tWq/wlPaGlrkiorimby/kBZIFOIswswQJALIwYExunAkOXBUFU
	 qNS7+vCegue+yZodxcuA2HngB/98Obdh5qzyT/6PgNFEKkP8Vy+IZiohtWAViXdZbw
	 CrI68QG10IqGCn6DhmG2ierhY7QwxkaVel1AZf/woAqWBgSW8qd5jSweBT7TKMFTsN
	 7GqCagt5PxNvBGuaQcjbgOOdbyW9Ivdh+5UjRgTKw/XNHBVABhU+MIU8kMWCXix1x+
	 5pb8d1EnJ1pcw==
Message-ID: <sashiko-outbox-251191@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v2] can: gw: reject frame format changes in UID
 updates
Reply-To: sashiko-reviews@lists.linux.dev
To: "Hungyu Lin" <dennylin0707@gmail.com>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261204070726.53955-1-dennylin0707@gmail.com>
References: <20261204070726.53955-1-dennylin0707@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Sat, 05 Dec 2026 07:07:45 +0000
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] can: gw: missing discovery, validation, and testing details in
  commit log
--

commit 82712bd6b012184ce66de65f844d9a228b7fff67
Author: Hungyu Lin <dennylin0707@gmail.com>

> can: gw: reject frame format changes in UID updates
>
> UID updates replace only the modification rules of an existing gateway
> job. The job keeps its original flags, while cgw_parse_attr() selects
> modification functions using the flags supplied with the update. A
> request that changes CGW_FLAGS_CAN_FD can therefore install CAN FD data
> operations on a Classical CAN job.
>
> Require all flags to match when updating a job by UID. Changes to the
> other flags are equally ineffective because the job keeps its original
> settings.
>
> Fixes: 456a8a646b25 ("can: gw: add support for CAN FD frames")
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>

[Severity: Low]
As reported by netdev-bot+sinfo@kernel.org on v1 [1], the commit message
does not explain how this issue was discovered, whether it was triggered
or validated at runtime, or how the fix was tested.

Documentation/process/maintainer-netdev.rst requires networking bug fixes
to state these details in plain English when trailers like Reported-by or
Tested-by do not already imply them.  Could this information be added to
the commit log?

[1] https://lore.kernel.org/r/179626519230.3305.2687471770294019714@kernel.=
org

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204070726.5395=
5-1-dennylin0707@gmail.com?part=3D1

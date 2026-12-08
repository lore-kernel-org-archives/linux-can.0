Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756481;
	b=vSiAxugNBvi8OQnBzuhfBVdm621/DLcSrGIG92UsdrQwLKJiAgKAIsIWzAGbP5rNHATK
	 Rfrw5XXmN8HetNbJQ/goceBAAHAgq0Av102Kp/YmQCeXPJKS0hkWfc9R5zgc7rOID06Hg
	 o/1ehRbDal6ddlc12U/SH8pJKdqDz9eqz3lVSKe6GdlM3vX0q2M3wPNWn5HUfjzIqRrp4
	 cw5C0Uzq+HVRBZuYpaohvsRQ1PFE8x9z+MEwbLw5K0Ro4uovaO3V31bpWkSSQcaz6arI3
	 eTq0y7piaOYAyxIvxhKw3lV4sKIXmLEDR16MeyIuRecJ7Yd6PR50xcfgBcFLNgzZNQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756481;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=i7EbOspkWPungVjw3tq4YDoMkmKNAZr9kVk0WOGEshs=;
	b=LayKkQX+KjQTaben3EQIB4XxKcDWB31winT8+LLoV5hbjHk0t4jOgYxxmMJYS1v9PEMY
	 oA6zOIQPFiY88yNGOW2AzuWuriHZkAWp9qL8z+SUjHidyE8iZToNB2Ul7llwq97ZM7iiF
	 YWEB+eJIKDDuY2X0JUM5N6ylUCwYrnWz6XpZxFlElZdfnFZNrtqTOTHsgGU4qlAzsl1gr
	 RvDfra+10ZcSZje8d1c1OpHMz0+GTd7TmYFr458jWOzuX6tMCbheBwiMUY6Ld3gZZ1nnG
	 lkGFGJPCZC3KW7lhqHGaXKk9G8JeMuntiY7az8K8YbUSAs47K5Jq+sTFDuzCVpR4NiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CU7qvSLO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50747606A31D
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 19:01:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CU7qvSLO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F1DB71F0092B;
	Tue,  8 Dec 2026 19:01:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756481;
	bh=i7EbOspkWPungVjw3tq4YDoMkmKNAZr9kVk0WOGEshs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=CU7qvSLOOCJwBJ5jwRG7n0Q5hJzBBpic1cf1o9JWcE0yZJcmPetzbQ9tqpU0kl1Gk
	 bfWtGc+UpmLe1N+8pOxBKBEr11gg+4p9Nsbc4pYACxVe0UzXXXZBmPm12dzMHL81BN
	 VidCUO8LntFe3cf5XO6z0WOP6xCYzUa5U6isBY7+ugaaz/a0i77rJzV9yxYtJpa/wy
	 0hOprtF4rZdoKw1Ms4Veubc0+oOmozhYwm3eokl13VneiC3l2Md54I+W1Xsui3eMfB
	 VFwR//vsmlZ5bF3B1gZ1sA5qogRp5Sp87kdYXqjt6+/tWxyVixwUdhZUi/6E+UmfQ9
	 MFDTD5I+oovyw==
Message-ID: <sashiko-outbox-257293@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 8/9] selftests: can: cover J1939 transport
 abort and timeout paths
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261207190025.3268261-9-mkl@pengutronix.de>
References: <20261207190025.3268261-1-mkl@pengutronix.de>
 <20261207190025.3268261-9-mkl@pengutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 19:01:20 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests: can: j1939_if_index() returns 0 instead of -1 on
  failure
--

commit d3b7952fd0e1a2822f176777c77cec4e763aab19
Author: Oleksij Rempel <o.rempel@pengutronix.de>

selftests: can: cover J1939 transport abort and timeout paths

This commit adds TP CTS block-limit, T2/T3 timeout, and peer abort test
cases to test_j1939_multi.c and updates the timing-mode comment in
j1939_helpers.h.

Link: https://patch.msgid.link/20261130-j1939-selftests-v7-8-2491693ccb8d@p=
engutronix.de

> diff --git a/tools/testing/selftests/net/can/j1939_helpers.h b/tools/test=
ing/selftests/net/can/j1939_helpers.h
> index 193bcdb4e6ca7..7905403231560 100644
> --- a/tools/testing/selftests/net/can/j1939_helpers.h
> +++ b/tools/testing/selftests/net/can/j1939_helpers.h
> @@ -12,7 +12,12 @@
>   *
>   * Timing modes: timer checks use relaxed bounds by default, so that slow
>   * machines such as QEMU in CI pass. Set J1939_STRICT_TIMING in the
> - * environment (any value) for tight bounds on a real machine.
> + * environment (any value) for tight bounds on a real machine:
> + *
> + *	J1939_STRICT_TIMING=3D1 ./test_j1939_multi.sh
> + *
> + * Where a bound differs between the modes, the check picks it with
> + * j1939_timing_ms().
>   */
>  #ifndef __SELFTESTS_NET_CAN_J1939_HELPERS_H__
>  #define __SELFTESTS_NET_CAN_J1939_HELPERS_H__

[Severity: Low]
Does j1939_if_index() in tools/testing/selftests/net/can/j1939_helpers.c
return 0 instead of -1 when CANIF cannot be resolved?

Introduced in commit "selftests: can: add J1939 test helper header and
library", j1939_if_index() returns if_nametoindex(CANIF) directly, which
returns 0 on failure.  That contradicts the -1 contract just above this
hunk in j1939_helpers.h.

Because J1939_SETUP_IFINDEX() in j1939_tests.h checks
ASSERT_GE((self)->ifindex, 0), a 0 return passes setup silently and tests
fail later with ENODEV from bind() instead of logging the ifindex error.

Returning -1 when if_nametoindex() returns 0 would match the documented
contract and make J1939_SETUP_IFINDEX() catch an unresolved interface.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207190025.3268=
261-1-mkl@pengutronix.de?part=3D8

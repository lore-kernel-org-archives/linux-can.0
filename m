Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848550;
	b=P4X1pqDStW9A/p1ZP3zvobpNccvdhv4D2VYr98eAZKrLx3d/10qarBo/LmwCntKhLHHq
	 WGV5BhLHWWq5uekQp3bG1zsmlYDoEdbnzg9Vbrq2wq8iLP8XWI2dG7zgFeCT/wQtrzrxI
	 Z97RbTtBImqVkjXCqTeEm2YNYJxLMc2NFRntZxcdGLZAkRqb/4mFIxxb+3Wo+1Tfy0Tv6
	 AOpk9+EqNLbwfsT1jRIySWtClY6L07YQ62hXZkOt3Cy6s1tko7ZQZrOb78x/+ZpH9rN+j
	 YAamOYjgm24FpjHErzodnZ4BXUacnNrYu43MuBIczbqkA7HcJWeNfWWIht/FEqLkxNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848550;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Z6wDi1ZqHZ9+Xvg/hsvPpg65vdx7OM41YEGa0DHz+vI=;
	b=gP5kRnvOP6J3vfYUSnlbHX/cX+dMC0UoWC1Bt8RLp7i/Cw9DBjaMOuz13zEgqkb+KyMK
	 xOiY+3cX10Pbm2yGiySLPxAD+iUnH9A4GzynmFOghYzYohiMIHyGFAjiT+q8bxrc2MhLv
	 bM7as86TsmrvBo/HwlQdOlTzo5yVgXXlDIRgBXLHomd3QsF01Zgaojf2hktyanhqc96k/
	 z8fE6edXmT2zUAwpYjt9gi8Pyqqbr9tIArz/g9ZLMYri7rbw5d1G5QrYoKL0fGcOdTwLZ
	 V6V9kcTgruE7UfxJ6S0rGp0YrpVbKzFLoPPMV0oKzC+EsV6wW+htW99lkItaafh2V/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfkS10lS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 188D7606A688
	for <linux-can@vger.kernel.org>; Wed,  9 Dec 2026 20:35:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfkS10lS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F36C1F0092B;
	Wed,  9 Dec 2026 20:35:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796848549;
	bh=Z6wDi1ZqHZ9+Xvg/hsvPpg65vdx7OM41YEGa0DHz+vI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=OfkS10lS+dfhRfJFAf1OHHue6AG/pTYQeJIZ+Qvf8GR4FQsvPPy749/yvWGfIigqX
	 j+PuV6mM5D6aFQRI2SkwbQAdYIWDqHtouTae2umawqhJhyqfVh9R3K1f7QwYItGc55
	 MtC9x+Aj/dhMyftXELbJgAIbS1RlcQz4swwtC0lLWibPgVfjOgF2EOPiOsOazMyXiu
	 h+SDqhufQ/sSh5py1mkzFyds1ze838oXgiP5rsY12ZVvmxPY2K7N2yC4s0T+FjqoQz
	 +6RcrbtqGe7+iE18EIv1S60uxnVg0eI5PNKF6SocpCD+e+MkU2sHGr1uHr2IDK12qI
	 t/W9BAZ/QnVJQ==
Message-ID: <sashiko-outbox-259618@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 02/33] selftests: can: add J1939 test helper
 header and library
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261208203310.3507667-3-mkl@pengutronix.de>
References: <20261208203310.3507667-1-mkl@pengutronix.de>
 <20261208203310.3507667-3-mkl@pengutronix.de>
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
Date: Wed, 09 Dec 2026 20:35:49 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] selftests: can: j1939_if_index() returns 0 instead of documented
  -1 on failure
- [Low] selftests: can: j1939_test_main() skips/fails without
  ksft_exit_*() wrappers
- [Low] selftests: can: unused linux/if.h with net/if.h breaks non-glibc
  builds
--

commit 8df2e092d445b74a972cb4799c0a7a422ab28781
Author: Oleksij Rempel <o.rempel@pengutronix.de>

selftests: can: add J1939 test helper header and library

This commit adds the shared C helpers, kselftest harness macros, CAN
gateway setup tool, and shell library used by the J1939 selftests.

Link: https://patch.msgid.link/20261130-j1939-selftests-v7-2-2491693ccb8d@p=
engutronix.de

> diff --git a/tools/testing/selftests/net/can/j1939_helpers.c b/tools/test=
ing/selftests/net/can/j1939_helpers.c
> new file mode 100644
> index 0000000000000..5cbeb26d8404e
> --- /dev/null
> +++ b/tools/testing/selftests/net/can/j1939_helpers.c

[ ... ]

> +int j1939_if_index(void)
> +{
> +	return if_nametoindex(CANIF);
> +}

[Severity: Low]
Does j1939_if_index() violate the return-value contract documented in
j1939_helpers.h?  The header states that helpers returning an ifindex
return -1 on failure, but if_nametoindex() returns 0, so a caller
checking for a negative return would miss a failed lookup.

Either return -1 when if_nametoindex() yields 0, or change the return
type to unsigned int and update the header comment.

[ ... ]

> diff --git a/tools/testing/selftests/net/can/j1939_helpers.h b/tools/test=
ing/selftests/net/can/j1939_helpers.h
> new file mode 100644
> index 0000000000000..87961b5bbb15c
> --- /dev/null
> +++ b/tools/testing/selftests/net/can/j1939_helpers.h

[ ... ]

> +#include <net/if.h>
> +#include <sys/socket.h>
> +
> +#include <linux/build_bug.h>
> +#include <linux/can.h>
> +#include <linux/can/j1939.h>
> +#include <linux/can/raw.h>
> +#include <linux/if.h>

[Severity: Low]
Can including both net/if.h and linux/if.h break non-glibc builds?  In
include/uapi/linux/libc-compat.h, the _NET_IF_H guards that suppress
duplicate struct ifreq/ifmap/ifconf definitions are gated on __GLIBC__,
so musl builds fail with redefinition errors.

Neither linux/if.h here nor sys/ioctl.h in j1939_helpers.c is used after
switching to if_nametoindex(), so both includes can be removed.

[ ... ]

> diff --git a/tools/testing/selftests/net/can/j1939_tests.h b/tools/testin=
g/selftests/net/can/j1939_tests.h
> new file mode 100644
> index 0000000000000..dcff7ec5bc6cd
> --- /dev/null
> +++ b/tools/testing/selftests/net/can/j1939_tests.h

[ ... ]

> +static inline int j1939_test_main(int argc, char **argv, unsigned int fl=
ags)
> +{
> +	const char *raw_ifname;
> +	const char *no_peer;
> +	const char *ifname;
> +
> +	ifname =3D getenv("CANIF");
> +	if (!ifname) {
> +		fprintf(stderr, "# CANIF must name the test interface\n");
> +		return KSFT_SKIP;
> +	}
> +	strncpy(CANIF, ifname, sizeof(CANIF) - 1);
> +
> +	raw_ifname =3D getenv("CANIF_RAW");
> +	if (!raw_ifname || !*raw_ifname)
> +		raw_ifname =3D ifname;
> +	strncpy(CANIF_RAW, raw_ifname, sizeof(CANIF_RAW) - 1);
> +
> +	j1939_needs_raw =3D flags & J1939_NEEDS_RAW;
> +	no_peer =3D getenv("J1939_NO_PEER");
> +	if (j1939_needs_raw && no_peer && !strcmp(no_peer, "1")) {
> +		fprintf(stderr, "# J1939_NO_PEER=3D1, but CAN_RAW peer needed\n");
> +		return KSFT_FAIL;
> +	}
> +
> +	if (can_proto_missing(SOCK_DGRAM, CAN_J1939)) {
> +		fprintf(stderr, "# kernel lacks CAN_J1939\n");
> +		return KSFT_SKIP;
> +	}
> +	if (j1939_needs_raw && can_proto_missing(SOCK_RAW, CAN_RAW)) {
> +		fprintf(stderr, "# kernel lacks CAN_RAW\n");
> +		return KSFT_SKIP;
> +	}

[Severity: Low]
Should these early-exit paths use ksft_exit_skip() and
ksft_exit_fail_msg() instead of fprintf() and bare returns?  Printing to
stderr and returning directly omits KTAP skip and bail-out lines when a
test binary is run standalone or parsed by a KTAP runner.

kselftest_harness.h already includes kselftest.h, so those wrappers can
be used directly while preserving the exit codes expected by
j1939_lib.sh.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208203310.3507=
667-1-mkl@pengutronix.de?part=3D2

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850641;
	b=2tRv85h++Bs/xyRQYX/zr+Sw1gzjKmiEooB3f3FCHIo2YVOQ6q0LrHcjbvdbegTaBZK6
	 n7njCn87wPHDRp5v/5zu+Dp7+ZIQRXTC16MKegy9g02aDKpWIP+TJq3kYlGFLgDYejp9V
	 XXMZQvVYvI9dobYJsAHRtyN+TLk5ZzRSk90OqfwIrC9PHiXWJ3Plg8OMgD3CRS6w9BJIi
	 pUvRpd6GeJqKMeavge/4GnipQ2Gfkwd4qRfHGAvogFWX7Dg/BQOE8eOwQPyhj3URBKJ9H
	 qdhaA11d61uAHWvV7D6iJ7fxmlIX0VnNh+XkyBsC8EcdNKPODY1kHluSmucbtN8p4RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850641;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=I6J5bfGE7qEYyWZ8aQsIdvDC7y90Xiqoj1TZiTq0xvk=;
	b=s+0LXETXGyzSmK3uxk2Pnh3DvZ1TJtSudubbVlTJRQNO5riqPiZzQRTzfd1wjazpnhTV
	 jeS3lLbKwUSTnQJivs+fqnLDopKHh1Min1ZUR7rLUqimgubg8GvMU5wymyyRn/jseSCnX
	 7cuAc/rLnl7sP5V+yVw3CjbwqOurFnyiefd2OJswU0iSfmvFdYenQDHzV/g/uqERfKao4
	 ygGjhRuH5J0fRox4Fcg1Q5ykR6PVrqWyYi1gIUZ5at2/p54yKPmbiZo58QDh2MO0I4BCC
	 77HgB/98uPsNUWbltMrOhB2WUfdmL1LagB0V2qDMR4pHxgIj4Oz+j+DjNjcGIbbH7Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C1KCNyUM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE244606A31A;
	Wed,  9 Dec 2026 21:10:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C1KCNyUM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A15F1F00936;
	Wed,  9 Dec 2026 21:10:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796850641;
	bh=I6J5bfGE7qEYyWZ8aQsIdvDC7y90Xiqoj1TZiTq0xvk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=C1KCNyUM4K0i13We+pxxL1SvEdGFv1ZAIadACD8I/N/En6qdHn3JhnAk6S/MBbl3n
	 o6Fno35Cybd/tmPidgTfhzcBooFvKE8MBsA0GPveUNDGP4ehs97GE2/g/ktHIRcjwx
	 +uEQsgyEaDIMLSnVBpvY2LXwb0VojTpxlc+THWsFm13VzWIvZc/D4BJKaqjxN2RS17
	 17sJZzlHYQabHeIDSatU0HzUU891PIJzS6z+P6ob4Lgb3YhthW4T30tg1LgRm0CGkO
	 lFyl5uSzDnO9LncxAPIwuCWs2k8Ide43OVpUQZXuC90jx7UEchpXWzkamALm0Uqm+k
	 7QcFIT3Vy25sQ==
Subject: Re: [PATCH net-next 02/33] selftests: can: add J1939 test helper
 header and library
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, mailhol@kernel.org, socketcan@hartkopp.net,
 kernel@pengutronix.de
Date: Wed, 09 Dec 2026 21:10:40 +0000
Message-ID: <179685064066.3148.13823831981440729160@kernel.org>
In-Reply-To: <20261208203310.3507667-3-mkl@pengutronix.de>
References: <20261208203310.3507667-3-mkl@pengutronix.de>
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

- [Low] j1939_helpers.c still includes <sys/ioctl.h> (line 4), but no
  ioctl is used after the maintainer replaced ioctl(SIOCGIFINDEX) with…
- [Low] The comment at the top of j1939_helpers.h says that "Helpers that
  return a file descriptor or an ifindex return -1 on failure." The only…

--

selftests: can: add J1939 test helper header and library

This adds the C helpers, the kselftest harness glue and the j1939_lib.sh
runner that the upcoming J1939 selftests share. It also adds j1939_gw, a
small tool that sets up CAN gateway rules so the CAN_RAW peer can run on
its own vcan interface.

Link: https://patch.msgid.link/20261130-j1939-selftests-v7-2-2491693ccb8d@pengutronix.de

> diff --git a/tools/testing/selftests/net/can/j1939_helpers.c b/tools/testing/selftests/net/can/j1939_helpers.c
> new file mode 100644
> index 0000000000000..5cbeb26d8404e
> --- /dev/null
> +++ b/tools/testing/selftests/net/can/j1939_helpers.c
> @@ -0,0 +1,506 @@
> +// SPDX-License-Identifier: (GPL-2.0-only OR BSD-3-Clause)
> +/* Code of the shared J1939 selftest helpers, see j1939_helpers.h. */
> +#include <sched.h>
> +#include <sys/ioctl.h>

[Severity: Low]
This isn't a bug, but is <sys/ioctl.h> still needed here?

The commit message notes:

    [mkl: use if_nametoindex() instead of ioctl(SIOCGIFINDEX)]

After that change, j1939_if_index() and open_raw_rcvbuf() both look up
interfaces with if_nametoindex(). Nothing in j1939_helpers.c calls
ioctl() or uses a SIOC* or FIO* macro, and that is still true at the end
of the series.

Could the include be dropped?

[ ... ]

> diff --git a/tools/testing/selftests/net/can/j1939_helpers.h b/tools/testing/selftests/net/can/j1939_helpers.h
> new file mode 100644
> index 0000000000000..87961b5bbb15c
> --- /dev/null
> +++ b/tools/testing/selftests/net/can/j1939_helpers.h
> @@ -0,0 +1,283 @@
> +/* SPDX-License-Identifier: (GPL-2.0-only OR BSD-3-Clause) */
> +/*
> + * Shared helpers for the J1939 selftests.
> + *
> + * The individual tests are standalone kselftest binaries. This header
> + * declares the helpers they share, and j1939_helpers.c holds their code.
> + * The parts that use the kselftest harness are in j1939_tests.h.
> + *
> + * Helpers named *_ok() return true on success and false on failure, with
> + * errno set where a system call failed. Helpers that return a file
> + * descriptor or an ifindex return -1 on failure.

[Severity: Low]
Does this comment match what j1939_if_index() returns?

tools/testing/selftests/net/can/j1939_helpers.c:j1939_if_index() {
	return if_nametoindex(CANIF);
}

if_nametoindex() returns 0 on failure, never -1. The only caller,
J1939_SETUP_IFINDEX() in j1939_tests.h, checks against the code rather
than the comment:

	(self)->ifindex = j1939_if_index();
	ASSERT_GT((self)->ifindex, 0)

Suppose a later test follows this comment and checks for -1. It would
miss a failed lookup and go on with ifindex 0. For an AF_CAN bind(),
ifindex 0 means any interface.

The comment seems to predate the switch from ioctl(SIOCGIFINDEX) to
if_nametoindex(). Should it say that the ifindex helper returns 0 on
failure? Or should j1939_if_index() turn 0 into -1?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208203310.3507667-2-mkl%40pengutronix.de

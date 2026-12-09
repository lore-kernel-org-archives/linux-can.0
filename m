Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796805637;
	b=fyHa93ieQPtMcZo7aMah6nwEAc5OaPYIegZ+UFuoUQphwlYBy7geRMDPlz6euOcODqTE
	 cflsFDHglrM9HHF5CFplDawThy3iN4aX8IZiywmQa9zRDrL4C/4tSe/wQRGX1MlXvlUKw
	 P57AFZxp7T5oiiNDhGI2zWjZotpoht4vtyVERkeXz/q5mkUjjcsj9En4bho7AncH3y+UJ
	 +oUP0fAVZS68fghxkwyWKh+nJV8HyVxJn9blqwTJ3ADlhuLrKt74LvVj4Bji9fNDBHEal
	 Y+Fngb15pr2hDo5OE6yyFZ1hnpHQrFj+QsO+O1ZrUZIq3HWE6kI1AocL+Nr/ICR+tbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796805637;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=9Y9aj380Fo4W+DR9OG0sXuuuj8P6pXj95MPerpE9MC8=;
	b=v2ausfGLlURPvPvp3OfqzIN4UCOy9ILHZe4TnrcAp2hHaWDr7xJ7IzkGHFyw2ay2pUqQ
	 AACUs9AoGw3tHdfg5jd7i5W7bte+ovhe/XWDUYQ+StqWw1QEFfUKx0sIECC0vcRMoC4Hm
	 JY+siPnG6/BjV3HUNGMSXhDkXfF2N5BV3rySBmK97AdHm0aaIcW1CJfR380Zd/zjyU5nq
	 eZvq1WbIrzJeIrwkh39feWrkJ1r7u/QN1aXYhvasB4o31jhnB15K6c+1GmaRamBiTQKf0
	 O4GFE7B0PhrK3LFDXHfAXggi2BCpiSyEPX3w8Qk4+HBDbBGW6mqAfejhQas5klCqxlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=il8TjeFa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C06F606A33C;
	Wed,  9 Dec 2026 08:40:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=il8TjeFa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B74721F0092B;
	Wed,  9 Dec 2026 08:40:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796805637;
	bh=9Y9aj380Fo4W+DR9OG0sXuuuj8P6pXj95MPerpE9MC8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=il8TjeFa+vokr2wVW0B+nG6fMb+1VlwEt23eCw0JDc7A8VY3897slpafxMseIDm+y
	 5c4z7we7FepsDkHqztg5UctcM7QtmIhuNvgYf3DEoDz4jpoUB+pt2itSuaZJSYvFJL
	 +K2i70VIyoF3LnmR4mnCRTeKMU22iI5f6xkSuzzNX09IwaZiIqO1XPYG3arkbAxIrE
	 KgbVKH/dj0nDLLphpH6fg1k79hOq+l4UJIGKIT1xOfDwXDSpz5Zq5IH1iZwYvNaT2H
	 gdGiFXAFDx2IpdhwpZ5tzpQB7jbIJfelnuSHahl5DLrXov5RAFv8YCng6UCaZIHVCT
	 U5HKGjhH7KFuQ==
Subject:
 Re: [PATCH net-next 3/9] selftests: can: add J1939 base functional tests
From: netdev-bot+sashiko@kernel.org
To: mkl@pengutronix.de
Cc: netdev@vger.kernel.org, davem@davemloft.net, kuba@kernel.org,
 linux-can@vger.kernel.org, mailhol@kernel.org, kernel@pengutronix.de,
 linux-kselftest@vger.kernel.orgd, fmaurer@redhat.com, o.rempel@pengutronix.de
Date: Wed, 09 Dec 2026 08:40:36 +0000
Message-ID: <179680563624.3144.8328043986243349361@kernel.org>
In-Reply-To: <20261207190025.3268261-4-mkl@pengutronix.de>
References: <20261207190025.3268261-4-mkl@pengutronix.de>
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

- [Low] The ifindex lookup check in the J1939 fixture setup can never
  fail.

--

selftests: can: add J1939 base functional tests

This adds a kselftest that sends between CAN_J1939 sockets over vcan. It
checks payload integrity for single frame, TP and ETP sizes and the
boundaries between them, plus single-frame and BAM broadcast. It also
enables CAN_J1939, CAN_RAW and CAN_GW in the selftest config.

Link: https://patch.msgid.link/20261130-j1939-selftests-v7-3-2491693ccb8d@pengutronix.de

> diff --git a/tools/testing/selftests/net/can/test_j1939_base.c b/tools/testing/selftests/net/can/test_j1939_base.c
> new file mode 100644
> index 0000000000000..e36f5117a54ec
> --- /dev/null
> +++ b/tools/testing/selftests/net/can/test_j1939_base.c
> @@ -0,0 +1,241 @@

[ ... ]

> +FIXTURE_SETUP(j1939_base)
> +{
> +	self->tx = -1;
> +	self->rx = -1;
> +	self->rx_no_bcast = -1;
> +	J1939_SETUP_IFINDEX(self);
> +}

[Severity: Low]
This is the first user of J1939_SETUP_IFINDEX(). Can its abort ever
trigger?

The macro in j1939_tests.h says it will "abort the test if it cannot be
found". It checks for that like this:

    (self)->ifindex = j1939_if_index();
    ASSERT_GE((self)->ifindex, 0)
        TH_LOG("failed to resolve ifindex for '%s': %d", ...

But j1939_if_index() in j1939_helpers.c just returns the result of
if_nametoindex():

    int j1939_if_index(void)
    {
        return if_nametoindex(CANIF);
    }

if_nametoindex() returns 0 on failure, not -1. So ASSERT_GE(0, 0) passes.

The j1939_helpers.h header also says "Helpers that return a file
descriptor or an ifindex return -1 on failure", and j1939_if_index()
doesn't follow that.

If CANIF is missing, for example when test_j1939_base runs without the
j1939_lib.sh setup, the fixture carries on with ifindex == 0. Each test
then fails later in this path:

    pair_up_ok()->j1939_open_flags()->bind()->j1939_sk_sanity_check()

with -ENODEV:

    if (!addr->can_ifindex)
        return -ENODEV;

The user then sees "# open rx failed: 19" instead of the documented
"failed to resolve ifindex" message.

open_raw_rcvbuf() in j1939_helpers.c and main() in j1939_gw.c both
already treat a 0 return from if_nametoindex() as failure.

Would it make sense to use ASSERT_GT(..., 0) in J1939_SETUP_IFINDEX()?
Or j1939_if_index() could return -1 when if_nametoindex() returns 0, as
the header says. This mismatch is still present at the end of the
series.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261207190025.3268261-1-mkl%40pengutronix.de

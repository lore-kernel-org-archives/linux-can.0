Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798320376;
	b=ReiRt+rPLUaGnyn3xekGupZZOVWa1rRnAEuoPuXXULeqMIJsTr20NVOkrIDviRLRQOpF
	 ua+tS98GDniHhrB037PwCtRownpJFW6KQuMRoQmiuaEwyFPSk5eVGlyf5/sZmWQU6kldg
	 DCPOWWKMzPUMCZdt7MknkCJ2ayu06xraPYaMjV7wj4VUrlomZzSzQ4j0BTJj4Vkizu5O2
	 lOVzJwQGXCWFaYBCQsNjTOmq09u35eSv6FPx155mlKhYqTTbH2XUB89TW4Ze6HaATlZ92
	 iZ31FVP6QlqvBkfBi8Upkxc1YT2ia7amZVfsAFAqhGkZDV3ade7xe+ImvF9/3d7my+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798320376;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=bLntrNFqBqUUmZvpK2f1HSmwSngU/3gBMEqhlrQi0+U=;
	b=WL5HuJcVGFP5+jhczg4BthdONfv1eabD+3MjSdg7m/F8EsCcEuvHxxiZxt/CrtbZVl0Q
	 WOV4RPU5jdEAvlk3zENVgV4WaG2Boqc/48o8PPoq0gpWpA6zlCmKQoSso4kK+geKQzfbT
	 v8BNT42M/Py4wEm7/j79IKpJsWr0irOPgHBveQu9PZCkFE4xTpaE4PLJIytuAsBUrI6PX
	 wX9HrdN2ISJerPrKeKlUkVxBZIjj2JffBkQNPgboaobUDIphJtje9kgS+Y8fKdgd/RWPP
	 1litk3Fu8rlHwuxDhhFoxC9zwS94s6kKK5Tx1ivZ8+WRr5xsQGFJyp1DF5+S2Va+3lA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EzLJfgA0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8936606A320
	for <linux-can@vger.kernel.org>; Sat, 26 Dec 2026 21:26:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EzLJfgA0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D39E1F000DD;
	Sat, 26 Dec 2026 21:26:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798320376;
	bh=bLntrNFqBqUUmZvpK2f1HSmwSngU/3gBMEqhlrQi0+U=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EzLJfgA0DfMivfJAZlvt6vjodYufCsN/iJvQT0DvEHQ8Y+XzEdwszCLN+BBZQNV9Y
	 BoGpvoco7KJiDxQp0+7Uv7o/kfKvNIzAvxIZCTPBNgyd8q/03MIohmJDGPZyn3TwgF
	 DnP+UNEI8oQv2i/eupHJUvVYh1ooS+bhpHTXQn6Af6RmGJdPZ2J9MFrFP13JOZlzgo
	 NWkktCOF3XoGgc7sh9c1B0Di0YBNnBR2j91uwInA9twSk8jYlU6NQYIExkh0aIdWld
	 feZ0RlzmeSdKZbw/CUEy1Ct2FZHnGwed8EFrV73d79hjEsaVFYmvLEkvsgVwVNLPEk
	 9TkPEHCgUvrhw==
Message-ID: <sashiko-outbox-289259@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can v3 2/3] selftests: can: add a test for vxcan with
 can-gw
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmVuamFtaW4gQXJlZ2dlciAoSEVTUyBBRyk=?= <benjamin.aregger@kognetwork.ch>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261225212533.1586186-3-benjamin.aregger@kognetwork.ch>
References: <20261225212533.1586186-1-benjamin.aregger@kognetwork.ch>
 <20261225212533.1586186-3-benjamin.aregger@kognetwork.ch>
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
Date: Sat, 26 Dec 2026 21:26:15 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests: can: add_pair() masks vxcan link-up and carrier
  failures as skips
- [Low] selftests: can: test_vxcan_gw.sh defers signal ignore until
  cleanup()
--

commit c4a3313d732c0ae34364c54987a45e8bdce7da8b
Author: Benjamin Aregger (HESS AG) <benjamin.aregger@kognetwork.ch>

selftests: can: add a test for vxcan with can-gw

This commit adds test_vxcan_gw.sh and its C helper test_vxcan_gw to test
CAN frame forwarding and hop-limit handling across vxcan pairs with
can-gw, both across network namespaces and within a single namespace.

Link: https://lore.kernel.org/linux-can/c589afaf-7ace-4055-b2c8-2dac4bc6bae=
7@hartkopp.net/

> diff --git a/tools/testing/selftests/net/can/test_vxcan_gw.sh b/tools/tes=
ting/selftests/net/can/test_vxcan_gw.sh
> new file mode 100755
> index 0000000000000..f930b987ed0a2
> --- /dev/null
> +++ b/tools/testing/selftests/net/can/test_vxcan_gw.sh
> @@ -0,0 +1,399 @@

[ ... ]

> +# add_pair NS NAME PEER_NS PEER_NAME - the end that is set up first only
> +# transmits once the link watch has seen the carrier, so wait for it.
> +add_pair()
> +{
> +	ip -n "$1" link add name "$2" type vxcan peer name "$4" netns "$3" &&
> +		ip -n "$1" link set dev "$2" up &&
> +		ip -n "$3" link set dev "$4" up &&
> +		{ busywait "$WAIT_MS" link_up "$1" "$2" ||
> +			{ echo "$2 has no carrier"; false; }; }
> +}

[ ... ]

> +test_forward_same_index()
> +{
> +	local name=3D"forward, peer and destination with the same index"
> +
> +	RET=3D0
> +
> +	if ! setup_topology 0; then
> +		log_test_skip "$name" "cannot create the interfaces"
> +		return
> +	fi

[Severity: Low]
Does chaining link bring-up and carrier detection into add_pair() mask
vxcan regressions as skips?

All six test cases treat any non-zero return from add_pair() or
setup_topology() as a skip.  Once "ip link add ... type vxcan" succeeds,
a failed "ip link set ... up" or a carrier timeout means vxcan is present
but broken and should fail the test rather than skip it.

Splitting interface creation from link bring-up and carrier waiting would
let missing kernel features skip while keeping bring-up and carrier
failures visible.

[ ... ]

> +cleanup()
> +{
> +	# The timeout of the selftest runner sends SIGTERM more than once: a
> +	# second one must not end the cleanup.
> +	trap '' HUP INT TERM

[ ... ]

> +GW_MODULE=3Dkept
> +NS_GW=3D
> +NS_BOX=3D
> +trap cleanup EXIT

[Severity: Low]
Can a second SIGTERM from the selftest runner still abort teardown before
cleanup() ignores signals?

tap_timeout() in tools/testing/selftests/kselftest/runner.sh wraps tests
in nested timeout invocations with identical durations, delivering
multiple SIGTERMs back-to-back:

runner.sh (tap_timeout)           test_vxcan_gw.sh
timeout sends SIGTERM #1
                                  exits on SIGTERM, enters cleanup()
timeout sends SIGTERM #2
                                  <-- terminated before trap '' HUP INT TERM

Because HUP, INT, and TERM are untrapped at top level, they stay on
Bash's terminating-signal path until cleanup() runs "trap '' HUP INT
TERM".  If the second SIGTERM arrives in that window, NS_GW and NS_BOX
leak and can-gw can be left loaded, unloaded, or stuck at max_hops=3D2.

Trapping HUP, INT, and TERM at top level to ignore further signals,
disarm EXIT, run cleanup, and exit (as in
tools/testing/selftests/drivers/dpll/dpll_basic.sh) avoids this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261225212533.1586=
186-1-benjamin.aregger@kognetwork.ch?part=3D2

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798407376;
	b=u+AKjdCeMB0sgZ6wRs/5Ivyz3X0F05HMLtAp0ASDbw+x28MsAnwgARi7BihYeCo5svzJ
	 oGqJRBKTo6fXURUJmbhRGDz3j+eq9/NM3pqdWjBAJWnfoGpogtW9EzAnVZMHJuQb3nQSh
	 OzS14ZHl7EQqyG8kbAyEZugtD4uPNhkwHzgdm9JvGlR970Ua/mnueXSKgzNTAhwcNW7x4
	 oyLBwjejbcvEWOk7Eb0RNCJeN1ZzhdwX0x4CD+0tGBWVFK+7Dyhd57G3a+sMH3TQkEpS/
	 BH03svz7MMh4R3oTl0/mCr4Jx2ACbl3BWjTvP6amP9cwQi1TziqO8GxqnIrbrhgSXVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798407376;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=/D2FgMekOrLgKpoOZbZ5jVQN+Dx/BG0wXO+9IJ19YoM=;
	b=m6smqZ1oF3ijJzYo2TVGEpriUOag4zaRQGC3PeLSZc9mcnycoBTlEut3mJcn2zw9nZDZ
	 x13JzF3EEYIBb9IJGsULnKjwLNsgAv8d1Ke2FGo1xCeuKXID+YfUsTfmW852ymoSpWdTN
	 S++NGqbeUocsugccu1rQ/e8MYFcCK4FkxkcLUaF69Nb4k+vRuT6TBDiahQRAPmP0gq3Wo
	 5BHX+iHqb22qzgryj8jBoODrHiA8VeEw6qEsX1dZZL+GDAgq/4PSDzBJDJqyMiqEGjiij
	 FPcmuy12cKdVgfgcnWQHIFvh70c/MJRXixAaFy2XGclPY660PJqregZ+JO0X+/FUD7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+P5prQK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B35E4606A334
	for <linux-can@vger.kernel.org>; Sun, 27 Dec 2026 21:36:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F+P5prQK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54F511F000D9;
	Sun, 27 Dec 2026 21:36:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798407376;
	bh=/D2FgMekOrLgKpoOZbZ5jVQN+Dx/BG0wXO+9IJ19YoM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=F+P5prQK9S3jxNFkrVbvFnOgde2Hh8dERDigmNt0uvbXl/esMq1Lor0KfZsMbqUqG
	 0O5vFexxFCTZg/lGCFYDWPYjvN1Ee3BFcLqCItSjFpTOY8FGyFLxOPhmm3Zle6GPso
	 flciGJnD6bWamPfshscC9HhRBax9+T3HDKw5DqbYjL/PT7uGZW/hoohy3j2iktGmV6
	 AaLqfQesIRXMaZYR9lx2cLbmpyCzbgqL+Y64mBx519ZkTlo7G0DJNGi4mUsqz1oyhD
	 KKrzgzN6FsEGzQV5hJv9oNcXQ3ngorFPlQ4d3YVY/VDLbXn5B4inla8egtKebFwqh7
	 A9FELo/g2X6wA==
Message-ID: <sashiko-outbox-289808@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can v4 2/3] selftests: can: add a test for vxcan with
 can-gw
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmVuamFtaW4gQXJlZ2dlciAoSEVTUyBBRyk=?= <benjamin.aregger@kognetwork.ch>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261226213526.238269-3-benjamin.aregger@kognetwork.ch>
References: <20261226213526.238269-1-benjamin.aregger@kognetwork.ch>
 <20261226213526.238269-3-benjamin.aregger@kognetwork.ch>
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
Date: Sun, 27 Dec 2026 21:36:15 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] selftests: can: add_pair() masks vxcan bring-up and carrier
  failures as skips
- [Low] selftests: can: test_vxcan_gw.sh lacks top-level HUP/INT/TERM
  cleanup traps
--

commit b079dabc72d73d26b3d706fd4ea27c7c5e2aa27f
Author: Benjamin Aregger (HESS AG) <benjamin.aregger@kognetwork.ch>

selftests: can: add a test for vxcan with can-gw

This commit adds test_vxcan_gw.sh and its C helper to test CAN frame
forwarding, echo suppression, and hop-limit handling across vxcan pairs
with can-gw.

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
Does add_pair() mask vxcan bring-up and carrier failures as skips?

All six test functions treat any failure from setup_topology() or
add_pair() as a skip with "cannot create the interfaces".  Once ip link add
for vxcan succeeds, a failure in ip link set up or a link_up timeout means
the feature is present but broken, so skipping hides a regression.

Separating device creation from link bring-up and carrier checks would let
missing kernel support skip while reporting bring-up or carrier failures.

[ ... ]

> +cleanup()
> +{
> +	# The timeout of the selftest runner sends SIGTERM more than once: a
> +	# second one must not end the cleanup.
> +	trap '' HUP INT TERM

[ ... ]

> +trap cleanup EXIT

[Severity: Low]
Can back-to-back SIGTERM signals still abort cleanup() before it runs?

tap_timeout() in tools/testing/selftests/kselftest/runner.sh wraps each
test in nested timeout invocations with identical durations, delivering
multiple SIGTERMs on timeout.

Because HUP, INT, and TERM are untrapped at top level, a second SIGTERM
arriving after the first begins exit teardown but before cleanup() runs
trap '' HUP INT TERM terminates the shell.  That leaks NS_GW and NS_BOX
and can leave the global can-gw module loaded, unloaded, or at max_hops=3D2.

Installing a top-level trap for HUP, INT, and TERM that ignores further
signals, disarms EXIT, calls cleanup(), and exits would close this window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226213526.2382=
69-1-benjamin.aregger@kognetwork.ch?part=3D2

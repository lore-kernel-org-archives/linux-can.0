Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798146704;
	b=T0bQUSKD/HGpffY4jglklZ5oUEU2pcHPQxnI32Vvna7tqpif5axYkxSJ/ejQLaf9xqiI
	 rM6eXBvIkz8E7yD4D9GS9OqHumkkdgzyM8KItzysWNOE/bF4EcwJ2tp7Yfew4AdQBGcjD
	 nbKDGAB8xYHJqGqnMKveW2h8qbWjCu3AF1NPwnkTHfxO7/2tKO0f9/PrgklQuAYcErwz8
	 k2G4pTZbaKAY7liiD7FtZYcMiVjotKvCJVlmqevSaIFT20bjZpICdQPcb9ReBFOy2t+63
	 dJf7r4KMY2a3s0ESAP62HMWSty69l14q+SISw2XdL30s0IdjNwQa+KZAxVFL0vUBYxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798146704;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IoZQ0NAi290YuQ6d2YfH9373VP8WqA4CFABcEAU6hvc=;
	b=xhk27bbs57eIXnPwMQ8kvM5NLqJvN7GwxecZEdbcOWwtZNrVjbr4fIdEQ20EQWxg+uYf
	 xXbKLAGEVaWfviM6QMxQ0LAlr6IIR9lJmRdxBOmCjpAFMJq4eAblQUuKsMbOhTFJIkgPi
	 cJVdtKgtvImBNCWcTYnXb6oq9MliLpKrhCAdpxIe6dMDjTZJ05CckBQYN3VFT02vRxbbx
	 UZ+3LYkbbl31kmGuJVWgum+kFMBtFMsM71FHJ2mMMvJm3ZjFhfvdyGY9W5jFejuVjexeB
	 iwZYbPfe1zojd3/7ZZqhftCWW0CkHiwXO/z0bLknD5zR66c8/cOUy7pRQJ3J/nCf7Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sz4EmHPf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5571A606A31A
	for <linux-can@vger.kernel.org>; Thu, 24 Dec 2026 21:11:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sz4EmHPf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B7C0D1F000DA;
	Thu, 24 Dec 2026 21:11:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798146704;
	bh=IoZQ0NAi290YuQ6d2YfH9373VP8WqA4CFABcEAU6hvc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Sz4EmHPfEuLjWzN5K0wWP8ZCm76OnPvtFCFUnWGckjGWK/wi/YYJZzXgI2htn5Hdq
	 NVGHEexI4mJ2+H44FxxLtdGAWtAK2TIWzPTOzYirYjcMfZ9I8z/JWxJeREy6SzoHPQ
	 1pu2vHqMV/eSIUivqkBVmXrAGXS9CkyIE8aD8bScvzqiY4IFEJohwu9KevQ5HXjlzx
	 sWuXnxD77TVdXqb67tKFBvUFJ6RkYyiPFZzZBbwKapm2benMIJ2hxEAhDzAeksmzC0
	 x0Tn5wM6Q5CUKjH7qOcDRsKSbcXvzSb6B2UPfXbrt2PLrjHDhyZz/KkO5IZHVyPyzw
	 +528ugih4VwBQ==
Message-ID: <sashiko-outbox-287694@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can v2 2/2] selftests: can: add a test for vxcan with
 can-gw
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmVuamFtaW4gQXJlZ2dlciAoSEVTUyBBRyk=?= <benjamin.aregger@kognetwork.ch>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261224205231.1118914-3-benjamin.aregger@kognetwork.ch>
References: <20261224205231.1118914-1-benjamin.aregger@kognetwork.ch>
 <20261224205231.1118914-3-benjamin.aregger@kognetwork.ch>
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
Date: Thu, 24 Dec 2026 21:11:43 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Low] selftests: can: count_received() ignores negative poll() return
- [Low] selftests: can: add_job() ignores recv() length and reads
  err->error
- [Low] selftests: can: test_vxcan_gw.sh misses INT/TERM traps on module
  reload
--

commit fd438575adc03b8682e8521f9dd636cc5dbe2cd0
Author: Benjamin Aregger (HESS AG) <benjamin.aregger@kognetwork.ch>

selftests: can: add a test for vxcan with can-gw

This commit adds the test_vxcan_gw.sh selftest and its C helper to verify
can-gw forwarding, echo suppression, and hop-limit handling across vxcan
pairs within and across network namespaces.

Link: https://lore.kernel.org/linux-can/c589afaf-7ace-4055-b2c8-2dac4bc6bae=
7@hartkopp.net/

> diff --git a/tools/testing/selftests/net/can/test_vxcan_gw.c b/tools/test=
ing/selftests/net/can/test_vxcan_gw.c
> new file mode 100644
> index 0000000000000..3f5ee54e36111
> --- /dev/null
> +++ b/tools/testing/selftests/net/can/test_vxcan_gw.c
> @@ -0,0 +1,322 @@

[ ... ]

> +static int count_received(int sock, int timeout_ms)
> +{
> +	struct pollfd pfd =3D {
> +		.fd =3D sock,
> +		.events =3D POLLIN,
> +	};
> +	struct can_frame frame;
> +	int received =3D 0;
> +
> +	while (poll(&pfd, 1, timeout_ms) > 0) {
> +		struct iovec iov =3D {
> +			.iov_base =3D &frame,
> +			.iov_len =3D sizeof(frame),
> +		};
> +		struct msghdr msg =3D {
> +			.msg_iov =3D &iov,
> +			.msg_iovlen =3D 1,
> +		};
> +
> +		if (recvmsg(sock, &msg, 0) < 0) {
> +			perror("recvmsg");
> +			exit(1);
> +		}
> +		if (!(msg.msg_flags & MSG_DONTROUTE))
> +			received++;
> +	}
> +
> +	return received;
> +}

[Severity: Low]
Can count_received() exit early with a false pass if poll() returns -1?

When poll() fails or is interrupted with EINTR, the loop exits the same
way as a timeout and returns the current count (typically 0) with status
0, which test_no_return_to_sender() accepts as no frames returning during
QUIET_MS.

Retrying poll() on EINTR and failing with perror() / exit(1) on other
errors would avoid masking returned frames.

[ ... ]

> +static void add_job(const char *src, const char *dst, int echo)
> +{
> +	struct gw_request req =3D {
> +		.nh.nlmsg_len =3D NLMSG_LENGTH(sizeof(struct rtcanmsg)),
> +		.nh.nlmsg_type =3D RTM_NEWROUTE,
> +		.nh.nlmsg_flags =3D NLM_F_REQUEST | NLM_F_ACK,
> +		.rtcan.can_family =3D AF_CAN,
> +		.rtcan.gwtype =3D CGW_TYPE_CAN_CAN,
> +		.rtcan.flags =3D echo ? CGW_FLAGS_CAN_ECHO : 0,
> +	};
> +	int sock =3D open_netlink_socket();
> +	struct nlmsgerr *err;
> +	union gw_reply reply;
> +
> +	add_attribute(&req.nh, CGW_SRC_IF, ifindex_of(src));
> +	add_attribute(&req.nh, CGW_DST_IF, ifindex_of(dst));
> +
> +	if (send(sock, &req, req.nh.nlmsg_len, 0) < 0 ||
> +	    recv(sock, &reply, sizeof(reply), 0) < 0) {
> +		perror("netlink");
> +		exit(1);
> +	}
> +	err =3D NLMSG_DATA(&reply.nh);
> +	if (reply.nh.nlmsg_type !=3D NLMSG_ERROR || err->error) {
> +		fprintf(stderr, "adding the job from %s to %s failed: %s\n",
> +			src, dst, strerror(-err->error));
> +		exit(1);
> +	}
> +
> +	close(sock);
> +}

[Severity: Low]
Can add_job() read uninitialized stack memory from reply?

reply is uninitialized on the stack and recv()'s return length is
discarded.  If recv() returns 0, a short message, or a non-NLMSG_ERROR
reply, the error path unconditionally reads err->error and passes
-err->error to strerror().

Validating the received length with NLMSG_OK() and checking that
reply.nh.nlmsg_type =3D=3D NLMSG_ERROR before reading err->error (as
dump_jobs() and j1939_gw.c do) would prevent this.

[ ... ]

> diff --git a/tools/testing/selftests/net/can/test_vxcan_gw.sh b/tools/tes=
ting/selftests/net/can/test_vxcan_gw.sh
> new file mode 100755
> index 0000000000000..87809e988cbfa
> --- /dev/null
> +++ b/tools/testing/selftests/net/can/test_vxcan_gw.sh
> @@ -0,0 +1,326 @@

[ ... ]

> +# Leave can-gw as it was found. A job holds no reference to the module: =
jobs
> +# that another process adds between the check and the removal are lost.
> +cleanup()
> +{
> +	cleanup_all_ns
> +	case "$GW_MODULE" in
> +	loaded)
> +		no_jobs_anywhere && modprobe -q -r can-gw
> +		;;
> +	reloaded)
> +		if [ ! -d /sys/module/can_gw ] ||
> +		   { no_jobs_anywhere && modprobe -q -r can-gw; }; then
> +			modprobe -q can-gw
> +		fi
> +		;;
> +	esac
> +}
> +
> +"$test_dir/test_vxcan_gw" check-raw || exit
> +
> +# rtnetlink does not load can-gw on demand, and max_hops can only be set=
 when
> +# the module is loaded. test_no_return_to_sender needs two hops: load the
> +# module with them, or load it again when another test left it with the
> +# default of one hop and no job is in use.
> +GW_MODULE=3Dkept
> +trap cleanup EXIT
> +
> +if [ ! -d /sys/module/can_gw ]; then
> +	GW_MODULE=3Dloaded
> +	modprobe -q can-gw max_hops=3D2 2>/dev/null || GW_MODULE=3Dkept
> +elif [ "$(cat "$MAX_HOPS")" -lt 2 ] && no_jobs_anywhere; then
> +	GW_MODULE=3Dreloaded
> +	if modprobe -q -r can-gw 2>/dev/null; then
> +		modprobe -q can-gw max_hops=3D2
> +	else
> +		GW_MODULE=3Dkept
> +	fi
> +fi

[Severity: Low]
Does trapping only EXIT miss cleanup() on SIGINT or SIGTERM?

In bash, an untrapped SIGINT or SIGTERM (such as kselftest/runner.sh
hitting its timeout) terminates the script without running the EXIT trap.
That leaks the created network namespaces and can leave can-gw unloaded
(if killed between modprobe -r and modprobe) or stuck with max_hops=3D2.

Additionally, unloading and reloading the global can-gw module after
no_jobs_anywhere() still has a TOCTOU window where concurrent jobs or jobs
in unnamed network namespaces are deleted by cgw_module_exit(), and
concurrent rtnetlink requests briefly fail while the module is absent.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224205231.1118=
914-1-benjamin.aregger@kognetwork.ch?part=3D2

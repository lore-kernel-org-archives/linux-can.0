Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798051209;
	b=pjD1vuvHJU4hghkTdwIMtfrkCLWylmHy74R/9XQbpVts2G2UEH7RyzRWh5Vii7kElOnS
	 eHBolMX7VJX6aHHK0d9U9CEDfF/io0VyfGGNKKR1w1qGxgX33rz2m4MfDrrYiErxh0u3Z
	 C4dnScQlt3UZ3yIh10k1pLF0IzhfpTKrUy+uVHwjH3D7DomxQvjPvvk3p+qgZkdfOBs0y
	 ZFlx2CimpCbBYW01Kb2u8Gk1EfjH/aPachGo1j8U/lrBja5DEsDeQz5iWPZqjTBoe3Lrh
	 hxO42A69sVw491rG70L8z4BgmoWqfImJ59XcK6oKeHEuOvmWfcXLCIjncXZJ10hQAPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798051209;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QVg4ky4n/qzdt0rrl04hhOosLLiMY2sS4z5npVT86Lo=;
	b=GB/3daucnPKtMJdYCxzhEGHuT4JOeaV3k40EvZ3hqTxVLKGmZuLbxkQTjbFqUh9BN2Ih
	 RI8nyv9hrPfNeKG3zxtXjwgcVpdnKwUjEJ+0KjYdjnJgGbyGeHT+KT1utRlwr7PGClAhz
	 rSUBXcZP0DTHVmyakKdPQ3IM+706I+OuTeE2FecsxPfg89iBppAKjE39jtVO6NQWaIQdd
	 tKDMhCBTN4Rblf0s4EZjVdHK3tkDI+ZdF1uLoyNl6+6AmsLKWC5TiO+8s09VVdApcOpNR
	 36xDjsbzYrqenk09kKpRZrQFgKBhfohUgtX9sKTOkY88TrRYwondpZMaPyVQkazE2Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rm0V3tzw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19963606A685
	for <linux-can@vger.kernel.org>; Wed, 23 Dec 2026 18:40:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rm0V3tzw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 674C71F000DD;
	Wed, 23 Dec 2026 18:40:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798051208;
	bh=QVg4ky4n/qzdt0rrl04hhOosLLiMY2sS4z5npVT86Lo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Rm0V3tzwiE8Y0CMqUj3ywtrO3+lBZ1KocB7MzjrBBNaq5JarqVopBwgO1PKqnwUBV
	 ZzUhFSFWQQY1dwHBQ6K8solKEMH+4cEBjXmy0NXu81DEIOqxeALDFHMwGSeG8VXhfl
	 aMy9wXtiYwS6zPRtjk5PHx3m2q/OFzz+aT+mJs/p8k2DRwW0nrsZshClZV1Vk0Co+l
	 a3thgdMVEiW0r+MfKfvzgdvpvtyj1/wwWP4NW1OxSMFXfduG7SdEvijg/uB17VEi1x
	 OiIV0g0DoUECEq+WFotxDOpED8eTueiEsD03a5SSxKYU5affkms3hyfUZPKxLG7KqC
	 zoV40Jz0OMG2A==
Message-ID: <sashiko-outbox-286540@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH can 2/2] selftests: can: add a test for vxcan with
 can-gw across namespaces
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?QmVuamFtaW4gQXJlZ2dlciAoSEVTUyBBRyk=?= <benjamin.aregger@kognetwork.ch>
Cc: linux-can@vger.kernel.org, "Marc Kleine-Budde" <mkl@pengutronix.de>, "Oliver
 Hartkopp" <socketcan@hartkopp.net>, "Vincent Mailhol" <mailhol@kernel.org>, "Oleksij
 Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261223182614.3041744-3-benjamin.aregger@kognetwork.ch>
References: <20261223182614.3041744-1-benjamin.aregger@kognetwork.ch>
 <20261223182614.3041744-3-benjamin.aregger@kognetwork.ch>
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
Date: Wed, 23 Dec 2026 18:40:07 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [Low] selftests: can: missing CONFIG_CAN_RAW skip check in
  test_vxcan_gw
- [Low] selftests: can: unaligned char reply buffers cast in
  test_vxcan_gw.c
- [Low] selftests: can: trap cleanup EXIT registered after can-gw module
  changes
- [Low] selftests: can: setup_topology() direct ksft_skip exit can mask
  failures
- [Low] selftests: can: unquoted netns list in no_jobs_anywhere() allows
  globbing
- [Low] selftests: can: cleanup() unloads can-gw without checking for
  active jobs
--

commit 050adec0e161ecc03f27f30185739eab5b362dd6
Author: Benjamin Aregger (HESS AG) <benjamin.aregger@kognetwork.ch>

selftests: can: add a test for vxcan with can-gw across namespaces

This commit adds test_vxcan_gw.sh and its C helper test_vxcan_gw to test
forwarding CAN frames across network namespaces over a vxcan pair with
can-gw.  It checks forwarding with matching and differing interface
indexes, and that echoed frames are not routed back to their sender.

> diff --git a/tools/testing/selftests/net/can/test_vxcan_gw.c b/tools/test=
ing/selftests/net/can/test_vxcan_gw.c
> new file mode 100644
> index 0000000000000..34094c49304a4
> --- /dev/null
> +++ b/tools/testing/selftests/net/can/test_vxcan_gw.c

[ ... ]

> +static int open_can_socket(const char *ifname)
> +{
> +	struct sockaddr_can addr =3D {
> +		.can_family =3D AF_CAN,
> +		.can_ifindex =3D ifindex_of(ifname),
> +	};
> +	int sock;
> +
> +	sock =3D socket(PF_CAN, SOCK_RAW, CAN_RAW);
> +	if (sock < 0 || bind(sock, (struct sockaddr *)&addr, sizeof(addr)) < 0)=
 {
> +		perror("CAN socket");
> +		exit(1);
> +	}
> +
> +	return sock;
> +}

[Severity: Low]
Should test_vxcan_gw skip rather than fail when CONFIG_CAN_RAW is disabled?

CONFIG_CAN_RAW is an independent tristate option not selected by
CONFIG_CAN_GW, CONFIG_CAN_VCAN, or CONFIG_CAN_VXCAN.  When it is not
enabled, socket(PF_CAN, SOCK_RAW, CAN_RAW) fails with EPROTONOSUPPORT or
EAFNOSUPPORT and open_can_socket() exits with status 1, which
check_forwarding() records as a test failure instead of skipping like
sibling tests do via can_proto_missing() in j1939_helpers.c.

[ ... ]

> +	char reply[NLMSG_SPACE(sizeof(struct nlmsgerr)) + sizeof(req)];
> +	struct nlmsghdr *nh =3D (struct nlmsghdr *)reply;
> +	struct nlmsgerr *err =3D NLMSG_DATA(nh);

[ ... ]

> +	char reply[8192];
> +	int jobs =3D 0;
> +
> +	if (send(sock, &req, req.nh.nlmsg_len, 0) < 0) {
> +		perror("netlink");
> +		exit(1);
> +	}
> +
> +	for (;;) {
> +		struct nlmsghdr *nh =3D (struct nlmsghdr *)reply;

[Severity: Low]
Can casting these char reply[] buffers in add_job() and dump_jobs() to
struct nlmsghdr * cause unaligned accesses?

Plain char arrays only guarantee 1-byte alignment, while struct nlmsghdr,
struct nlmsgerr, and struct rtattr require 4-byte alignment.  On
strict-alignment architectures or with alignment sanitization enabled,
dereferencing nh, err, or rta can trigger undefined behavior or SIGBUS.
Aligning reply with __attribute__((aligned(NLMSG_ALIGNTO))) or using a
typed struct/union avoids this.

> diff --git a/tools/testing/selftests/net/can/test_vxcan_gw.sh b/tools/tes=
ting/selftests/net/can/test_vxcan_gw.sh
> new file mode 100755
> index 0000000000000..ab5cbd2cb5701
> --- /dev/null
> +++ b/tools/testing/selftests/net/can/test_vxcan_gw.sh

[ ... ]

> +setup_topology()
> +{
> +	local fillers=3D$1
> +	local i
> +
> +	setup_ns NS_GW NS_BOX || exit "$ksft_skip"
> +
> +	if ! ip -n "$NS_GW" link add name bus0 type vcan; then
> +		echo "SKIP: cannot create a vcan interface"
> +		exit "$ksft_skip"
> +	fi
> +	for ((i =3D 0; i < fillers; i++)); do
> +		ip -n "$NS_BOX" link add name "filler$i" type vcan
> +	done
> +	if ! ip -n "$NS_GW" link add name pair0 type vxcan \
> +	     peer name can0 netns "$NS_BOX"; then
> +		echo "SKIP: cannot create a vxcan pair"
> +		exit "$ksft_skip"
> +	fi

[Severity: Low]
Can the direct exit "$ksft_skip" calls in setup_topology() mask an earlier
test failure?

tests_run() merges each test's status into EXIT_STATUS via
ksft_exit_status_merge(), where ksft_fail takes precedence over ksft_skip.
If an earlier test fails and a later test hits a setup_ns or ip link add
failure here, exiting directly with ksft_skip overwrites the failure with
a skip instead of preserving EXIT_STATUS.

[ ... ]

> +no_jobs_anywhere()
> +{
> +	local ns
> +
> +	"$test_dir/test_vxcan_gw" no-jobs || return 1
> +	for ns in $(ip netns list | cut -d' ' -f1); do
> +		ip netns exec "$ns" "$test_dir/test_vxcan_gw" no-jobs ||
> +			return 1
> +	done
> +}

[Severity: Low]
Can the unquoted $(ip netns list | cut -d' ' -f1) loop in
no_jobs_anywhere() misbehave if a named network namespace contains spaces
or shell glob characters?

Without quoting or noglob, namespace names with *, ?, or [...] undergo
pathname expansion against the working directory, and cut -d' ' -f1
truncates names containing spaces instead of stripping only the trailing
"(id: ...)" suffix.  That can either cause a spurious failure or skip
checking the intended namespace before unloading can-gw; reading lines
with "while IFS=3D read -r ns" avoids globbing and word splitting.

[ ... ]

> +GW_MODULE=3Dkept
> +if [ ! -d /sys/module/can_gw ]; then
> +	modprobe -q can-gw max_hops=3D2 2>/dev/null && GW_MODULE=3Dloaded
> +elif [ "$(cat "$MAX_HOPS")" -lt 2 ] && no_jobs_anywhere &&
> +     modprobe -q -r can-gw 2>/dev/null; then
> +	modprobe -q can-gw max_hops=3D2
> +	GW_MODULE=3Dreloaded
> +fi
> +if [ ! -r "$MAX_HOPS" ]; then
> +	echo "SKIP: no CAN gateway (CONFIG_CAN_GW)"
> +	exit "$ksft_skip"
> +fi

[Severity: Low]
Should trap cleanup EXIT be registered before modifying the can-gw module
state here?

Because cleanup() is not trapped until later, if can-gw is unloaded and
reloading it with max_hops=3D2 fails (or $MAX_HOPS is unreadable), the
early exit "$ksft_skip" bypasses cleanup() and leaves can-gw unloaded
instead of restoring it.  The same applies if a signal arrives before the
trap is installed.

> +# Leave can-gw as it was found.
> +cleanup()
> +{
> +	cleanup_all_ns
> +	case "$GW_MODULE" in
> +	loaded)
> +		modprobe -q -r can-gw
> +		;;
> +	reloaded)
> +		modprobe -q -r can-gw
> +		modprobe -q can-gw
> +		;;
> +	esac
> +}

[Severity: Low]
Should cleanup() also check no_jobs_anywhere before unloading can-gw?

Unloading can-gw runs cgw_module_exit() -> unregister_pernet_subsys(),
which removes all gateway jobs in every network namespace, and active
jobs do not hold a module reference.  If another process or parallel test
creates can-gw jobs while test_vxcan_gw.sh is running, cleanup() will
destroy them; there is also a brief race window between no_jobs_anywhere
and modprobe -q -r can-gw during the initial reload above.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223182614.3041=
744-1-benjamin.aregger@kognetwork.ch?part=3D2

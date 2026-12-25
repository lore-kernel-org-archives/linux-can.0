Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798183930;
	b=X9KHo5GJzUDXeK8poa7AVLCaw9BJvEwN+zTzuFloDH9HkRB997G1o48mxRVOc6IGbDl6
	 lI+K/CVg/3J6aUN3kZWPoiXtzvFfIUoQQ4Q4nxvKjFGaulplY1XFtrb4vGUMz8EBwvxVT
	 FReh1dgG+/FXcczTPbbTpkgTcEOp6/KweW2zAW9fm54Zn1XwedX4cZNjSghxMZYT5oAQs
	 +tjhHSa4sb1VDkZY+zpy72NlCerxFfIxo+flRXTB0PO7IE+u91i7lYgOyJX8aKrGuOSyL
	 EDaHgC/61S/5I4dF76zwwEYRHB9lEHiMZGwIF5P5gH84DH72/cLRCXneHVyHNg9zPnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798183930;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=VPJ4vYhCfkPgjBS6cnpofjvPMG0pnL4pQHTFMyZKqSw=;
	b=EvV4jwulEpbBZKOOkXsxTh6STJC+H9i0lKRSOUyY7TuLxnrYIFxucNowtNshFnFNRRTR
	 iLc9XHXvKS4BmFLdiTzffz2o61YRLoO66k6ynnLf0bT4lTf/cd/Jr8fLIzAlMbKrN+Cpg
	 ncClX4i/45P0dreSVA0klUGuJ5ZOPmUCjC2oTch++2BpRJ2bVKok3/C3qNwTirzBvU3xA
	 vAr6xgek4REcw5cU9ChRjsb6+tFXu0HqQAHByaGqwj2RWKFa8ED6DzCHMfXBJkQ3cc60o
	 kISz7OVPLre2ggaxWaAkGgywzGfiR+2QJ2/OdtgZFHdmjtQm0tRV3IqqsGEmdGc4DMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SjmggxFp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D6C5606A32A;
	Fri, 25 Dec 2026 07:32:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SjmggxFp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B0611F000D9;
	Fri, 25 Dec 2026 07:32:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798183930;
	bh=VPJ4vYhCfkPgjBS6cnpofjvPMG0pnL4pQHTFMyZKqSw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=SjmggxFp+TTcBiSYAshhqDggj/kybIuQRIQKov+uQ87qEwipEhVG+tBJhxcUsRpuP
	 udu9N/1C4hC7bUjgYqnheZbhMzA1+8g/Sl56MZGEGwe9Uym78zW7xLT3y1+gRYL9IZ
	 byamnAXW34k74SqjSgubWpM3CwEqecTORC1FSeDw2NX19F8S4BfXOBAy2ZQR+JsKpa
	 xEdXx4XpG+cwVAEDchUUflCT8yV4KQVN0okhklsHQ9BOxGlQxA4mhTTaBXjlhoiXdD
	 MIfsOES5KYFjzTCBZXX9KxQlfK12jV6Vhevt2eiSBpvd5HX/k0OdUw4RQqm9IclmDo
	 /IAehyzMQ1Lig==
Subject: Re: [PATCH can 2/2] selftests: can: add a test for vxcan with can-gw
 across namespaces
From: netdev-bot+sashiko@kernel.org
To: benjamin.aregger@kognetwork.ch
Cc: mkl@pengutronix.de, mailhol@kernel.org, socketcan@hartkopp.net,
 shuah@kernel.org, luca.niederhauser@joluna.ch, linux-kernel@vger.kernel.org,
 linux-can@vger.kernel.org, linux-kselftest@vger.kernel.org, kuba@kernel.org
Date: Fri, 25 Dec 2026 07:32:08 +0000
Message-ID: <179818392897.3130.6471531445467693828@kernel.org>
In-Reply-To: <20261223182614.3041744-3-benjamin.aregger@kognetwork.ch>
References: <20261223182614.3041744-3-benjamin.aregger@kognetwork.ch>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 9 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 4 · Low: 5

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] no_jobs_anywhere() in test_vxcan_gw.sh checks only the current
  network namespace and those listed by `ip netns list`.
- [Medium] test_vxcan_gw.sh changes the global can_gw module state before
  it defines cleanup() and installs `trap cleanup EXIT`.
- [Medium] cleanup() in test_vxcan_gw.sh unloads the system-wide can-gw
  module at exit without checking again for gateway jobs.
- [Medium] setup_topology() in test_vxcan_gw.sh ends the whole script
  with `exit "$ksft_skip"` when a setup step fails.
- [Low] The file header of test_vxcan_gw.sh says the frames "are routed
  by can-gw in the peer's namespace".
- [Low] test_no_return_to_sender() in test_vxcan_gw.sh passes when the
  pair0-to-bus0 job has handled all frames and no frame arrives at can0.
- [Low] count_received() in test_vxcan_gw.c uses `while (poll(&pfd, 1,
  timeout_ms) > 0)`, so a poll() error ends the loop in the same way as…
- [Low] test_vxcan_gw.c accesses plain char arrays through netlink
  structure pointers.
- [Low] selftests: can: missing CONFIG_CAN_RAW skip check in
  test_vxcan_gw

--

selftests: can: add a test for vxcan with can-gw across namespaces

This commit adds test_vxcan_gw.sh and the helper test_vxcan_gw, which check
that can-gw forwards frames arriving over a vxcan pair from another network
namespace and does not return them to their sender. The script loads or
reloads can-gw with max_hops=2 for the second check and restores the module
state at exit.

> diff --git a/tools/testing/selftests/net/can/test_vxcan_gw.c b/tools/testing/selftests/net/can/test_vxcan_gw.c
> new file mode 100644
> index 0000000000000..34094c49304a4
> --- /dev/null
> +++ b/tools/testing/selftests/net/can/test_vxcan_gw.c
> @@ -0,0 +1,284 @@

[ ... ]

> +static int count_received(int sock, int timeout_ms)
> +{
> +	struct pollfd pfd = {
> +		.fd = sock,
> +		.events = POLLIN,
> +	};
> +	struct can_frame frame;
> +	int received = 0;
> +
> +	while (poll(&pfd, 1, timeout_ms) > 0) {

[Severity: Low]
This doesn't look like a bug that can be hit today, but should
count_received() in test_vxcan_gw.c tell a poll() error apart from a timeout?

If poll() returned -1, the loop would end as if the interface had gone quiet.
The helper would print the count so far and exit with 0, and
test_no_return_to_sender() accepts a count of 0 as success.

I found no way for this call to return -1: there is one valid pollfd, no
signal handler is installed, and a socket error is reported as POLLERR and
then caught by recvmsg(). An explicit check for a negative return value would
only be a cleanup.

[ ... ]

> +static void add_job(const char *src, const char *dst, int echo)
> +{

[ ... ]

> +	char reply[NLMSG_SPACE(sizeof(struct nlmsgerr)) + sizeof(req)];
> +	struct nlmsghdr *nh = (struct nlmsghdr *)reply;
> +	struct nlmsgerr *err = NLMSG_DATA(nh);

[Severity: Low]
Is reply[] guaranteed to be aligned for struct nlmsghdr in add_job() in
test_vxcan_gw.c?

struct nlmsghdr has __u32 members and needs 4-byte alignment, but a plain char
array on the stack does not promise that. The NLMSG_* macros align offsets
only, not the base address. dump_jobs() does the same with its receive buffer:

	char reply[8192];
	...
	struct nlmsghdr *nh = (struct nlmsghdr *)reply;

These accesses also go against strict aliasing, which applies to code under
tools/. The net/can Makefile builds with -O2 and without -fno-strict-aliasing.
add_attribute() has the aliasing part of this as well, since it stores through
a struct rtattr pointer into char attributes[64].

I have not seen a failure on a specific compiler or architecture.

Could the receive buffers be a union with struct nlmsghdr, or could this use
typed request and ack structures as j1939_gw.c does with struct cgw_req and
struct cgw_ack?

[ ... ]

> diff --git a/tools/testing/selftests/net/can/test_vxcan_gw.sh b/tools/testing/selftests/net/can/test_vxcan_gw.sh
> new file mode 100755
> index 0000000000000..ab5cbd2cb5701
> --- /dev/null
> +++ b/tools/testing/selftests/net/can/test_vxcan_gw.sh
> @@ -0,0 +1,202 @@
> +#!/bin/bash
> +# SPDX-License-Identifier: GPL-2.0
> +#
> +# CAN frames that cross network namespaces over a vxcan pair and are routed by
> +# can-gw in the peer's namespace.

[Severity: Low]
This isn't a functional problem, but which end does "the peer" refer to in the
file header of test_vxcan_gw.sh?

Here, and in the next paragraph of the header, it is the receiving end, pair0
in NS_GW. The comment above setup_topology() and the check messages use "the
peer" for can0 in NS_BOX, the namespace without the gateway jobs.

Would naming the end in the header, for example "the receiving end, pair0",
avoid the mixup?

[ ... ]

> +setup_topology()
> +{
> +	local fillers=$1
> +	local i
> +
> +	setup_ns NS_GW NS_BOX || exit "$ksft_skip"
> +
> +	if ! ip -n "$NS_GW" link add name bus0 type vcan; then
> +		echo "SKIP: cannot create a vcan interface"
> +		exit "$ksft_skip"
> +	fi

[Severity: Medium]
Can these exits in setup_topology() in test_vxcan_gw.sh hide a failure from an
earlier test?

setup_topology() is called by each of the three tests, and tests_run() runs
them in the main shell, so an exit here ends the whole script:

test_forward_same_index()
    log_test()                 <- failure merged into EXIT_STATUS
test_forward_other_index()
    setup_topology()
        setup_ns, vcan or vxcan creation fails
        exit "$ksft_skip"      <- exit "$EXIT_STATUS" is never reached

The runner then records a skip although a test has failed. The same applies to
the exit after the vxcan pair creation.

Could the skip be merged with EXIT_STATUS through ksft_exit_status_merge()
before exiting, or could this use log_test_skip and return?

[ ... ]

> +test_no_return_to_sender()
> +{

[ ... ]

> +	returned=$(box send-count-rx can0 "$FRAMES" "$QUIET_MS")
> +	all_forwarded
> +	check_err $? "$(gw handled pair0 bus0) of $FRAMES frames forwarded"
> +	[ "$returned" = 0 ]
> +	check_err $? "$returned of $FRAMES frames returned to their sender"

[Severity: Low]
This works on the current tree, but would test_no_return_to_sender() in
test_vxcan_gw.sh notice if the echoed frames stopped reaching the job from
bus0 to pair0?

all_forwarded only looks at the job from pair0 to bus0. Its counter is
incremented in can_can_gw_rcv() when can_send() succeeds, which says nothing
about delivery of the echo to the reverse job.

When the incoming interface check suppresses a frame, no counter changes:

net/can/gw.c:can_can_gw_rcv() {
    ...
	if (!(gwj->flags & CGW_FLAGS_CAN_IIF_TX_OK) &&
	    csx->can_iif == gwj->dst.dev->ifindex)
		return;
    ...
}

So a missing echo and a suppressed frame look the same to the test. A frame
that is wrongly forwarded and then dropped in vxcan_xmit() is not noticed
either, because vxcan_xmit() returns NETDEV_TX_OK on its drop paths.

Could the test also check that the job from bus0 to pair0 has handled 0
frames, and perhaps add a positive control with CGW_FLAGS_CAN_IIF_TX_OK?

[ ... ]

> +# Removing can-gw removes the jobs of every namespace. From here only the
> +# current namespace and the named ones can be looked at.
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

[Severity: Medium]
Can this delete gateway jobs that no_jobs_anywhere() in test_vxcan_gw.sh did
not see?

When can_gw is loaded with max_hops=1 and this function finds no jobs, the
script unloads the module. Jobs hold no module reference, so the unload
succeeds even if jobs exist, and it removes them in every namespace:

cgw_module_exit()
    unregister_pernet_subsys()
        cangw_pernet_exit_batch()
            cgw_remove_all_jobs()

Jobs in unnamed namespaces, for example those of container runtimes, are
missed here. So are jobs in the initial namespace under run_kselftest.sh -n,
because runner.sh then starts the test through ip netns exec. A failure of
ip netns list is not detected either.

Reloading the module does not bring these jobs back. The commit message says:

    and leaves the module as it found it: not loaded, or loaded
    with the default. Jobs in a namespace without a name are not seen.

It does not mention that the unseen jobs are deleted.

Would it be better to skip the two-hop check when the module is already
loaded, or to make the reload opt-in?

> +
> +# rtnetlink does not load can-gw on demand, and max_hops can only be set when
> +# the module is loaded. The last test needs two hops: load the module with
> +# them, or load it again when another test left it with the default of one
> +# hop and no job is in use.
> +GW_MODULE=kept
> +if [ ! -d /sys/module/can_gw ]; then
> +	modprobe -q can-gw max_hops=2 2>/dev/null && GW_MODULE=loaded
> +elif [ "$(cat "$MAX_HOPS")" -lt 2 ] && no_jobs_anywhere &&
> +     modprobe -q -r can-gw 2>/dev/null; then
> +	modprobe -q can-gw max_hops=2
> +	GW_MODULE=reloaded
> +fi
> +if [ ! -r "$MAX_HOPS" ]; then
> +	echo "SKIP: no CAN gateway (CONFIG_CAN_GW)"
> +	exit "$ksft_skip"
> +fi

[Severity: Medium]
What restores can-gw in test_vxcan_gw.sh if the load with max_hops=2 fails
after the unload has succeeded?

The result of that modprobe is not checked. If it fails, $MAX_HOPS does not
exist and the script exits here, before cleanup() is defined and before this
line further down:

	trap cleanup EXIT

The module was loaded at the start and is now left unloaded. A SIGINT or
SIGTERM before the trap is installed can also leave it unloaded, or loaded
with max_hops=2.

The commit message says that only "the check" is skipped when the module
cannot be loaded again. In this case the two forwarding tests, which work with
one hop, are skipped as well.

Could cleanup() and the trap be set up before the module is touched, with
GW_MODULE=reloaded set right after the unload and a fallback to a plain
modprobe can-gw?

> +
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

[Severity: Medium]
Can cleanup() in test_vxcan_gw.sh remove jobs that another process added while
the test was running?

Both branches unload can-gw without calling no_jobs_anywhere() again, and
existing jobs do not prevent the unload. For example, run_kselftest.sh -n
starts the tests in parallel:

test_vxcan_gw.sh                    J1939 test
modprobe can-gw max_hops=2
                                    modprobe can-gw   <- already loaded
                                    adds its gateway jobs
cleanup()
    modprobe -r can-gw              <- its jobs are gone

There is a smaller window at the start, because the scan in no_jobs_anywhere()
and the following unload are separate steps.

If another process loads can-gw between the unload and the reload, the module
comes back with max_hops=1. GW_MODULE is still set to reloaded, so cleanup()
unloads the module under that user too.

Checking for jobs again after cleanup_all_ns would narrow the window but not
close it. Could the test avoid unloading a module that was already loaded?

[ ... ]

> @@ -0,0 +1,284 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/*
> + * Helper of test_vxcan_gw.sh: the CAN gateway's netlink interface and raw CAN
> + * sockets, so that the test needs nothing but ip(8).
> + *
> + *   test_vxcan_gw add-job SRC DST [echo]
> + *	add a can-gw job that routes frames from SRC to DST
> + *   test_vxcan_gw handled SRC DST
> + *	print the number of frames that job has handled
> + *   test_vxcan_gw no-jobs
> + *	exit with 0 when this namespace has no can-gw jobs
> + *   test_vxcan_gw send IF COUNT
> + *	send COUNT frames on IF
> + *   test_vxcan_gw send-count-rx IF COUNT TIMEOUT_MS
> + *	send COUNT frames on IF and print how many frames come in over IF
> + *	until it has been quiet for TIMEOUT_MS milliseconds
> + */
> +
> +#include <poll.h>
> +#include <stdio.h>
> +#include <stdlib.h>
> +#include <string.h>
> +#include <unistd.h>
> +
> +#include <sys/socket.h>
> +#include <sys/uio.h>
> +#include <net/if.h>
> +
> +#include <linux/can.h>
> +#include <linux/can/gw.h>
> +#include <linux/can/raw.h>
> +#include <linux/netlink.h>
> +#include <linux/rtnetlink.h>
> +
> +#define TEST_CAN_ID 0x123
> +
> +struct gw_request {
> +	struct nlmsghdr nh;
> +	struct rtcanmsg rtcan;
> +	char attributes[64];
> +};
> +
> +static unsigned int ifindex_of(const char *ifname)
> +{
> +	unsigned int ifindex = if_nametoindex(ifname);
> +
> +	if (!ifindex) {
> +		fprintf(stderr, "%s: no such interface\n", ifname);
> +		exit(1);
> +	}
> +
> +	return ifindex;
> +}
> +
> +static int open_can_socket(const char *ifname)
> +{
> +	struct sockaddr_can addr = {
> +		.can_family = AF_CAN,
> +		.can_ifindex = ifindex_of(ifname),
> +	};
> +	int sock;
> +
> +	sock = socket(PF_CAN, SOCK_RAW, CAN_RAW);
> +	if (sock < 0 || bind(sock, (struct sockaddr *)&addr, sizeof(addr)) < 0) {
> +		perror("CAN socket");
> +		exit(1);
> +	}
> +
> +	return sock;
> +}
> +
> +static int open_netlink_socket(void)
> +{
> +	int sock;
> +
> +	sock = socket(AF_NETLINK, SOCK_RAW, NETLINK_ROUTE);
> +	if (sock < 0) {
> +		perror("netlink socket");
> +		exit(1);
> +	}
> +
> +	return sock;
> +}
> +
> +static void send_frames(int sock, int count)
> +{
> +	struct can_frame frame = {
> +		.can_id = TEST_CAN_ID,
> +		.len = 1,
> +	};
> +	int i;
> +
> +	for (i = 0; i < count; i++) {
> +		frame.data[0] = i;
> +		if (write(sock, &frame, sizeof(frame)) != sizeof(frame)) {
> +			perror("write");
> +			exit(1);
> +		}
> +	}
> +}
> +
> +/*
> + * Count the frames that come in over the interface. A frame that another
> + * local socket sent on it is delivered as well and carries MSG_DONTROUTE.
> + */
> +static int count_received(int sock, int timeout_ms)
> +{
> +	struct pollfd pfd = {
> +		.fd = sock,
> +		.events = POLLIN,
> +	};
> +	struct can_frame frame;
> +	int received = 0;
> +
> +	while (poll(&pfd, 1, timeout_ms) > 0) {
> +		struct iovec iov = {
> +			.iov_base = &frame,
> +			.iov_len = sizeof(frame),
> +		};
> +		struct msghdr msg = {
> +			.msg_iov = &iov,
> +			.msg_iovlen = 1,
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
> +
> +static void add_attribute(struct nlmsghdr *nh, unsigned short type, __u32 value)
> +{
> +	struct rtattr *rta;
> +
> +	rta = (struct rtattr *)((char *)nh + NLMSG_ALIGN(nh->nlmsg_len));
> +	rta->rta_type = type;
> +	rta->rta_len = RTA_LENGTH(sizeof(value));
> +	memcpy(RTA_DATA(rta), &value, sizeof(value));
> +	nh->nlmsg_len = NLMSG_ALIGN(nh->nlmsg_len) + RTA_ALIGN(rta->rta_len);
> +}
> +
> +static void add_job(const char *src, const char *dst, int echo)
> +{
> +	struct gw_request req = {
> +		.nh.nlmsg_len = NLMSG_LENGTH(sizeof(struct rtcanmsg)),
> +		.nh.nlmsg_type = RTM_NEWROUTE,
> +		.nh.nlmsg_flags = NLM_F_REQUEST | NLM_F_ACK,
> +		.rtcan.can_family = AF_CAN,
> +		.rtcan.gwtype = CGW_TYPE_CAN_CAN,
> +		.rtcan.flags = echo ? CGW_FLAGS_CAN_ECHO : 0,
> +	};
> +	char reply[NLMSG_SPACE(sizeof(struct nlmsgerr)) + sizeof(req)];
> +	struct nlmsghdr *nh = (struct nlmsghdr *)reply;
> +	struct nlmsgerr *err = NLMSG_DATA(nh);
> +	int sock = open_netlink_socket();
> +
> +	add_attribute(&req.nh, CGW_SRC_IF, ifindex_of(src));
> +	add_attribute(&req.nh, CGW_DST_IF, ifindex_of(dst));
> +
> +	if (send(sock, &req, req.nh.nlmsg_len, 0) < 0 ||
> +	    recv(sock, reply, sizeof(reply), 0) < 0) {
> +		perror("netlink");
> +		exit(1);
> +	}
> +	if (nh->nlmsg_type != NLMSG_ERROR || err->error) {
> +		fprintf(stderr, "adding the job from %s to %s failed: %s\n",
> +			src, dst, strerror(-err->error));
> +		exit(1);
> +	}
> +
> +	close(sock);
> +}
> +
> +/*
> + * Go through a dump of all jobs of this namespace. Return the number of jobs
> + * and put the handled counter of the one from src to dst into *handled, which
> + * is left alone when there is no such job.
> + */
> +static int dump_jobs(__u32 src, __u32 dst, long *handled)
> +{
> +	struct gw_request req = {
> +		.nh.nlmsg_len = NLMSG_LENGTH(sizeof(struct rtcanmsg)),
> +		.nh.nlmsg_type = RTM_GETROUTE,
> +		.nh.nlmsg_flags = NLM_F_REQUEST | NLM_F_DUMP,
> +		.rtcan.can_family = AF_CAN,
> +	};
> +	int sock = open_netlink_socket();
> +	char reply[8192];
> +	int jobs = 0;
> +
> +	if (send(sock, &req, req.nh.nlmsg_len, 0) < 0) {
> +		perror("netlink");
> +		exit(1);
> +	}
> +
> +	for (;;) {
> +		struct nlmsghdr *nh = (struct nlmsghdr *)reply;
> +		int len = recv(sock, reply, sizeof(reply), 0);
> +
> +		if (len <= 0) {
> +			perror("netlink");
> +			exit(1);
> +		}
> +
> +		for (; NLMSG_OK(nh, len); nh = NLMSG_NEXT(nh, len)) {
> +			__u32 job_src = 0, job_dst = 0, job_handled = 0;
> +			struct rtattr *rta;
> +			int rta_len;
> +
> +			if (nh->nlmsg_type == NLMSG_DONE) {
> +				close(sock);
> +				return jobs;
> +			}
> +			if (nh->nlmsg_type != RTM_NEWROUTE) {
> +				fprintf(stderr, "cannot dump the jobs\n");
> +				exit(1);
> +			}
> +
> +			rta = (struct rtattr *)((char *)NLMSG_DATA(nh) +
> +				NLMSG_ALIGN(sizeof(struct rtcanmsg)));
> +			rta_len = NLMSG_PAYLOAD(nh, sizeof(struct rtcanmsg));
> +			for (; RTA_OK(rta, rta_len); rta = RTA_NEXT(rta, rta_len)) {
> +				__u32 value;
> +
> +				if (RTA_PAYLOAD(rta) != sizeof(value))
> +					continue;
> +				memcpy(&value, RTA_DATA(rta), sizeof(value));
> +				if (rta->rta_type == CGW_SRC_IF)
> +					job_src = value;
> +				else if (rta->rta_type == CGW_DST_IF)
> +					job_dst = value;
> +				else if (rta->rta_type == CGW_HANDLED)
> +					job_handled = value;
> +			}
> +
> +			jobs++;
> +			if (job_src == src && job_dst == dst)
> +				*handled = job_handled;
> +		}
> +	}
> +}
> +
> +static void print_handled(const char *src, const char *dst)
> +{
> +	long handled = -1;
> +
> +	dump_jobs(ifindex_of(src), ifindex_of(dst), &handled);
> +	if (handled < 0) {
> +		fprintf(stderr, "no job from %s to %s\n", src, dst);
> +		exit(1);
> +	}
> +	printf("%ld\n", handled);
> +}
> +
> +int main(int argc, char **argv)
> +{
> +	if (argc >= 4 && !strcmp(argv[1], "add-job")) {
> +		add_job(argv[2], argv[3], argc > 4 && !strcmp(argv[4], "echo"));
> +	} else if (argc == 4 && !strcmp(argv[1], "handled")) {
> +		print_handled(argv[2], argv[3]);
> +	} else if (argc == 2 && !strcmp(argv[1], "no-jobs")) {
> +		long unused;
> +
> +		return dump_jobs(0, 0, &unused) ? 1 : 0;
> +	} else if (argc == 4 && !strcmp(argv[1], "send")) {
> +		send_frames(open_can_socket(argv[2]), atoi(argv[3]));
> +	} else if (argc == 5 && !strcmp(argv[1], "send-count-rx")) {
> +		int rx_sock = open_can_socket(argv[2]);
> +
> +		send_frames(open_can_socket(argv[2]), atoi(argv[3]));
> +		printf("%d\n", count_received(rx_sock, atoi(argv[4])));
> +	} else {
> +		fprintf(stderr, "usage: see the comment at the top of %s.c\n",
> +			argv[0]);
> +		return 1;
> +	}
> +
> +	return 0;
> +}

[Severity: Low]
Should test_vxcan_gw.sh skip instead of fail when the kernel is built
without CONFIG_CAN_RAW?

The script skips when can-gw, vcan or vxcan is not available, but it
never checks for raw CAN sockets. CONFIG_CAN_RAW is a separate option
that CONFIG_CAN_GW, CONFIG_CAN_VCAN and CONFIG_CAN_VXCAN do not select.
Without it, setup_topology() and gw add-job still succeed. Then the
socket() call in open_can_socket() fails and the helper exits with 1,
the same status as for any other error.

check_forwarding() records that as a "cannot send" failure.
test_no_return_to_sender() does not look at the exit status of
box send-count-rx, so it reports "0 of 10 frames forwarded". That is
the message the commit log gives for a kernel without the fix, so a
missing config option can be mistaken for the bug under test.

This only affects custom configurations, since CONFIG_CAN_RAW defaults
to y and is listed in the net/can selftests config.

The J1939 helpers in the same directory probe for the protocol with
can_proto_missing() in j1939_helpers.c and skip when it is missing.
Could this test do something similar, for example with a probe command
in the helper that the script calls before it touches the can-gw module,
and exit with $ksft_skip if socket() fails with EPROTONOSUPPORT or
EAFNOSUPPORT?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261223182614.3041744-1-benjamin.aregger%40kognetwork.ch

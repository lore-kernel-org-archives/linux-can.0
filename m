Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798368981;
	b=JJema0OiXF+AhysKfMsnmlX/QYhRxRwAuLAiYJnq/XgCq59oh/HODGaoxGzLRsKBiHhq
	 LC7TeTjAymsQ7z9kl/nBySNU8jSPTUnaNqcCSwc5U6d49MX2cyqPGHiVyDiDTwFAJYGHX
	 QfON1CC5P7L+HhJh3fAbr0blqSI+7ERcyPRrNH1Aw4igCkzLvmZp/bq4es4vhBiGGfjc3
	 euuBOFtTKADSzCwvgbEOfvpMdtUVIZ6MtWXKAPTEqqTJoyha2zAXHygxC2VfYJJ9buAOT
	 v9QmymecEK3X4IB+6iq1xqBM9UHQIhcQQQnwgA8EtX4HqooT+C8kOVcTH48DzFOqEjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798368981;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=fOB2DfnahZtKD8OnGmRH/t/H8vXSbBZpIy6CIZckYZ8=;
	b=Sx/uAeg0oLDQ24zVnJehA3uAT7C5Fpni7PLXhuLgDSU8tFU+X8niZvFaxWrNA0s4uQu7
	 SFxjAX4GU8sEWvsYfUcdHdMz3HzrV+sdMSiuK7Sx1aJlAu+nzWgJwmAX93EZjqI9PjQou
	 q8OqZnsZ23utY9gtCIiHr9RItkMOk81NOal6RTqlf3uM6L4DfzK3hq5VhLthvdFaDlwru
	 ucOWbmGDhCsOj71rX31L4lq0d4afywO8onR3FUAAK0HPMUm9Nq7jgZcMoNTPGOV7IlZ8u
	 WZfQVZEmqOpRw2bJIDuEtsk7+M+/YFC7zB7Xt+tiPvA1bd4WSP/dnBbEYYFsU1sQtlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gCO45oPu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE39606A338;
	Sun, 27 Dec 2026 10:56:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gCO45oPu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5522E1F000D9;
	Sun, 27 Dec 2026 10:56:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798368981;
	bh=fOB2DfnahZtKD8OnGmRH/t/H8vXSbBZpIy6CIZckYZ8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=gCO45oPuRtGt7G39G+dCAFFE9zcq5WEtfd105axVGJ10cXiMThgavA/L0MIf8fkkI
	 wmME5cckbWDu2sywCgFFdxhFVCSEFRA1XFjxQMnti5Ms2mnYYnu0H7ik40Xxl6g6Sf
	 RVI08Xv1uWTtz1CqHgJx0BZE5O5m1lG273WBRpL0Cy1oM0nVsL+Qnut752UBZ61l8Z
	 di6fatvKNulRi0wMQIrcjKm8QLtvBllV80g9MxlE3gGX/g1n2jeSanilnNGX90DXAg
	 rJoV+2yAabbSLXaQXlOsvzfOkOUXUSyI7RiCEcxQ1CnS7U6CdJlivhg376DprDztDD
	 5xnJ3vHBfSbmw==
Subject:
 Re: [PATCH can v3 2/3] selftests: can: add a test for vxcan with can-gw
From: netdev-bot+sashiko@kernel.org
To: benjamin.aregger@kognetwork.ch
Cc: mkl@pengutronix.de, mailhol@kernel.org, socketcan@hartkopp.net,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, shuah@kernel.org,
 luca.niederhauser@joluna.ch, linux-kernel@vger.kernel.org,
 linux-can@vger.kernel.org, netdev@vger.kernel.org,
 linux-kselftest@vger.kernel.org
Date: Sun, 27 Dec 2026 10:56:19 +0000
Message-ID: <179836897989.3130.6993247322506527076@kernel.org>
In-Reply-To: <20261225212533.1586186-3-benjamin.aregger@kognetwork.ch>
References: <20261225212533.1586186-3-benjamin.aregger@kognetwork.ch>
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

Thank you for your contribution! Sashiko AI review found 10 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 4 · Low: 6

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The guard in test_vxcan_gw.sh (line 362) compares
  /proc/self/ns/net with /proc/1/ns/net.
- [Medium] When can_gw is already loaded with max_hops=1,
  test_vxcan_gw.sh unloads and reloads it if no_jobs_anywhere() finds no…
- [Medium] test_vxcan_gw.sh installs only an EXIT trap (line 376) before
  it changes global module state.
- [Medium] test_vxcan_gw.sh checks for can-gw jobs one namespace at a
  time in no_jobs_anywhere() and then runs 'modprobe -r can-gw' as a…
- [Low] The commit message says the test puts can_gw back as it found it
  'unless a job is in use by then'.
- [Low] The comment above setup_topology() in test_vxcan_gw.sh (line 77)
  says the function sets up 'a virtual bus and the gateway jobs in one…
- [Low] test_fresh_hops_in_other_netns() uses up the full hop budget in
  NS_GW but installs only one job (can0 -> bus1) in NS_BOX.
- [Low] tools/testing/selftests/net/can/config adds CONFIG_NET_NS=y but
  not CONFIG_NAMESPACES=y.
- [Low] add_pair() in test_vxcan_gw.sh returns failure when the pair was
  created and both ends were set up but no carrier appears within…
- [Low] test_vxcan_gw.sh infers that it loaded can_gw itself from an
  earlier '-d /sys/module/can_gw' check and from max_hops reading 2…

--

selftests: can: add a test for vxcan with can-gw

This commit adds test_vxcan_gw.sh and a C helper that send CAN frames over a
vxcan pair, route them with can-gw jobs and check forwarding, echo handling
and the hop limit, both across two network namespaces and inside one. The
script loads or reloads can_gw with max_hops=2 when it finds no jobs, and
tries to restore the module afterwards. A new settings file raises the
timeout for the directory to 180 seconds.

Link: https://lore.kernel.org/linux-can/c589afaf-7ace-4055-b2c8-2dac4bc6bae7@hartkopp.net/

> hops when it finds no job in the current and the named network
> namespaces, and afterwards puts it back as it found it, not loaded or
> loaded with the default, unless a job is in use by then. This has a
> price on a machine that is used for more than the test.

[Severity: Low]
Is a job in use the only case where can_gw is not put back by cleanup() in
test_vxcan_gw.sh?

The v2 => v3 notes below the --- line describe another one. A run that is
stopped by a signal or by the runner's timeout "can still leave namespaces or
a changed can_gw behind: 2 of 30 runs did in my test".

Those notes are dropped when the patch is applied. Could the changelog mention
the interrupted run as well?

> diff --git a/tools/testing/selftests/net/can/config b/tools/testing/selftests/net/can/config
> index e124727f63b64..660ddda142f0d 100644
> --- a/tools/testing/selftests/net/can/config
> +++ b/tools/testing/selftests/net/can/config
> @@ -4,3 +4,5 @@ CONFIG_CAN_GW=m
>  CONFIG_CAN_J1939=m
>  CONFIG_CAN_RAW=m
>  CONFIG_CAN_VCAN=m
> +CONFIG_CAN_VXCAN=m
> +CONFIG_NET_NS=y

[Severity: Low]
Should tools/testing/selftests/net/can/config also list CONFIG_NAMESPACES=y?

In init/Kconfig, NET_NS sits inside the NAMESPACES conditional, and NAMESPACES
is off by default with EXPERT=y:

menuconfig NAMESPACES
	bool "Namespaces support" if EXPERT
	depends on MULTIUSER
	default !EXPERT

If only this fragment is merged into a configuration with EXPERT=y and
NAMESPACES=n, NET_NS stays disabled. setup_ns() then fails and every case of
test_vxcan_gw.sh is skipped.

Several existing fragments, including net/config, also list only
CONFIG_NET_NS=y, and make kselftest-merge pulls in other fragments that enable
NAMESPACES, so this affects a narrow setup.

[ ... ]

> diff --git a/tools/testing/selftests/net/can/test_vxcan_gw.sh b/tools/testing/selftests/net/can/test_vxcan_gw.sh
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

[Severity: Low]
Can a carrier regression in vxcan be hidden as a skipped test here?

When the pair was created and both ends were set up, but no carrier appears
within WAIT_MS, add_pair() in test_vxcan_gw.sh returns failure. All of its
callers, directly or through setup_topology(), then do:

	log_test_skip "$name" "cannot create the interfaces"

The carrier is the job of the driver under test. vxcan_open() in
drivers/net/can/vxcan.c turns it on for both ends once the second one opens:

	netif_carrier_on(dev);
	netif_carrier_on(peer);

The "has no carrier" message is still printed, but would it be better to
report this case as a failure and keep the skip for interfaces that could not
be created?

> +
> +# setup_topology FILLERS - a virtual bus and the gateway jobs in one namespace,
> +# the peer of a vxcan pair in another. Both namespaces are new, so the bus and
> +# the peer get the same index, unless FILLERS interfaces are created in the
> +# peer's namespace first.
> +setup_topology()
> +{
> +	local fillers=$1
> +	local i
> +
> +	setup_ns NS_GW NS_BOX || return
> +	add_vcan "$NS_GW" bus0 || return
> +	for ((i = 0; i < fillers; i++)); do
> +		ip -n "$NS_BOX" link add name "filler$i" type vcan || return
> +	done
> +	add_pair "$NS_GW" pair0 "$NS_BOX" can0
> +}

[Severity: Low]
This isn't a functional bug, but does the comment above setup_topology() in
test_vxcan_gw.sh match the function? It mentions "the gateway jobs", while the
body only creates the namespaces, bus0, the fillers and the vxcan pair.

The jobs are added later by check_forwarding() and test_no_return_to_sender().

[ ... ]

> +test_fresh_hops_in_other_netns()
> +{

[ ... ]

> +	# The echo makes each bus hand the frame to the next job.
> +	for ((i = 1; i < hops; i++)); do
> +		add_vcan "$NS_GW" "hop$i" && gw add-job "$src" "hop$i" echo
> +		check_err $? "cannot add the gateway job to hop$i"
> +		src=hop$i
> +	done
> +	gw add-job "$src" pair0 && box add-job can0 bus1
> +	check_err $? "cannot add the gateway jobs"

[Severity: Low]
Would test_fresh_hops_in_other_netns() in test_vxcan_gw.sh notice a reset that
is only partial?

NS_BOX has a single job, can0 to bus1. can_can_gw_rcv() in net/can/gw.c only
rejects a frame when:

	if (csx->can_gw_hops >= max_hops) {

With max_hops=2, which the script itself loads, a frame that arrives with a
counter of 1 instead of 0 is still routed and the test passes.

The header of the script says the hops "have to start from zero", and
vxcan_xmit() does set can_gw_hops to 0. Could a chain of max_hops jobs in
NS_BOX check the full reset?

[ ... ]

> +# Removing can-gw removes the jobs of every namespace. From here only the
> +# current namespace and the named ones can be looked at.
> +no_jobs_anywhere()
> +{
> +	local list
> +	local ns
> +
> +	"$test_dir/test_vxcan_gw" no-jobs || return 1
> +	list=$(ip netns list) || return 1

[Severity: Medium]
Can running this test delete existing gateway jobs in unnamed network
namespaces?

no_jobs_anywhere() in test_vxcan_gw.sh looks at the current namespace and at
those listed by ip netns. Jobs in an unnamed namespace, as many container
runtimes use, are not seen.

If can_gw is already loaded with max_hops=1 and the only jobs are in such a
namespace, the module setup goes on to remove the module:

	if modprobe -q -r can-gw 2>/dev/null; then

Jobs hold no module reference, so the removal succeeds:

cgw_module_exit()
  unregister_pernet_subsys(&cangw_pernet_ops)
    cangw_pernet_exit_batch()
      cgw_remove_all_jobs(net)

The reload restores max_hops but not the jobs. The commit message does mention
this price, but the test does it by default. Could the reload of a module that
was already loaded be made opt-in?

> +	while IFS= read -r ns; do
> +		[ -n "$ns" ] || continue
> +		ns=${ns% (id: *)}
> +		ip netns exec "$ns" "$test_dir/test_vxcan_gw" no-jobs \
> +			</dev/null || return 1
> +	done <<< "$list"
> +}
> +
> +# Leave can-gw as it was found. A job holds no reference to the module: jobs
> +# that another process adds between the check and the removal are lost.
> +cleanup()
> +{

[ ... ]

> +	case "$GW_MODULE" in
> +	loaded)
> +		no_jobs_anywhere && modprobe -q -r can-gw
> +		[ ! -d /sys/module/can_gw ] ||
> +			echo "WARNING: can_gw stays loaded, a job is in use"
> +		;;
> +	reloaded)
> +		if [ ! -d /sys/module/can_gw ] ||
> +		   { no_jobs_anywhere && modprobe -q -r can-gw; }; then
> +			modprobe -q can-gw max_hops=1
> +		fi

[Severity: Medium]
What happens when another process adds a job between no_jobs_anywhere() and
modprobe -r in cleanup() of test_vxcan_gw.sh?

The namespaces are checked one at a time, and the removal is a separate step:

test                                other process
no_jobs_anywhere() finds no job
                                    RTM_NEWROUTE adds a can-gw job
modprobe -q -r can-gw
  cgw_module_exit() removes it

The module setup further down has the same sequence before its reload.

Two runs of this test in the namespace of init are not serialized either. Can
the cleanup() of one run remove can_gw while the other is between two test
cases?

The comment above cleanup() and the commit message mention the lost jobs, so
this is a known trade-off. A lock file would serialize runs of this test, but
would not protect unrelated can-gw users.

[ ... ]

> +# can-gw and its max_hops parameter are global: do not run in parallel with
> +# other tests, as 'run_kselftest.sh -n' does with each test in its own netns.
> +# The name of that netns can already be gone, so compare the netns itself.
> +if ! [ /proc/self/ns/net -ef /proc/1/ns/net ]; then
> +	echo "SKIP: needs root and the netns of init (not run_kselftest.sh -n)"
> +	exit "$ksft_skip"
> +fi

[Severity: Medium]
Does this network namespace check in test_vxcan_gw.sh also pass inside a
container?

/proc/1 is resolved in the PID namespace of the procfs mount. From
proc_pid_lookup() in fs/proc/base.c:

	task = find_task_by_pid_ns(tgid, ns);

In a container with its own PID and network namespaces, /proc/1 is the
container's init. Both paths then refer to the container's network namespace,
and the test is not skipped.

If that container may load and remove modules and can_gw is loaded with
max_hops=1, no_jobs_anywhere() only sees the container's namespaces. Would
modprobe -r can-gw then delete the jobs of the host and of every other
namespace?

The commit message says the test is "skipped as a whole when it is not in the
network namespace of init", which does not seem to hold in this case.

[ ... ]

> +GW_MODULE=kept
> +NS_GW=
> +NS_BOX=
> +trap cleanup EXIT

[Severity: Medium]
Can cleanup() in test_vxcan_gw.sh run while a modprobe or ip netns add child
is still working in the kernel?

Only EXIT is trapped here. HUP, INT and TERM are not handled until cleanup()
itself runs:

	trap '' HUP INT TERM

tap_timeout() in kselftest/runner.sh nests two timeout commands that send
SIGTERM. If bash runs the EXIT trap at once for an untrapped fatal signal,
which was not verified for this report, this sequence looks possible:

modprobe -q can-gw max_hops=2 is loading the module
SIGTERM arrives and bash starts cleanup()
cleanup() finds no /sys/module/can_gw and prints no warning
the module load completes with max_hops=2

A namespace that is still being created could be left behind in the same way.

The v3 notes report leftovers in 2 of 30 interrupted runs. Could this window
be a cause?

Would a trap such as 'exit 1' for these signals, set before the module is
touched, make bash wait for the child first?

> +
> +if [ ! -d /sys/module/can_gw ]; then
> +	GW_MODULE=loaded
> +	modprobe -q can-gw max_hops=2 2>/dev/null
> +	# not this test's module when the load failed or another process was
> +	# faster and loaded it with the default
> +	[ "$(cat "$MAX_HOPS" 2>/dev/null)" = 2 ] || GW_MODULE=kept

[Severity: Low]
Is reading max_hops=2 enough for the module setup in test_vxcan_gw.sh to know
that this test loaded can_gw?

If another process loads can_gw with max_hops=2 after the -d check and before
this modprobe, the modprobe should succeed without inserting anything, and the
value still matches. That is the usual kmod behaviour and was not checked for
this report.

GW_MODULE then stays "loaded", and cleanup() removes the other process's
module if no job is visible at that time:

	no_jobs_anywhere && modprobe -q -r can-gw

The comment here only covers a module that was loaded with the default. Could
modprobe --first-time tell the two cases apart?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261225212533.1586186-1-benjamin.aregger%40kognetwork.ch

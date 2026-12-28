Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454370;
	b=wVj1+5x8ZwR2RNSt2a9zcnhTeXvS/bH3/pGOZylex+zhm60bc0J+Wrxp44FNvlnj6pvh
	 QcDd0/A0Q+qJ4JBLbOjBEMoZVDgTEXa9Johx1S6PLiNUh8Mx3WaVcgg5XCHAaiUVB0DgZ
	 xf9txJXhhX83J8KxZwh7euZb/6Y6tKcW5ah/xVnMTrhuTwWGjQQYoHDJQI8Uv8klFHbHi
	 2DDzNXW19pkas00fxyCNqs9UExy5iXILxAcq4GO/BovIVoScvtAa/Y1tyA1UKZkx5lgTL
	 6uNxru7mZDtxtnsM2p8jJW+XAQhxopZ5p+wdEb0R1ZmhB4xiz/6Gtvu1t9WziffIKxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454370;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=NrzPRPLiKlYiibET/8RqbbJGOfHjd2uepqc/o5ls+74=;
	b=yb5k7xDQC0pCxcfTXeDV+162AS7eTP2q3IemcDsbaUVwJvTsjT6Fp/V7v7mWwITQxT7N
	 yegsWNhS8iZgKyNMBGzD5eX3fT/eNAlwtbgBkzzTu3MH4QMK15GVEyX8ABZl7YzPOz30e
	 tZF3injuV/vMcfTAfeexv3YlBeydkMLriZRk26Nm8Xz0T3PHDFA9rMl79ruIzXxJMzuwU
	 E7blYMOcWMxpGZiSv+Py2Z+1QsZ2osdq9zCJRLDIYTDbepxffUZnmodI7UKNwPYedc87O
	 Cw0ijdFKiffTtQkFAOrC/xT5xbWU+PfAJ8rGstKslK/cjlHZ7OJZVDgaUqcSVvGPd+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q1yZdj9w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AAEF606A68D;
	Mon, 28 Dec 2026 10:39:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q1yZdj9w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 892CA1F000D9;
	Mon, 28 Dec 2026 10:39:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798454370;
	bh=NrzPRPLiKlYiibET/8RqbbJGOfHjd2uepqc/o5ls+74=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=Q1yZdj9w3M9OXmody/B0s56bE6PUeNgSUtkXWi26l0oF9Wf8HU9sSYKJx64FU6s0h
	 wPZRp6Zpuz1zDJRv1tIoV6uc8Nmwynq3JD42yjfPN/yTQdvVDyTiHSH5F2OSTUeDmc
	 +mwmOaSaA9BBdYygpjneWePmE0s2OEm0+Re31/kLliufPvcs4BoPqF6MXQcQoo4386
	 D3ymUDvHBoUMvcmHB8JDYiSp9gb7wXdN2C5qdpmnbXijbY/ZQYoIsdn1h91BgHhPAS
	 T3h0hUJPcNHDHGeQuoarV4oaweCahCESOlt3dBNuej2mf75oPW652IXwkrOXvbU9OE
	 YWvlp0gnaKOtQ==
Subject:
 Re: [PATCH can v4 2/3] selftests: can: add a test for vxcan with can-gw
From: netdev-bot+sashiko@kernel.org
To: benjamin.aregger@kognetwork.ch
Cc: mkl@pengutronix.de, mailhol@kernel.org, socketcan@hartkopp.net,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, shuah@kernel.org,
 luca.niederhauser@joluna.ch, linux-kernel@vger.kernel.org,
 linux-can@vger.kernel.org, netdev@vger.kernel.org,
 linux-kselftest@vger.kernel.org
Date: Mon, 28 Dec 2026 10:39:29 +0000
Message-ID: <179845436913.3130.17030627635068729898@kernel.org>
In-Reply-To: <20261226213526.238269-3-benjamin.aregger@kognetwork.ch>
References: <20261226213526.238269-3-benjamin.aregger@kognetwork.ch>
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

Thank you for your contribution! Sashiko AI review found 7 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 3 · Low: 4

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] test_vxcan_gw.sh can silently delete existing can-gw jobs in
  unnamed network namespaces.
- [Medium] On SIGTERM, SIGHUP or SIGINT, cleanup() in test_vxcan_gw.sh
  can run while the interrupted `ip netns add`, `modprobe -r can-gw` or…
- [Medium] test_vxcan_gw.sh can delete can-gw jobs that another process
  adds between the job check and the module removal.
- [Low] The reload of can_gw in test_vxcan_gw.sh needs
  CONFIG_MODULE_UNLOAD, but the patch does not add it to…
- [Low] A vxcan pair that is created and set up but never gets a carrier
  is reported as SKIP "cannot create the interfaces", not as a failure.
- [Low] When ip(8) is missing or has no netns support, test_vxcan_gw.sh
  loads can_gw with max_hops=2 and leaves it loaded.
- [Low] test_vxcan_gw.sh can treat a can_gw module that another process
  loaded as its own.

--

selftests: can: add a test for vxcan with can-gw

This commit adds test_vxcan_gw.sh and a C helper, which send CAN frames over
a vxcan pair and check how can-gw jobs route them across two network
namespaces and within one. The script loads can_gw with max_hops=2, or
reloads it when it finds no job, and restores it afterwards. A new settings
file raises the timeout of the directory to 180 seconds.

Link: https://lore.kernel.org/linux-can/c589afaf-7ace-4055-b2c8-2dac4bc6bae7@hartkopp.net/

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
Should CONFIG_MODULE_UNLOAD=y be added to this fragment as well?

The reload of can_gw in test_vxcan_gw.sh depends on it. On a kernel without
it, the J1939 tests load can_gw with the default of one hop, and then this
removal fails:

	if modprobe -q -r can-gw 2>/dev/null; then
		modprobe -q can-gw max_hops=2 2>/dev/null
	else
		GW_MODULE=kept
	fi

max_hops stays at 1 and test_no_return_to_sender() takes its
"can_gw max_hops < 2" skip, which is the case the reload was added to avoid.

Other selftests such as bpf, ftrace and proc list this option in their config
fragments.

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

[Severity: Low]
Could a carrier timeout in add_pair() be reported as a failure instead of a
skip?

When the ip link add and both ip link set up commands succeed, vxcan support
is present. If link_up() then does not see "state UP" within WAIT_MS,
add_pair() returns the same status as for a failed ip link add.

Every caller, for example test_forward_same_index() and
test_hop_limit_in_one_netns(), turns that into:

	log_test_skip "$name" "cannot create the interfaces"

Would a regression in the carrier handling of vxcan_open() then skip all
subtests with a misleading reason, rather than fail them?

> +}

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
Can this silently delete existing can-gw jobs in unnamed network namespaces?

no_jobs_anywhere() looks at the current namespace and the names from
ip netns list. Typical container namespaces and those made with unshare -n
are not in that list, so the function returns 0 even when they have jobs.

If can_gw was already loaded with max_hops < 2, the script then unloads it.
Jobs hold no module reference, so the removal succeeds:

cgw_module_exit()
  unregister_pernet_subsys(&cangw_pernet_ops)
    cangw_pernet_exit_batch()
      cgw_remove_all_jobs(net)	/* for every namespace */

cleanup() restores only the module with max_hops=1. The lost jobs are not
restored, and no warning is printed about them.

The comment above no_jobs_anywhere() mentions the limited view, but the
commit message says:

    The test
    therefore loads the module again with two hops when it finds no job,
    and puts it back afterwards.

Could the script avoid the reload when it cannot rule out such jobs, or at
least tell the user about it? Could the commit message mention this loss?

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

[Severity: Medium]
Is it acceptable for the test to lose another process's jobs in this window?

no_jobs_anywhere() checks the namespaces one after another, and nothing
prevents a new job from being added before the module is removed:

test_vxcan_gw.sh                     other process
no_jobs_anywhere()
  namespace A has no job
                                     adds a job in A, gets a success reply
modprobe -q -r can-gw
  cangw_pernet_exit_batch()
    cgw_remove_all_jobs(A)

This applies to the initial reload and to both branches in cleanup(). RTNL
covers the removal itself, but not the interval between the userspace check
and the removal.

The commit message says the test must not run next to other tests that use
can_gw. The check for the network namespace of init excludes
run_kselftest.sh -n, but does anything exclude other users of the gateway?

> +cleanup()
> +{
> +	# The timeout of the selftest runner sends SIGTERM more than once: a
> +	# second one must not end the cleanup.
> +	trap '' HUP INT TERM
> +
> +	# These two are all that is left: setup_ns removes the namespaces of
> +	# the test before. It only notes a namespace once it is set up
> +	# completely, so they are named here.
> +	cleanup_ns "$NS_GW" "$NS_BOX"
> +	case "$GW_MODULE" in
> +	loaded)
> +		no_jobs_anywhere && modprobe -q -r can-gw
> +		[ ! -d /sys/module/can_gw ] ||
> +			echo "WARNING: can_gw stays loaded, a job is in use"

[Severity: Low]
What happens here when ip(8) is missing or has no netns support?

If can_gw was not loaded before, the script loads it with max_hops=2 without
first checking that ip netns list works. setup_ns then fails and all subtests
are skipped.

In cleanup(), no_jobs_anywhere() fails on the same command:

	list=$(ip netns list) || return 1

The removal is therefore not attempted, can_gw stays loaded with max_hops=2,
and the message says that a job is in use although there is none.

Could the script check that ip netns list works before it loads the module?

> +		;;
> +	reloaded)
> +		if [ ! -d /sys/module/can_gw ] ||
> +		   { no_jobs_anywhere && modprobe -q -r can-gw; }; then
> +			modprobe -q can-gw max_hops=1
> +		fi
> +		[ "$(cat "$MAX_HOPS" 2>/dev/null)" = 1 ] ||
> +			echo "WARNING: can_gw is not back at max_hops=1"
> +		;;
> +	esac
> +}

[ ... ]

> +GW_MODULE=kept
> +NS_GW=
> +NS_BOX=
> +trap cleanup EXIT

[Severity: Medium]
Can cleanup() run while an interrupted ip or modprobe command is still
finishing in the kernel?

Only EXIT is trapped here. When a signal such as SIGTERM ends the script,
bash does not wait for the foreground command before it runs the EXIT trap.

tap_timeout() in kselftest/runner.sh nests two timeout commands, so SIGTERM
can also arrive more than once. A repeated one may come in before cleanup()
reaches its trap '' HUP INT TERM line.

One possible sequence during the initial reload:

modprobe -q -r can-gw                still in delete_module()
SIGTERM
cleanup()
  /sys/module/can_gw still exists
  modprobe -q -r can-gw              fails with -EBUSY
  modprobe -q can-gw max_hops=1      skipped

The first removal then completes and can_gw ends up unloaded.

In a similar way, if cleanup_ns runs before an interrupted ip netns add has
created the name, the namespace is left behind.

The patch notes report leftovers in 2 of 30 interrupted runs. Could this
window be the reason?

Would something like this, set before any resource is acquired, make bash
wait for the foreground command first?

	trap 'exit 1' HUP INT TERM

> +
> +if [ ! -d /sys/module/can_gw ]; then
> +	GW_MODULE=loaded
> +	modprobe -q can-gw max_hops=2 2>/dev/null
> +	# not this test's module when the load failed or another process was
> +	# faster and loaded it with the default
> +	[ "$(cat "$MAX_HOPS" 2>/dev/null)" = 2 ] || GW_MODULE=kept

[Severity: Low]
Does a value of 2 show that this test loaded the module?

If another process loads can_gw with max_hops=2 after the check of
/sys/module/can_gw, this modprobe still returns success because the module is
already loaded. The comparison matches, GW_MODULE stays "loaded", and
cleanup() may unload a module that belongs to the other process.

The comment covers only a competing load with the default value.

The reload path below has a similar gap, as nothing checks who loaded the
module after the removal. cleanup() may then put that module back to
max_hops=1.

Would modprobe --first-time help to tell these cases apart?

> +elif [ "$(cat "$MAX_HOPS")" -lt 2 ] && no_jobs_anywhere; then
> +	GW_MODULE=reloaded
> +	if modprobe -q -r can-gw 2>/dev/null; then
> +		modprobe -q can-gw max_hops=2 2>/dev/null
> +	else
> +		GW_MODULE=kept
> +	fi
> +fi

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261226213526.238269-1-benjamin.aregger%40kognetwork.ch

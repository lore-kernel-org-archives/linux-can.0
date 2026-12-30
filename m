Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593017;
	b=c3tHCLNRxboi4jiYj9puAb+2aI5FztvT7+6ou7mEzy+ikZ0sRcCWyefkdSaW9w55+yIx
	 52kvj599UpYDxdnckZzXAu4dBHJqZVmbdzbCeTjzvjWlWnt/DSxb87GQj8DutURsHlGdN
	 4lVyPsiFf25k+xNN228v17q4yMB2t4SSKesyfx9fAy0Vi8LT/PqVE5Y6j/Ho/YB878ulc
	 +sExLkLxpE1PWEF4nKvdIispw09cdumOjcCU7SolAwpgDZBacNSOTOy1AAIO9rqbVI/K1
	 rU9AKwhTBWDSiBqVxaaqwdfJhjPWcO0gIueAX/qbGl+ilrLBm1GE4r+0VTseNDoZUmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593017;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=p/plfm798J6HQYOEPPfSjDl0yo+KzR+LyVN/O1gYkZ8=;
	b=xSfST9FrMBOBIRYtXRFzea133WUui+tPKMP7A22DTsCKD7a9ejo3iLb5XgeHxZldxfTT
	 /R+nKbj5qX0q8DXmVGs5kqR+5sORSvRZyDHoreRcunh6ZCb5knVneKv5gRoPin+8nekBh
	 M18ygedLSF4ox+RTHjqCPWfaCD6+/kmusXLXWqBagmfRC56cuGb9FFsE6uV2acezq6+8q
	 RUgUnPJWwsPR8ughxsDAS3nc0pTQEvMkaItUn2iElMpIic5MIj6ZO3TIj9Is4cdPnM0ED
	 z/5CDh6ncd2TLHkvYQoq2GtZiA3HVwCEyzuSP4TD3vipcGk9ENpSYL8bek1UixW7W3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXVAlFNr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C5EB606A693;
	Wed, 30 Dec 2026 01:10:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iXVAlFNr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5378D1F000DA;
	Wed, 30 Dec 2026 01:10:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798593017;
	bh=p/plfm798J6HQYOEPPfSjDl0yo+KzR+LyVN/O1gYkZ8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=iXVAlFNrthNPYB8zoDuJPjUGJXqQIFZ4PjEaygGjQtRDQZE4eUL3rTuxXInfJoitn
	 Go4BDfLvjSNCgXJfS3ae3stuxOcKq3ompHJiyo74W/SfSedhDGGBTSeVJb7Nxd9fgV
	 0VwVNPcSbBeS2VHY7j6HzBmWAgS4xjf8BpxSJMvBSZ+CZxd9nqonLrK/eO8D3jrT+b
	 HY9fAC+x29nUtLMtpEMwgOWowwICyOuaspnj1oAvQwxjUoNohUbrkmuMFbTcKUQjP9
	 RzlkuRB4rVoWlMI9sHMzHTqorLjrKs2RF5VeODtfgRwZUpnig8nxjiUFKMn8AHM8wn
	 a/GoyZtZF03Iw==
Subject:
 Re: [PATCH can v5 2/3] selftests: can: add a test for vxcan with can-gw
From: netdev-bot+sashiko@kernel.org
To: benjamin.aregger@kognetwork.ch
Cc: mkl@pengutronix.de, mailhol@kernel.org, socketcan@hartkopp.net,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, shuah@kernel.org,
 luca.niederhauser@joluna.ch, linux-kernel@vger.kernel.org,
 linux-can@vger.kernel.org, netdev@vger.kernel.org,
 linux-kselftest@vger.kernel.org
Date: Wed, 30 Dec 2026 01:10:15 +0000
Message-ID: <179859301592.3130.7119522968747860665@kernel.org>
In-Reply-To: <20261228120629.2800847-3-benjamin.aregger@kognetwork.ch>
References: <20261228120629.2800847-3-benjamin.aregger@kognetwork.ch>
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

Critical: 0 · High: 0 · Medium: 2 · Low: 5

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] test_vxcan_gw.sh can permanently delete CAN gateway jobs it
  does not own, even when it runs alone.
- [Medium] The check for gateway jobs and the removal of can_gw are not
  atomic.
- [Low] tools/testing/selftests/net/can/config does not request
  CONFIG_MODULE_UNLOAD, although test_vxcan_gw.sh must unload and reload…
- [Low] A failure recorded by add_pair() can be reported as SKIP, which
  contradicts its comment "A pair that exists has to come up, or the…
- [Low] no_jobs_anywhere() returns the same status for "a job exists" and
  "a namespace could not be inspected".
- [Low] A second SIGTERM can still abort the cleanup in test_vxcan_gw.sh.
- [Low] The script can treat a can_gw module loaded by another process as
  its own.

--

selftests: can: add a test for vxcan with can-gw

This commit adds test_vxcan_gw.sh and a C helper, which send CAN frames over
a vxcan pair and check how can-gw jobs route them, with the ends of the pair
in two network namespaces and in one. The script reloads can_gw with
max_hops=2 when it finds no job and puts the module back afterwards. A new
settings file raises the timeout of the directory to 180 seconds.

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
Should CONFIG_MODULE_UNLOAD=y be listed in
tools/testing/selftests/net/can/config as well?

The J1939 tests run first and load can_gw with the default max_hops=1, so
test_vxcan_gw.sh has to unload and reload the module to get two hops. On a
kernel without CONFIG_MODULE_UNLOAD the removal fails and the script keeps
the module as it is:

	if modprobe -q -r can-gw 2>/dev/null; then
		modprobe -q can-gw max_hops=2 2>/dev/null
	else
		GW_MODULE=kept
	fi

test_no_return_to_sender() is then always skipped with "can_gw max_hops < 2".

> diff --git a/tools/testing/selftests/net/can/test_vxcan_gw.sh b/tools/testing/selftests/net/can/test_vxcan_gw.sh
> new file mode 100755
> index 0000000000000..310f543c583fb
> --- /dev/null
> +++ b/tools/testing/selftests/net/can/test_vxcan_gw.sh
> @@ -0,0 +1,404 @@

[ ... ]

> +# add_pair NS NAME PEER_NS PEER_NAME - fails when the pair cannot be created,
> +# which skips the test. A pair that exists has to come up, or the test fails.
> +# The end that is set up first only transmits once the link watch has seen
> +# the carrier, so wait for it.
> +add_pair()
> +{
> +	ip -n "$1" link add name "$2" type vxcan peer name "$4" netns "$3" ||
> +		return
> +	ip -n "$1" link set dev "$2" up && ip -n "$3" link set dev "$4" up
> +	check_err $? "cannot set up the vxcan pair"
> +	busywait "$WAIT_MS" link_up "$1" "$2"
> +	check_err $? "$2 has no carrier"
> +	return 0
> +}

[Severity: Low]
Can a failure recorded by add_pair() still end up as a skipped test?

When the link setup or the carrier wait fails, add_pair() notes this only in
RET and returns 0. Two callers in test_vxcan_gw.sh run another setup step
after it in the same condition:

test_no_return_to_sender()
	if ! { setup_topology 3 && add_vcan "$NS_GW" bus1; }; then
		log_test_skip "$name" "cannot create the interfaces"

test_fresh_hops_in_other_netns()
	       add_pair "$NS_GW" pair0 "$NS_BOX" can0 &&
	       add_vcan "$NS_BOX" bus1; }; then
		log_test_skip "$name" "cannot create the interfaces"

If add_vcan for bus1 then fails too, log_test_skip() in net/lib.sh overrides
RET and the recorded failure is lost:

	RET=$ksft_skip retmsg= log_test "$@"

This seems to contradict the comment "A pair that exists has to come up, or
the test fails". Would creating bus1 before the pair avoid it?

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
Can this remove gateway jobs that the test does not own, even when it runs
alone?

no_jobs_anywhere() looks at the current namespace and at the ones shown by
ip netns list. A job in an unnamed namespace is missed, for example one made
with unshare(CLONE_NEWNET) or by a container runtime that does not register
under /run/netns.

If can_gw is already loaded with max_hops=1 and the only job is in such a
namespace, the startup code goes on to unload the module:

	elif [ "$(cat "$MAX_HOPS")" -lt 2 ] && no_jobs_anywhere; then
		GW_MODULE=reloaded
		if modprobe -q -r can-gw 2>/dev/null; then

A job holds no module reference, so the removal succeeds and takes the jobs
of every namespace with it:

cgw_module_exit()
  unregister_pernet_subsys()
    cangw_pernet_exit_batch()
      cgw_remove_all_jobs()

cleanup() puts back max_hops=1, but it neither restores nor reports the lost
jobs.

The comment above no_jobs_anywhere() notes that only the current and the
named namespaces can be looked at. The commit message says the module is
loaded again "when it finds no job", without this limit.

Could the script skip the reload of a module it did not load, or make the
reload opt-in?

> +	while IFS= read -r ns; do
> +		[ -n "$ns" ] || continue
> +		ns=${ns% (id: *)}
> +		ip netns exec "$ns" "$test_dir/test_vxcan_gw" no-jobs \
> +			</dev/null || return 1
> +	done <<< "$list"
> +}

[Severity: Low]
Should no_jobs_anywhere() tell "a job exists" apart from "a namespace could
not be inspected"?

A failed ip netns list, a stale file in /run/netns that ip netns exec cannot
enter, or a namespace deleted after the list was taken all return 1, the same
as an existing job.

If the test loaded can_gw itself, cleanup() then leaves it loaded with
max_hops=2 and prints a reason that does not apply:

	no_jobs_anywhere && modprobe -q -r can-gw
	[ ! -d /sys/module/can_gw ] ||
		echo "WARNING: can_gw stays loaded, a job is in use"

If the test reloaded can_gw, max_hops stays at 2. At startup the same result
suppresses the reload, and test_no_return_to_sender() is skipped.

Keeping the module in an unknown state looks like the safe choice. Could the
helper return a separate status so that the message names the real reason, and
could the inspection be tried before the test loads the module?

[ ... ]

> +GW_MODULE=kept
> +NS_GW=
> +NS_BOX=
> +trap cleanup EXIT
> +trap 'exit 1' HUP INT TERM

[Severity: Low]
Can a second SIGTERM still end the script before cleanup() has done its work?

The signals are only ignored once the first command of cleanup() has run:

	trap '' HUP INT TERM

The sequence in question is:

  first SIGTERM
    exit 1
      EXIT trap starts cleanup()
  second SIGTERM, before trap '' HUP INT TERM has run
    exit 1 again, inside the EXIT trap

bash does not restart an EXIT trap that is already running, so cleanup_ns and
the modprobe calls would be skipped. The test namespaces would stay behind,
and can_gw would stay loaded with max_hops=2.

tap_timeout() in kselftest/runner.sh nests two timeout commands with the same
limit, so two signals can arrive close together.

This comes from reading the code and was not reproduced. The window is very
short, and the changelog reports 56 stopped runs without leftovers.

Would ignoring the signals as the first action of the signal trap narrow the
window further?

	trap 'trap "" HUP INT TERM; exit 1' HUP INT TERM

> +
> +if [ ! -d /sys/module/can_gw ]; then
> +	GW_MODULE=loaded
> +	modprobe -q can-gw max_hops=2 2>/dev/null
> +	# not this test's module when the load failed or another process was
> +	# faster and loaded it with the default
> +	[ "$(cat "$MAX_HOPS" 2>/dev/null)" = 2 ] || GW_MODULE=kept

[Severity: Low]
What happens in this GW_MODULE setup if another process loads can_gw with
max_hops=2 between the directory check and the modprobe?

modprobe then succeeds without inserting anything, the parameter still reads
2, and GW_MODULE stays at "loaded". When cleanup() finds no job, it unloads a
module that belongs to the other process. The comment covers only the case
where the other process used the default.

Would modprobe --first-time with a check of its exit status settle who loaded
the module?

> +elif [ "$(cat "$MAX_HOPS")" -lt 2 ] && no_jobs_anywhere; then
> +	GW_MODULE=reloaded
> +	if modprobe -q -r can-gw 2>/dev/null; then
> +		modprobe -q can-gw max_hops=2 2>/dev/null
> +	else
> +		GW_MODULE=kept
> +	fi
> +fi

[Severity: Medium]
Is there a window here between no_jobs_anywhere() and modprobe -r in which
another process can lose a job?

no_jobs_anywhere() checks the namespaces one after another. The following
order looks possible:

  test_vxcan_gw.sh                     other process
  no_jobs_anywhere()
    namespace A has no jobs
                                       adds a job in namespace A
    namespace B has no jobs
  modprobe -q -r can-gw
    cangw_pernet_exit_batch()
      cgw_remove_all_jobs()

The removal succeeds, because a job holds no module reference, and the other
process gets no error. cleanup() has the same check and removal at exit.

The comment above cleanup() documents this: "jobs that another process adds
between the check and the removal are lost". The comparison with the netns of
init excludes run_kselftest.sh -n, but not other users of can-gw or a second
run of the test in the init namespace.

Could the test avoid removing a module that it did not load itself?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261228120629.2800847-1-benjamin.aregger%40kognetwork.ch

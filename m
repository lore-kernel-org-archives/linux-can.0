Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798379101;
	b=OtYfZ3lA8iwnEojgAoIEGXvS1b4adIcXU9A4Ud743MBxvoN0lFEiLlGPz9kCmFYTtzaI
	 7A8Ixz348984WwZhIXAe9zRgGUMmmnOMiNBa5wWi1YfOEVMc95d7UQLmxwf9ZYdI8dgwP
	 sUPvLMSq1O6OBs1trxSG2pgfezYU1GpPNv6ADVB+KM4gxv1ubBShWGf5FXcKIiXazy8JL
	 2qYa4EWTR79gfh+6bZkXHm0GCXX8rN/rh/8XeP+V8GjQGk+sMsRIpJkeNMqcRlQ4/grgM
	 30eLjYbs2VgOjOaSh3/L9+TeTHKZYYKblFDQ7JpkZ7/mE6ddkz4ZQ3SPUhemagllPeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798379101;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=iD19uakizbHVI8daS0y69EwUjLZtAFkQm4QBFEnA/Tk=;
	b=BylXgCmDMWzY8CIilEsWMwG2QMjPPTa0xn1yuFmrBKvzigZTWfQDAPXJSXhwVfxiFSDT
	 ypcmFMR77s4JaMQaisCnmqwvnVKaB5TiMpa3AWRSMF5a3mPKmxHW8ZTqq8r3PffDRYSMN
	 Ss1uOCrQNFypQSs8Hv+xRMS6Erb7Fy6n17Kb6ZFdKNtpGewQBz+hSiKG6gl8cytcVjnwa
	 Ehay4YAvKFuUHGfFiTAOBkR/LRO/SKTYSvW/AqbK+yKlbyRQ4Xo3KkihMcrRkGxhRYuUo
	 o+WITlMSjlyV9UNR5BWOu/fl9qUnBWckU6Y/WmnblLmBJfjT+TeNVUOvIpKosgKhuaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=eAbamfnD;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=9WDkskQm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.51
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17F66606A31A;
	Sun, 27 Dec 2026 13:44:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17F66606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=eAbamfnD;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=9WDkskQm
ARC-Seal: i=1; a=rsa-sha256; t=1798379090; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=hsnlf1XXttFXmRYOLA8JzQXvHdqWd9TCUPYPx+CkJmIysdNks8Vir956C3p44WHMme
    e7gbYYyzGOe2kC9OjMmND5aOz1kaO0gMxK97jYFXp3axlGWp9ANGodthNhiEAlLB/tMj
    /A9BOkfq2hxSVTKTOGuLMlzXtbNRzCTMP7sVSjD7b3T17lso+6q4UXVgbojJYy7B6Gs6
    jVWTVz290fzYPfOL5LjgNzB1OJuegfbXqR26sPlxZv/cvtlpnP8wNQpGYJDtIuMFBxZK
    xlCidzISO2SWfFVgITtXnENYFgN8DXIbHbp8Tj3uUm+Mx1zp/W4pc28WKTZsFD6JhSbQ
    Oviw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1798379090;
    s=strato-dkim-0002; d=strato.com;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=iD19uakizbHVI8daS0y69EwUjLZtAFkQm4QBFEnA/Tk=;
    b=BgwH2sY6c/Juy3Cus66AvkRsFvU5YyMbSdZNzEB++N2Gj4/P7o5tbH0+semAVDUAMc
    FZIeaARoN3EYJ5fPZspgLQzUE6RFJOxbsYWlXN5ddRZmvCYPk0CBoSneDg8HYtL4ip91
    esgWoQ1Mj7UbOdRxmh/iSFwA+1HO+sl2EctGps8oubQXr5Cm9HkPSyrpg3hprVhqraXR
    +Sg/M9nt8fVUKFsXf2PaXWrIHJuCXmylY5l9/9Umn02lsLEOQx2vropMoK3JQyrx9Ypj
    KnFe/i9O8dfoQX3URZjke2I0TxZ+SuSb/cxfIRcE5Sp8yn/SQ8S9Wk5lTpI6CDO86uD/
    +3hg==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1798379090;
    s=strato-dkim-0002; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=iD19uakizbHVI8daS0y69EwUjLZtAFkQm4QBFEnA/Tk=;
    b=eAbamfnDfzfH+o0RPTM1NE6eYTw+xtSiV//w69KUkOSVubjpXMBQ787neo9JInHZ7F
    I+2Mlu2HdXA0CEKJmkQRKVYlgx6VbGFHNh+5CP6BoFlKIaQUizfenuBwQFWXZ+cqv3x0
    wZ33wbCKknlpc2CX6aaZaDQx/4NnqVIYgV+PSz2Vf04/D8G4qeT2DqGJfBHpaPCZekOH
    YwMnpLWAa4HyxgT2zl4j/V05COLP/8n1LyVUeNC/BlA13h/vCtl4su+Nf1XPYpSVit2U
    xVjmhW8HhZ3Lp8uBMzTkEDBGnH2sHbmQoAEf2Ex0BpLQp+2vSiW5m1lk/xOHPqhaVpIB
    TvoQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1798379090;
    s=strato-dkim-0003; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=iD19uakizbHVI8daS0y69EwUjLZtAFkQm4QBFEnA/Tk=;
    b=9WDkskQm77LjQQRyVY1LhmDwyt7W/dM0i2vc1P3lv7rQ6P94pxVAzC5Cy3OmQMZdou
    EyFzMyhpJ3hXvrDt/ABg==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [IPV6:2a00:6020:4a38:6810::989]
    by smtp.strato.de (RZmta 55.6.9 AUTH)
    with ESMTPSA id K2124d2BRDioIAX
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sun, 27 Dec 2026 14:44:50 +0100 (CET)
Message-ID: <83fc9f85-e241-4457-ab25-c6e55211f55f@hartkopp.net>
Date: Sun, 27 Dec 2026 14:44:45 +0100
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH can v4 0/3] can: vxcan: fix can-gw routing across network
 namespaces
To: "Benjamin Aregger (HESS AG)" <benjamin.aregger@kognetwork.ch>
Cc: Marc Kleine-Budde <mkl@pengutronix.de>,
 Vincent Mailhol <mailhol@kernel.org>,
 Luca Niederhauser <luca.niederhauser@joluna.ch>,
 linux-kernel@vger.kernel.org, linux-can@vger.kernel.org,
 netdev@vger.kernel.org, linux-kselftest@vger.kernel.org
References: <20261226213526.238269-1-benjamin.aregger@kognetwork.ch>
Content-Language: en-US
From: Oliver Hartkopp <socketcan@hartkopp.net>
In-Reply-To: <20261226213526.238269-1-benjamin.aregger@kognetwork.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Benjamin,

On 26.12.26 22:35, Benjamin Aregger (HESS AG) wrote:
> Hello,
> 
> this is v4 of my first kernel submission. It is AI assisted (details at
> the end), so please keep telling me what I get wrong in the process. I
> found the problem at work at HESS AG (Bellach, Switzerland), in a setup
> that bridges the CAN interfaces of a host into containers with vxcan
> pairs and can-gw jobs.


thanks for the update! Patch 1 is fine now. I ran test_vxcan_gw.sh from v4
on my system: without patch 1 the three expected tests fail (same index, no
return to the sender, hop limit), and with patch 1 all six tests pass.

Please add my

Acked-by: Oliver Hartkopp <socketcan@hartkopp.net>
Tested-by: Oliver Hartkopp <socketcan@hartkopp.net>

to patch 1 and leave it unchanged. I have some small remarks on the other
patches for a hopefully final v5.

Before sending v5, please wait for the two Sashiko reviews of v4 (from
sashiko-bot and netdev-bot). I don't expect any new remarks, but this way
we can handle everything in one go.

Patch 2:

- add_pair() should only lead to a skipped test when the vxcan pair cannot
   be created. When the pair exists but cannot be set up or does not get a
   carrier, the test should fail, as this would be a problem in vxcan.

- The comment above setup_topology() mentions the gateway jobs, but they are
   added later by the tests.

- Please add a trap for the signals next to 'trap cleanup EXIT':

	trap 'exit 1' HUP INT TERM

   Then bash waits for a running modprobe or ip command before cleanup() is
   started. This addresses the Sashiko remark about signals.

Patch 3:

- Please drop the change of the comment in vxcan_xmit(), sorry for not
   mentioning this earlier. The existing comment is still correct. The patch
   then only contains the documentation in gw.h. Please update the commit
   message accordingly.

- Please remove "without counting them". The hop limit is checked first, so
   such a frame may be counted as deleted:

  * CGW_FLAGS_CAN_IIF_TX_OK (flag of struct rtcanmsg):
  * Allow sending a CAN frame back to its incoming interface, the first one
  * it appeared on since it last entered this network namespace. Without 
this
  * flag the rule skips such frames, and a rule with the same source and
  * destination interface is rejected. A frame that enters another namespace
  * via vxcan starts there with a new incoming interface and hop counter.
  * Routing loops across namespaces are therefore not detected.

The other remarks in the Sashiko reviews of v3 need no change IMO:

- Counting the hops across a vxcan pair in one namespace and not detecting
   loops across namespaces is intended and described in the commit message.
   Creating such jobs requires CAP_NET_ADMIN in the initial user namespace.

- Reloading can-gw in the selftest is acceptable for a system under test.
   The netns check does not detect a container with its own PID namespace,
   but this only matters if the container is allowed to unload kernel
   modules. That's not a use case we need to handle here.

- The data race on peer->ifindex is harmless, as the frame is dropped in
   enqueue_to_backlog() when the peer is not running.

If these remarks show up again for v4, there is no need to address them.

The missing tx_dropped increment in vxcan_xmit() when skb_clone() or
skb_ext_add() fails is an older issue and not related to your series. I will
send a separate patch for can-next once your patches have shown up there.

As the selftest changes in v5, please run it again with and without patch 1.

Best regards,
Oliver

> 
> can-gw does not send a frame back to its incoming interface and limits
> the number of hops. vxcan handles both values wrongly. It keeps the
> incoming interface when a frame enters another network namespace, where
> that index has no meaning, and it resets the hop counter also when both
> ends of a pair are in one namespace. So frames are dropped or routed
> back to their sender, and a frame can loop forever. Every kernel with
> vxcan has this, since v4.12.
> 
> Patch 1 is the fix, with the code Oliver proposed in the review of v1.
> Kernels up to 6.19 need a variant of it. I will send that one for the
> stable lines when this patch fails to apply there.
> 
> Patch 2 adds a selftest that fails without patch 1. It loads can_gw
> again with two hops when it finds it with one.
> 
> Patch 3 documents CGW_FLAGS_CAN_IIF_TX_OK: the incoming interface, and
> with it the check that the flag turns off, is only valid within one
> network namespace, so routing loops across namespaces are not detected.
> Such a loop is documented and not stopped. The patch is not for stable
> and can go through can-next once patch 1 is there.
> 
> Only descriptions and comments changed since v3, so the tests were not
> run again. They are the ones of v3, all in QEMU/KVM on x86-64 with vcan
> and vxcan, without CAN hardware; all but the last on kernels built from
> the net tree (base commit below):
> 
>   - test_vxcan_gw.sh fails without the fix and with v1. With the fix it
>     passes, also 20 times in a row, with can_gw not loaded, loaded with
>     1 hop (it is then loaded again with 2 and put back) and loaded with
>     2 or 6 hops. With a job of somebody else in place the module is left
>     alone: the check for returned frames is skipped, the others pass and
>     the job is still there.
>   - The six existing net/can selftests pass on the kernels without the
>     fix, with v1 and with the fix, also with can_gw loaded with two hops
>     before them.
>   - Under "run_kselftest.sh -n" the six existing tests pass next to each
>     other and the new one is skipped. This holds when the runner runs
>     under bash. Under dash it does not start every test, as its "&>"
>     removes the namespace of a test before the test runs.
>   - Oliver's script from the review [1] shows the three problems without
>     the fix and passes with it.
>   - On the kernel with the fix and with lockdep, PROVE_RCU, KASAN and
>     UBSAN, no selftest fails and the kernel log stays clean. The new
>     test takes 35 to 51 seconds there, which can be more than the
>     default time limit of 45 seconds of the selftest runner, so patch 2
>     gives each test of the directory 180 seconds.
>   - The code of vxcan.c is unchanged since v2, so the runs of v2 on
>     released kernels stand: with only vxcan.ko rebuilt on the mainline
>     builds from kernel.ubuntu.com, all three problems show as released
>     and none with the fix (7.4 and 7.3.11 with patch 1; 6.18.70,
>     6.12.123, 6.6.166 and 6.1.196 with the variant for <= 6.19).
> 
> The fix has not run in the original setup with real CAN interfaces yet.
> That setup runs a distribution kernel and now avoids the problem by
> creating each vxcan pair with the same interface index on both ends;
> this runs on two machines.
> 
> Checks: vxcan.o builds without a warning with W=1 under allmodconfig and
> allyesconfig, and with sparse. checkpatch --strict reports a Reported-by
> without a link on patch 1 (the report is not public) and asks whether
> MAINTAINERS needs an update for the new files of patch 2 (the CAN entry
> already covers the directory).
> 
> v3 => v4, as Oliver asked:
>   - All patches: shorter AI notes.
>   - Patch 2: shorter description, no change in the files.
>   - Patch 3: reduced to CGW_FLAGS_CAN_IIF_TX_OK and the comment in
>     vxcan_xmit(). The sentence on CGW_LIM_HOPS and the change in
>     include/net/can.h are dropped. New subject.
> 
> v2 => v3:
>   - Patch 1: shorter description, no change in the code.
>   - Patch 2: skipped as a whole when it is not in the network namespace
>     of init, as under "run_kselftest.sh -n". The check for returned
>     frames has a control for the echo, and a new check guards the can_iif
>     that stays as it is in one namespace. The helper uses typed netlink
>     structures and checks the answers. A settings file sets the time
>     limit of the directory to 180 seconds. The remarks of sashiko-bot on
>     v2 and of netdev-bot on v1 and v2 are addressed.
>   - Patch 3 is new. Besides the flag and can_iif it documents the first
>     hop rule of CGW_LIM_HOPS and updates a comment in vxcan_xmit().
> 
> v1 => v2:
>   - Patch 1 is Oliver's version: the hop counter is reset only when the
>     namespace changes, and the peer's namespace and index are read with
>     dev_net_rcu() and READ_ONCE().
>   - Patch 2: the six remarks of Sashiko are addressed, and two checks
>     are new: the hop limit in one namespace, as Oliver suggested, and
>     the fresh hop counter in another namespace.
>   - New subjects, based on the net tree.
> 
> v3: https://lore.kernel.org/linux-can/20261225212533.1586186-1-benjamin.aregger@kognetwork.ch/
> v2: https://lore.kernel.org/linux-can/20261224205231.1118914-1-benjamin.aregger@kognetwork.ch/
> v1: https://lore.kernel.org/linux-can/20261223182614.3041744-1-benjamin.aregger@kognetwork.ch/
> 
> About the AI assistance: the problem was found by people. I first ran
> into the missing frames about a month ago. Now a colleague saw them
> again on a running system, and together we narrowed it down to the
> interface indexes. From there I used Claude Code (models Claude Fable
> 5.2 and Claude Opus 5.6) as a tool: to trace the code path, and to
> write the reproducer, the first fix, the selftest, the tests and most
> of these texts under my direction. The change in vxcan.c is Oliver's.
> Other Claude models reviewed the patches and the texts. I reviewed the
> patches and the test results, I understand the change and I take
> responsibility for it.
> 
> [1] https://lore.kernel.org/linux-can/c589afaf-7ace-4055-b2c8-2dac4bc6bae7@hartkopp.net/
> 
> Benjamin Aregger (HESS AG) (3):
>    can: vxcan: set can_iif and reset the hop counter only across
>      namespaces
>    selftests: can: add a test for vxcan with can-gw
>    can: gw: document CGW_FLAGS_CAN_IIF_TX_OK
> 
>   drivers/net/can/vxcan.c                       |  16 +-
>   include/uapi/linux/can/gw.h                   |   8 +
>   tools/testing/selftests/net/can/.gitignore    |   1 +
>   tools/testing/selftests/net/can/Makefile      |   1 +
>   tools/testing/selftests/net/can/config        |   2 +
>   tools/testing/selftests/net/can/settings      |   1 +
>   .../testing/selftests/net/can/test_vxcan_gw.c | 375 ++++++++++++++++
>   .../selftests/net/can/test_vxcan_gw.sh        | 399 ++++++++++++++++++
>   8 files changed, 798 insertions(+), 5 deletions(-)
>   create mode 100644 tools/testing/selftests/net/can/settings
>   create mode 100644 tools/testing/selftests/net/can/test_vxcan_gw.c
>   create mode 100755 tools/testing/selftests/net/can/test_vxcan_gw.sh
> 
> 
> base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3


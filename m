Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.167
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798711695;
	b=mlt2sAAnO9ijtMzHM1ch4fmfqZCOMm2EN/ui+wkXr6kEoauPg8/6JhjdykocXeX8KQGN
	 cjQ9JxQGBo0LfhhmyYsnevtw1wlki0vDQInRDt6gLzcs6PdFt2JstK55lw3x+U7db+SdM
	 3EOAYAhC1ZpoF+ETUz5HaCNsrbW7q+9RobQS1P8KOyzmDYSK5Z7FWdRACtdDGS+Cez3EI
	 fBZadHZ5hNWsRKd+CvIb247EsYTdmod50rPBb9teVe24ox8Ao9Fvn13yN12wKOYTsTBoM
	 8Bo6G46jLL8Nlfrh7QC6omYCtayH08uzG6iQFRX67YcARdreD1/iwLCnD9iC9XrooEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798711695;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=2cVe19OpLazv64Q/WRyhYpgleQZW+xRcYmioqDmS7sw=;
	b=uvOVOPTqcUoz+eiebqKO0R1WaKfwtIW4+L+ODE8RmxyHRCHQASY90pp8rfoG5YfSyhEf
	 D7wMFO8Hbv+QJVuKPm7FHDhMa6jclmJ0TMizeZYvAPBSUXTiAy/DdVoGIvQlE1ZYrqIT4
	 dE1/Uqk7eCQs5o8IdITp72nl3SldGHf+3ld9jm7VtisvQsXHSAzg2Do27TsCpurcMH7F5
	 atOyzHPPP4zuDuyCkzIFfADiSsF+WWmwdjhB0wgfWZGDE8MGFYWPzHKBbTsvPdjrYco2C
	 3SU/StCzDuV8yDaNmeCRP9iQ/6ckdf2cTS87pXtStwru1GuF2EYeDwR4rMX48vDLPEw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=XJYPTTBu;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=MTOPKYil;
	arc=pass header.oldest-pass=0 smtp.remote-ip=81.169.146.167
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [81.169.146.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33027606A684;
	Thu, 31 Dec 2026 10:08:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33027606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=XJYPTTBu;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=MTOPKYil
ARC-Seal: i=1; a=rsa-sha256; t=1798711684; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=dJHV61RN5xVoIVYzeYCaDE3VDRUPq3Y3spQNs9XacKGr9SQJHT5j8+gjPAas1eRPlH
    MsqAWnMpkh/JK5XqSysHpfm8jLL8M0ZzycjEQu8Jh9PBqwkreTRqFl2hQHX3/eP0ihjl
    RBCsP1O9iy08qTKsjwGFMpvEi1b58t/VZySygHq9wbdJ1kMM9FrQs8YRhcvWg9Rc11ko
    3jURF4MhuY74kODZx0OxpwRxwTufgQK5OGonu0pxENzsFx6OkyMynZAqxVU4qSMuVtPh
    dRG5u3qeyEACVQMBK0F3n35X5Z6q9CVGdMOX06wBkmn1+ppm/KxAxiZP2jNwf4QqO4k0
    su5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1798711684;
    s=strato-dkim-0002; d=strato.com;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=2cVe19OpLazv64Q/WRyhYpgleQZW+xRcYmioqDmS7sw=;
    b=cgcsYGA37zzvXLzA7+sSVNOFQfzrAc29iwCUZyZiamG8QVxGZPFDtjoMz7IlEZr5xn
    pZ2BYOlS3Uyn6zQLqUNqTqYBHHxBvxw5XkFT7ZtbJX8n8d+bD+UUYK4bXdB6bDUAmf08
    RFpgUvyU+fO0EA50f2OlaaFgaKlZxzx1/vp66bhnCh4rz0o8BLmD5l95eFoj58R5jykG
    W2CpwGPij1RB92VH01mPStSxI3+8o066qi4E8peuAf2L9WsKL7FVwRf3wiYBzBVSrB5K
    alIrA2XZaot42XVGZbFztGmyFTNf7+VXNww8ii8dOExELtA4tkoXUOlJdI1hVVzpnwJE
    l9hA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1798711684;
    s=strato-dkim-0002; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=2cVe19OpLazv64Q/WRyhYpgleQZW+xRcYmioqDmS7sw=;
    b=XJYPTTBuKOi0Ia0G7SzF+znp5GFnfJ+OP96YaWneMc/lRat5UQB9jEI9FUPL9CgBra
    IQxNq3PDQh6S25dskOuTGAqid2AmmvOdZ4DsKXqngXzSiowdIstenHYZyfJR+HL9df9E
    WPO43J1AR9KYFFW6FoRZeRn4iEX8e2K5sZzSVppHJW5MnJtnsm5MSk7O1jPJlXq/Cg44
    D0QTuyBNp7/qhgnaMCaAHlaUGZqWZLAIwTpFxvF0Od30EiIAp3XDydQKza5T3CureLE2
    YhJg0Eqa/qOucW9CuiZwdFUkVnoTfdnHTX+sf9/cPXTQjVmI/ddP9qUIQsLjFEBobAlU
    AZ6w==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1798711684;
    s=strato-dkim-0003; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=2cVe19OpLazv64Q/WRyhYpgleQZW+xRcYmioqDmS7sw=;
    b=MTOPKYilWGDA7Ma3PFkFXa7xvhltQG7iarXrwBJjC58eBsFxA2tTQmid5gzXxXdfLt
    Yu1VB8YZ8N9saFqFPNCA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [IPV6:2a00:6020:4a38:6810::989]
    by smtp.strato.de (RZmta 55.6.9 AUTH)
    with ESMTPSA id K2124d2BVA84Xru
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Thu, 31 Dec 2026 11:08:04 +0100 (CET)
Message-ID: <386e7180-d4a5-4461-bf2e-9a613d49171a@hartkopp.net>
Date: Thu, 31 Dec 2026 11:07:59 +0100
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
Subject: Re: [PATCH can v5 0/3] can: vxcan: fix can-gw routing across network
 namespaces
To: "Benjamin Aregger (HESS AG)" <benjamin.aregger@kognetwork.ch>,
 Marc Kleine-Budde <mkl@pengutronix.de>, Vincent Mailhol <mailhol@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-can@vger.kernel.org,
 netdev@vger.kernel.org, linux-kselftest@vger.kernel.org
References: <20261228120629.2800847-1-benjamin.aregger@kognetwork.ch>
Content-Language: en-US
From: Oliver Hartkopp <socketcan@hartkopp.net>
In-Reply-To: <20261228120629.2800847-1-benjamin.aregger@kognetwork.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Benjamin,

thanks for the update and your patience! All my remarks are addressed and
the series looks good to me now.

For patch 2 and 3:

Acked-by: Oliver Hartkopp <socketcan@hartkopp.net>

Both Sashiko reviews of v5 have arrived. As expected, they contain nothing
that needs a change IMO.

The remarks rated 'Medium':

- Patch 1, loops across namespaces are not detected: This is intended, as
   each namespace starts with a new incoming interface and hop counter. 
It is
   described in the commit message and documented in patch 3. Creating such
   jobs requires CAP_NET_ADMIN in the initial user namespace.

- Patch 2, reloading can-gw may remove jobs in unnamed namespaces or jobs
   that are added between the check and the removal: This is acceptable 
for a
   system under test and documented in the script. Without the reload the
   check for returned frames would always be skipped in a normal run.

The remarks rated 'Low':

- The data race on peer->ifindex has no functional impact, as the frame is
   dropped in enqueue_to_backlog() when the peer is not running.

- Frames which are still in the backlog while the peer is moved to another
   namespace: This only affects the few frames that are in flight at this
   moment. Moving an interface sets it down anyway, so nobody can rely on
   these frames.

- The comments in vxcan_xmit() and include/net/can.h and the description of
   CGW_LIM_HOPS were left unchanged on purpose, see my review of v3 and v4.

- The remaining remarks on the selftest only affect unusual test setups or
   aborted test runs.

So there is no need for a v6 from my side.

Thanks for your contribution and the good work on the tests!

Best regards,
Oliver

On 28.12.26 13:06, Benjamin Aregger (HESS AG) wrote:
> Hello,
> 
> this is v5 of my first kernel submission. It is AI assisted (details at
> the end), so please keep telling me what I get wrong in the process. I
> found the problem at work at HESS AG (Bellach, Switzerland), in a setup
> that bridges the CAN interfaces of a host into containers with vxcan
> pairs and can-gw jobs.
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
> The selftest changed in v5, so the tests were run again with it. All
> in QEMU/KVM on x86-64 with vcan and vxcan, without CAN hardware; all but
> the last on kernels built from the net tree (base commit below):
> 
>   - test_vxcan_gw.sh fails without the fix and with v1. With the fix it
>     passes with can_gw not loaded, loaded with 1 hop (it is then loaded
>     again with 2 and put back) and loaded with 2 or 6 hops, and 20 times
>     in a row with can_gw not loaded. With a job of somebody else in place
>     the module is left alone: the check for returned frames is skipped,
>     the others pass and the job is still there.
>   - The six existing net/can selftests pass on the kernels without the
>     fix, with v1 and with the fix, also with can_gw loaded with two hops
>     before them.
>   - Under "run_kselftest.sh -n" the six existing tests pass next to each
>     other and the new one is skipped. This holds when the runner runs
>     under bash. Under dash it does not start every test: its "&>" puts
>     the test in the background, and the runner removes the name of the
>     namespace, often before the test enters it.
>   - Oliver's script from the review [1] shows the three problems without
>     the fix and passes with it.
>   - When the vxcan pair cannot be created, the six checks of the new
>     test are skipped. When it exists but cannot be set up or gets no
>     carrier, they fail. An "ip" wrapper that refuses or leaves out these
>     commands was used for this.
>   - On the kernel with the fix and with lockdep, PROVE_RCU, KASAN and
>     UBSAN, no selftest fails and the kernel log stays clean. The new
>     test took 52 to 69 seconds there in this round and 35 to 51 in the
>     round of v3. That can be more than the default time limit of 45
>     seconds of the selftest runner, so patch 2 gives each test of the
>     directory 180 seconds.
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
> Both Sashiko reviews of v4 have arrived. Their remarks are answered in
> Oliver's mails on v3 and v4 or addressed by the changes of v5, except
> three new points, the first raised by both bots. v5 leaves these as
> they are:
> 
>   - Patch 1: a frame that is still in the backlog while the peer is moved
>     to another namespace is delivered there with the hop counter from
>     before the move, and with the old can_iif as before patch 1.
>   - Patch 2: the config fragment does not set CONFIG_MODULE_UNLOAD, which
>     the reload of can_gw needs.
>   - Patch 2: when "ip netns" does not work, a test that loaded can_gw
>     itself leaves it loaded with two hops.
> 
> v4 => v5, as Oliver asked:
>   - Patch 1: Acked-by and Tested-by from Oliver, no other change.
>   - Patch 2: a vxcan pair that exists but does not come up makes the test
>     fail instead of skipping it, a trap for HUP, INT and TERM, and a
>     corrected comment.
>   - Patch 3: only the documentation in gw.h is left, without the words
>     "without counting them".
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
> v4: https://lore.kernel.org/linux-can/20261226213526.238269-1-benjamin.aregger@kognetwork.ch/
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
>   drivers/net/can/vxcan.c                       |  12 +-
>   include/uapi/linux/can/gw.h                   |   8 +
>   tools/testing/selftests/net/can/.gitignore    |   1 +
>   tools/testing/selftests/net/can/Makefile      |   1 +
>   tools/testing/selftests/net/can/config        |   2 +
>   tools/testing/selftests/net/can/settings      |   1 +
>   .../testing/selftests/net/can/test_vxcan_gw.c | 375 ++++++++++++++++
>   .../selftests/net/can/test_vxcan_gw.sh        | 404 ++++++++++++++++++
>   8 files changed, 801 insertions(+), 3 deletions(-)
>   create mode 100644 tools/testing/selftests/net/can/settings
>   create mode 100644 tools/testing/selftests/net/can/test_vxcan_gw.c
>   create mode 100755 tools/testing/selftests/net/can/test_vxcan_gw.sh
> 
> 
> base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3


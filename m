Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798279831;
	b=wouNBAZVUhJsDVXwPZyTzQnmNWwDZ5DcRhCpFtxI0HWVnFvjFQMskZyOEvzUGaccrsDk
	 U+onKawDF8wburuV+JIvWFLnYxTz2oZm1aM96X8cQHEcoMfOLzxVmK8ItjXJFT3kBuFm8
	 8OlS+hVnHgYY+BxWw/7IVwL2C57gIiIY418MM2V5lVtnPmAA6SgNwMti7jbgpzM7kXQRc
	 kJzk7v7bEOeRwKC9KCj0wUO4AsJDY0SmpLn3cLcnvu+CnVH8wBcL4yfZS8Cp+iYnik04d
	 /18jJGJ5fYzlBAv8PRUatCXG5WY0pSo/5638IvYO19lYsJUW6dYl2CrZGnfQZTOv0gg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798279831;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Neg73xZC+b3vLhCbaZ0liVpzYtm07j4iFh73cMeCwhg=;
	b=I8uFx4BL+gy4rYAhJ05hfx0brjKjtfdj3SUCZVxh5EGl0prywcf1uvAQizxWSLNT8cmt
	 eaphWV75NpJ5Wp3iMiNoDyt5cjZiQPpY+7w2rDujCBTYK3TWqjD+L2/hgHRGHxDmalWif
	 t5z539Zc53mIYTnq8rl6U+/IPpkhNrGPcJjVtQFsKwM8D2YyW3+YH2uj+6BltMwvCVIYe
	 Hk2xvkEylDAeBariTcaI1ShqhbI2Rks72o/Jz3KNP2ZjSr4XFBV154lDATQHHVVGvWbra
	 t/50z86XyY7dObKI6ZuxYcTrzXWfiWUu3f4Xr4MG/LOWzk2HQBrc3DhHoLGZp9u4bdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=bsGBEwN8;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b="ss/8Zj/8";
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.51
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.51])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57E97606A31A;
	Sat, 26 Dec 2026 10:10:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57E97606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=bsGBEwN8;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=ss/8Zj/8
ARC-Seal: i=1; a=rsa-sha256; t=1798279826; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=ikEAY/MDA8ZRBBUzGqRjOnLqqxPiWO76H4QjRIO82NKWkXZBvwpE4HB7WDNd8MCBzI
    BVsn2JNFa8cOwsrWtvy8zmwuhut8cs++k2P5EctbE5doRniMjmPZZdkP5Z/ZxjADRHwx
    ELiJSMp7fkAZk+TQTo2KcplZGwDFMFaV6W/YHfiBibVgz9ADy0QnHTcWHqg5x4urfv2Y
    oUktGSV2keX/0gAvJoJVELmGrExJ5hN1w/+DIyAO88zwm65/rm5vDJ5EZCfVHINcNRVU
    OtzsiiKEcc8KVaPn9oEGFTI0s1kcj18aOzqRpu6/ouZ3uRxP79lWbYb+DTy+yQwFPy1I
    7TJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1798279826;
    s=strato-dkim-0002; d=strato.com;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=Neg73xZC+b3vLhCbaZ0liVpzYtm07j4iFh73cMeCwhg=;
    b=dEepq65bdtwMKDsJAp21ORmdMfuXAa2AHD/lCiwZe6xYDiIq7996/qF9fei4nJDNsc
    LYBwUd5pHIPeD3g0xLltSJvaP8nfek0w/LJe49PzbxoK5/LiuyWH063Y++evh6Pbl84F
    QSWCXXSDkt4AS9g8e7kce3IG7kxUyol8/r73sonaDVYvGgjJ9bQBRhWcQo1KSdbU5eTn
    4GRaT9KoosxEDY38ZJPP/vQqoraXIjzNi4xL/TWDXVASXcDECPUddHaIFA7djoADeCDv
    ZWsjHhx+UxYpnBsEyl6LOdUnWDsUv1wMMEo/ESeSgzH5yFUEr8f10AjoF0DADfMAHLmY
    B1uA==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1798279826;
    s=strato-dkim-0002; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=Neg73xZC+b3vLhCbaZ0liVpzYtm07j4iFh73cMeCwhg=;
    b=bsGBEwN8mEeTj2WM96SOY9ovWzHpaKbkk0SzdQMivRpfoJnbL2S2TBopVMZJc1C60B
    SzJC94aZy4SRAbqodrXQ73DtNmdIs4aq0tqYFxJQoO/7SuYMXTDy3lKBmv0SruNVDUAQ
    Pj1YOaYOMdbnHFFArwQdlRoSGAqMVytEyuaN8gGP+Aj1pqPkZaDZtW5gw+1ln8Lpghh+
    BkjOpbNY58+g6LLL59Fj6bWnsObQQfZsi47r6w1ANhQBNXRpaj4aqJnpxVZa7jUWVEse
    /Jl7+qtFTM63y++YIOurKXCwYD27s9LzF/AWXNnfSHnr+Lpv4DdjofKi8dkNLyrlMNIk
    psAw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1798279826;
    s=strato-dkim-0003; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=Neg73xZC+b3vLhCbaZ0liVpzYtm07j4iFh73cMeCwhg=;
    b=ss/8Zj/8aKulGT9TK3oEqspM0L7bcD1u9dayjt7L2+Tgf5qaOFZbAnRptty9hLi8UY
    IILyx1H59NCnNyJ0CMCg==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [IPV6:2a00:6020:4a38:6810::989]
    by smtp.strato.de (RZmta 55.6.9 AUTH)
    with ESMTPSA id K2124d2BQAAQF22
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 26 Dec 2026 11:10:26 +0100 (CET)
Message-ID: <c939aee9-b6d2-405a-acae-e37ef15e5807@hartkopp.net>
Date: Sat, 26 Dec 2026 11:10:19 +0100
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
Subject: Re: [PATCH can v3 0/3] can: vxcan: fix can-gw routing across network
 namespaces
To: "Benjamin Aregger (HESS AG)" <benjamin.aregger@kognetwork.ch>
Cc: Marc Kleine-Budde <mkl@pengutronix.de>,
 Vincent Mailhol <mailhol@kernel.org>,
 Luca Niederhauser <luca.niederhauser@joluna.ch>,
 linux-kernel@vger.kernel.org, linux-can@vger.kernel.org,
 netdev@vger.kernel.org, linux-kselftest@vger.kernel.org
References: <20261225212533.1586186-1-benjamin.aregger@kognetwork.ch>
Content-Language: en-US
From: Oliver Hartkopp <socketcan@hartkopp.net>
In-Reply-To: <20261225212533.1586186-1-benjamin.aregger@kognetwork.ch>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Benjamin,

thanks for the update! The code of patch 1 looks good to me now, and the
selftest covers the relevant cases. Some remarks for v4:

All patches: Please remove the sentences about "another AI assistant" from
the commit messages. The note about Claude Code is sufficient.

Patch 2: Please shorten the commit message here, too. What is tested, why
can-gw is reloaded and why the test is skipped with 'run_kselftest.sh -n' is
sufficient. The details are already documented in the script.

Patch 3: Please reduce this patch to the documentation of
CGW_FLAGS_CAN_IIF_TX_OK and the updated comment in vxcan_xmit():

- Please drop the addition to CGW_LIM_HOPS. This is existing behaviour which
   is not related to this fix, and the sentence is misleading as the hop
   counter starts afresh in each network namespace.

- Please drop the change in include/net/can.h. The description of the flag
   in gw.h already explains the incoming interface across namespaces.

Please update the subject and the commit message of patch 3 accordingly,
e.g.

   can: gw: document CGW_FLAGS_CAN_IIF_TX_OK

Best regards,
Oliver

On 25.12.26 22:25, Benjamin Aregger (HESS AG) wrote:
> Hello,
> 
> this is v3 of my first kernel submission. It is AI assisted (details at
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
> Patch 2 adds a selftest that fails without patch 1. It still loads
> can_gw again with two hops when it finds it with one. It can skip that
> one check instead if you prefer.
> 
> Patch 3 documents that the incoming interface, and with it the check
> that CGW_FLAGS_CAN_IIF_TX_OK turns off, is only valid within one network
> namespace, so routing loops across namespaces are not detected. In v2 I
> asked whether such a circle should be stopped. v3 documents it and does
> not stop it. Tell me if you see that differently. The patch is not for
> stable and can go through can-next once patch 1 is there.
> 
> Tests, all in QEMU/KVM on x86-64 with vcan and vxcan, without CAN
> hardware; all but the last on kernels built from the net tree (base
> commit below):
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
>     gives the directory 180 seconds.
>   - vxcan.c is unchanged since v2, so the runs of v2 on released kernels
>     stand: with only vxcan.ko rebuilt on the mainline builds from
>     kernel.ubuntu.com, all three problems show as released and none with
>     the fix (7.4 and 7.3.11 with patch 1; 6.18.70, 6.12.123, 6.6.166 and
>     6.1.196 with the variant for <= 6.19).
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
> The description of patch 1, the comment of patch 3 and the skip under
> "run_kselftest.sh -n" in patch 2 build on a draft made with another AI
> assistant. Other Claude models reviewed the patches and the texts. I
> reviewed the patches and the test results, I understand the change and
> I take responsibility for it.
> 
> [1] https://lore.kernel.org/linux-can/c589afaf-7ace-4055-b2c8-2dac4bc6bae7@hartkopp.net/
> 
> Benjamin Aregger (HESS AG) (3):
>    can: vxcan: set can_iif and reset the hop counter only across
>      namespaces
>    selftests: can: add a test for vxcan with can-gw
>    can: gw: document CGW_FLAGS_CAN_IIF_TX_OK and the scope of can_iif
> 
>   drivers/net/can/vxcan.c                       |  16 +-
>   include/net/can.h                             |   3 +-
>   include/uapi/linux/can/gw.h                   |  10 +
>   tools/testing/selftests/net/can/.gitignore    |   1 +
>   tools/testing/selftests/net/can/Makefile      |   1 +
>   tools/testing/selftests/net/can/config        |   2 +
>   tools/testing/selftests/net/can/settings      |   1 +
>   .../testing/selftests/net/can/test_vxcan_gw.c | 375 ++++++++++++++++
>   .../selftests/net/can/test_vxcan_gw.sh        | 399 ++++++++++++++++++
>   9 files changed, 802 insertions(+), 6 deletions(-)
>   create mode 100644 tools/testing/selftests/net/can/settings
>   create mode 100644 tools/testing/selftests/net/can/test_vxcan_gw.c
>   create mode 100755 tools/testing/selftests/net/can/test_vxcan_gw.sh
> 
> 
> base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3


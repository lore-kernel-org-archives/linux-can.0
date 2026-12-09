Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796850581;
	b=saQVd1KwQ8hSOvdsBQoDcDZSIQDAbIbO84CZyHrLuo2S47k1ufxLwclMBXQzWtBEjtOV
	 QC7iGs9pH6tyM+/0s5LR7NrYb4Rc+ISS7R3/eqXsH6JvLM7tT/bc405oe9z6A1CZSWKLu
	 RzDW4BR2JBs4Wlb25iTvCKdrIIlpRsgcYNXsqEvz5hBzD1TzbTsKLMJYWhnBvo/NHC0LE
	 RbQLNHrKSfV+G+xadlV7TAwy663RaGZnZcllgQa01O2VfB+jPOwL16mYnhiNRulj+tks3
	 wiPxhDFsmJwff+C3AJOoSGS9uRCGEFZLjWVc+ZVgDpxtj16veZud3EOlaKmCyKGJW6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850581;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=HYdqdhlB3Pi5hYZ70R3iDS+XjINzvMnIeSUvtfjoDQU=;
	b=3TxvZMN3Dx3seUL83iIF9Ob/0DzNoHYkU+ro4iuBljHwxEUHdIBg+pWSLQUSn+rPcKxG
	 ai1zI+OVitZuoa/uDhN2rOOU0BAE6UqTMD+Q5KR37w8VbMUQdJqqdM7EMu1kZdTud2GvT
	 aWe4eCHvQ/exNG+/MutSxm6gX6mSOn1GJHWSmRDSieUX1T/vtaLR0YUdZXxYimQw2UQ7k
	 Vz0wwNPGhLkApaDENFkpNCPruliIz3nkRWmcSSLtlCm7wdvoXhv/AuK5933mlqh+HeJNT
	 9ZzipDMEpMQv4TbL7Ih2uUAkLMVS2/0RfvIMhGtF4PcQ0BVohV5Xen/3EtW1MpIpZzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=ZmGBGmX5;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=VOMcEyw4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=85.215.255.50
Received: from mo4-p01-ob.smtp.rzone.de (mo4-p01-ob.smtp.rzone.de [85.215.255.50])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C3B8606A31A;
	Wed,  9 Dec 2026 21:09:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C3B8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=ZmGBGmX5;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=VOMcEyw4
ARC-Seal: i=1; a=rsa-sha256; t=1796850558; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=bQrEkd00N82uBOBUlMGe9reoQ9twZxby2VZYpoY26ywi1AD0k0atDENqgulT0rOSy2
    UKgrEDdlJ3wx0ObLoF5dcBoMparpBoqCOS8SmX63rDGoeTJlJxCcoc9BgKBeY8zq+prv
    NnAlznkNLmj0YojCX5U+o9RGN9gFDJ4CkDQnMj0foqjpcrjP4Nn11E6jpF5Vo69dZERe
    IBqon2XFaZn983zFk/RCI27TS0shBtVr5WVFZDst1dM5wCB8mp+GOFrT9X+4oQ2GasHH
    hR7yzt5VuxSBmqP4EtL1bGqHcKnbqcoUWmn6d4S5qUdkLJ5t/y+iFY6Qrq/WpYWx7q6Q
    a3Cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1796850558;
    s=strato-dkim-0002; d=strato.com;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=HYdqdhlB3Pi5hYZ70R3iDS+XjINzvMnIeSUvtfjoDQU=;
    b=r9llDBMrBkwPEf6K5ZbyiVYBB9NSFkAIwEnj/LEqQuVk127RAfZ3tp3CxTP4S9vWwh
    KKzUZTf3j8WZPN7NBEvKEjCWTy7IX05pJWypvHSOpWboEVTgzGpYZlczHLTuicPqLTox
    qZARQemLnvsulr2q3+hqISw58+31CxFpFBo9Fag8zXkvUcJLp4MjNaasHBZ2f8fC0NHH
    3jXZh1XpNIL66DkfLE1ZmQa0/i6lPspmJvIvwQQEIKiSJHkyCj10i8boJHtve6uKCfvV
    R1Bb7tj+6P4v5dZM2wNnj6XlNMfbZQPCkud2kKR3XQJsedPSVO/zT3b4cNBsqWV7BH3Q
    dLzw==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo01
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1796850558;
    s=strato-dkim-0002; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=HYdqdhlB3Pi5hYZ70R3iDS+XjINzvMnIeSUvtfjoDQU=;
    b=ZmGBGmX5mBl2BrgzcvFP1C1rfcgTDdxBn3TyssEesukWE1XnGs9YzSiaf7fndqGUsR
    4tTHXX/RCxCuO+lsFmTWDE2esvE8yrao9/YUhsLzGViuWQwWqLUKC8PYyfeCAYnxMaMv
    iTH/sCGyWia5y+OwF2D1lB+57oLoUGKw1aRDL7ozpYGX6Fr+FMISiLYnSlkC7g282VhE
    JhZRKlpFzA5fngT0T8dUl+HHFoT4Ng+GanqQuWeHuVsyPZIsYCXl9k+vYDXOPQWSalUV
    r36jPmVWxAs+J1QjeVLOsr22iisuFsb7ueY5I5mJwCyDDvNfeCKlRagYcSarvGHz0PP0
    EOfA==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1796850558;
    s=strato-dkim-0003; d=hartkopp.net;
    h=In-Reply-To:From:References:Cc:To:Subject:Date:Message-ID:Cc:Date:
    From:Subject:Sender;
    bh=HYdqdhlB3Pi5hYZ70R3iDS+XjINzvMnIeSUvtfjoDQU=;
    b=VOMcEyw49ya30i3f+Ybd1tg73kT+XG0uMCB6Ii6ZCVYU5Xj+zXWuJYAniIrPizLLTj
    vJmavy8obzlwmq8hNUCQ==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [IPV6:2a00:6020:4a38:6810::989]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2B9L9I797
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Wed, 9 Dec 2026 22:09:18 +0100 (CET)
Message-ID: <d6fd5e9c-69b9-42b9-a792-14d335e8ffb0@hartkopp.net>
Date: Wed, 9 Dec 2026 22:09:12 +0100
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
Subject: Re: [PATCH net-next 0/33] pull-request: can-next 2026-12-08
To: Marc Kleine-Budde <mkl@pengutronix.de>, netdev@vger.kernel.org
Cc: davem@davemloft.net, kuba@kernel.org, linux-can@vger.kernel.org,
 mailhol@kernel.org, kernel@pengutronix.de
References: <20261208203310.3507667-1-mkl@pengutronix.de>
Content-Language: en-US
From: Oliver Hartkopp <socketcan@hartkopp.net>
In-Reply-To: <20261208203310.3507667-1-mkl@pengutronix.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

Hi Marc,

On 08.12.26 21:30, Marc Kleine-Budde wrote:
> Hello netdev-team,
> 
> this is a pull request of 33 patches for net-next/main.
> 
> The first 9 patches are by Oleksij Rempel and add self tests for the
> CAN J1939 protocol.
> 
> The remaining 24 patches are by Oliver Hartkopp, target the CAN ISO_TP
> protocol, and bring memcg accounting, fixes and cleanups.
> 
> regards,
> Marc
> 
> The following changes since commit 32f501970f1d0449b2f30e037de77afc8adc0689:
> 
>    Merge branch 'net-ethernet-ti-am65-cpts-add-ptp_sys_offset_precise-support' (2026-12-08 15:18:11 +0100)
> 
> are available in the Git repository at:
> 
>    git://git.kernel.org/pub/scm/linux/kernel/git/mkl/linux-can-next.git tags/linux-can-next-for-7.5-20261208
> 
> for you to fetch changes up to e5d157c90c0cf35c4414c4bfb689a28e6a4e2926:
> 
>    Merge patch series "can: memcg accounting, CAN_ISOTP fixes and cleanups" (2026-12-08 21:28:34 +0100)
> 
> ----------------------------------------------------------------
> linux-can-next-for-7.5-20261208
> 
> ----------------------------------------------------------------
> Marc Kleine-Budde (2):
>        Merge patch series "selftests: can: add J1939 socket and transport tests"
>        Merge patch series "can: memcg accounting, CAN_ISOTP fixes and cleanups"
> 
> Oleksij Rempel (9):
>        selftests: can: install net/lib.sh with the CAN tests
>        selftests: can: add J1939 test helper header and library
>        selftests: can: add J1939 base functional tests
>        selftests: can: add J1939 socket option and metadata tests
>        selftests: can: add J1939 addressing and concurrency tests
>        selftests: can: add J1939 wire-format tests against CAN_RAW
>        selftests: can: add J1939 TP/ETP multi-frame tests against CAN_RAW
>        selftests: can: cover J1939 transport abort and timeout paths
>        selftests: can: check SO_J1939_PROMISC receive effect
> 
> Oliver Hartkopp (24):
>        can: raw: read socket options under conf_lock in raw_getsockopt()
>        can: isotp: read socket options under conf_lock in isotp_getsockopt()
>        can: enable memcg accounting for user triggered allocations
>        can: isotp: do not send FC.OVFLW in listen mode
>        can: isotp: check the CAN_ISOTP_OPTS values before applying them
>        can: isotp: add the frame transmission time to the CF broadcast gap
>        can: isotp: limit the frame transmission time to the N_As/N_Ar timeout
>        can: isotp: add N_As timeout monitoring for SF/FF/CF
>        can: isotp: add N_Ar timeout monitoring for FC
>        can: isotp: check the CAN FD tx_flags in CAN_ISOTP_LL_OPTS
>        can: isotp: reject reserved STmin values in CAN_ISOTP_RECV_FC
>        can: isotp: ignore CAN_ISOTP_CHK_PAD_DATA without CAN_ISOTP_RX_PADDING
>        can: isotp: drop frames without N_PCI
>        can: isotp: drop FF frames with invalid length extension
>        can: isotp: check the minimum FF_DL
>        can: isotp: check the data length of the last CF
>        can: isotp: drop inline keyword, let the compiler decide
>        can: isotp: rename rx_lock as it has become state machine lock
>        can: isotp: introduce isotp_invalid_canid() to verify proper CAN-IDs
>        can: isotp: rename variable for the required content length
>        can: isotp: rename checkpad functions returning bool values
>        can: isotp: change return type of functions to void
>        can: isotp: rename pointer in isotp_rcv() prototype
>        can: isotp: introduce CAN_ISOTP_MIN_TX_DL

The CAN_ISOTP patches 14, 15, 21, 22, 24 and 25 of this pull request got
Fixes tags after my Signed-off-by, which are not part of the v8 patches
posted on linux-can:

https://lore.kernel.org/linux-can/20261208-getsockopt-memcg-isotp-v8-0-9048c0f3919d@hartkopp.net/

   14 can: isotp: check the CAN_ISOTP_OPTS values before applying them
   15 can: isotp: add the frame transmission time to the CF broadcast gap
   21 can: isotp: ignore CAN_ISOTP_CHK_PAD_DATA without CAN_ISOTP_RX_PADDING
   22 can: isotp: drop frames without N_PCI
   24 can: isotp: check the minimum FF_DL
   25 can: isotp: check the data length of the last CF

These patches are cleanups and improvements towards ISO 15765-2
compliance. They only change the handling of invalid flag combinations
and of frames that do not comply with ISO 15765-2, or they add timing
details. The behaviour of correctly configured CAN_ISOTP sockets, which
has been working in real-world applications for years, is not affected.

So there is no need to backport these patches. As stable updates
should not change the behaviour of working setups, the new option
checks and timing details belong to the next release only.

The commit messages of the patches 14, 15, 21, 24 and 25 explicitly
state this, so the Fixes tags contradict the text. This is exactly what
the Sashiko review of this pull request now complains about:

https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261208203310.3507667-1-mkl%40pengutronix.de

Can you please remove the Fixes tags from these six patches? Patch 13
("can: isotp: do not send FC.OVFLW in listen mode") is the only one of
the series with a Fixes tag.

Many thanks,
Oliver

> 
>   Documentation/networking/iso15765-2.rst            |  37 +-
>   MAINTAINERS                                        |   1 +
>   include/uapi/linux/can/isotp.h                     |  23 +-
>   net/can/af_can.c                                   |  12 +-
>   net/can/bcm.c                                      |  10 +-
>   net/can/isotp.c                                    | 486 ++++++-----
>   net/can/j1939/main.c                               |   2 +-
>   net/can/j1939/socket.c                             |  12 +-
>   net/can/raw.c                                      |  78 +-
>   tools/testing/selftests/net/can/.gitignore         |   6 +
>   tools/testing/selftests/net/can/Makefile           |  26 +-
>   tools/testing/selftests/net/can/config             |   3 +
>   tools/testing/selftests/net/can/j1939_gw.c         | 130 +++
>   tools/testing/selftests/net/can/j1939_helpers.c    | 583 +++++++++++++
>   tools/testing/selftests/net/can/j1939_helpers.h    | 327 +++++++
>   tools/testing/selftests/net/can/j1939_lib.sh       | 171 ++++
>   tools/testing/selftests/net/can/j1939_tests.h      |  99 +++
>   tools/testing/selftests/net/can/test_j1939_addr.c  | 233 +++++
>   tools/testing/selftests/net/can/test_j1939_addr.sh |   4 +
>   tools/testing/selftests/net/can/test_j1939_base.c  | 241 ++++++
>   tools/testing/selftests/net/can/test_j1939_base.sh |   7 +
>   tools/testing/selftests/net/can/test_j1939_multi.c | 964 +++++++++++++++++++++
>   .../testing/selftests/net/can/test_j1939_multi.sh  |   4 +
>   tools/testing/selftests/net/can/test_j1939_opts.c  | 437 ++++++++++
>   tools/testing/selftests/net/can/test_j1939_opts.sh |   4 +
>   tools/testing/selftests/net/can/test_j1939_wire.c  | 202 +++++
>   tools/testing/selftests/net/can/test_j1939_wire.sh |   4 +
>   27 files changed, 3832 insertions(+), 274 deletions(-)
>   create mode 100644 tools/testing/selftests/net/can/j1939_gw.c
>   create mode 100644 tools/testing/selftests/net/can/j1939_helpers.c
>   create mode 100644 tools/testing/selftests/net/can/j1939_helpers.h
>   create mode 100644 tools/testing/selftests/net/can/j1939_lib.sh
>   create mode 100644 tools/testing/selftests/net/can/j1939_tests.h
>   create mode 100644 tools/testing/selftests/net/can/test_j1939_addr.c
>   create mode 100755 tools/testing/selftests/net/can/test_j1939_addr.sh
>   create mode 100644 tools/testing/selftests/net/can/test_j1939_base.c
>   create mode 100755 tools/testing/selftests/net/can/test_j1939_base.sh
>   create mode 100644 tools/testing/selftests/net/can/test_j1939_multi.c
>   create mode 100755 tools/testing/selftests/net/can/test_j1939_multi.sh
>   create mode 100644 tools/testing/selftests/net/can/test_j1939_opts.c
>   create mode 100755 tools/testing/selftests/net/can/test_j1939_opts.sh
>   create mode 100644 tools/testing/selftests/net/can/test_j1939_wire.c
>   create mode 100755 tools/testing/selftests/net/can/test_j1939_wire.sh


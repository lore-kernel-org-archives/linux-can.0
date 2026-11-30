Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796047072;
	b=YFFGUnmffStwzLhNc9PzJ5CMMiqJVUc5cnbCR/mDoSPq9MXRM5oExwL80j9nRn0+OI17
	 J1brZ6yS74utjIl8oMwn8sMLJHJrdkCPa8YUP9ozN7wXUnqBRmdU16SKV5/7gLVXLjCwU
	 CNxoKmU5vLlEQjgt7xnZWSabhdvxmidSzmtyaO6qkRbnGd0kubwFQBIDHyOLYrDFV7xd8
	 ur2gzIBlgtweArdWWOojVX5RXhKG0v9mqZrSlAvpYrgrZmdeFEEkcVMw7TQziqwKpkWv/
	 mDD//giRJaaROWUTz+CQ2VrUtb5rGcOVMjWL6XHMPyYkDcdv5ltATKfkyW59UpG5b+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047072;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=OoWW7DA6lkdH33QpH1zAQaDNWSTVm84irKVyjj/xqv4=;
	b=4oQiTaYqKej4kb/TZ866xzkFotHyjImuYl0fSdcAovMkVxWjRpS2XGrZ6UNOCJ+sz0Qs
	 BYYjR8bgN1Jx12HB/x2SmFzHWZECdigXc6aSt+eLYzi9zfAXuliEdAAAr4le6R12EPksU
	 FR0R+l0MmF6lq097VlvNqqihk49pOsMPMdeP67zpk8f3NpHrZkDoZYrOEuTgjlEjILQVr
	 KTLT/HiF2dOQnEqr7c6Z9Jh74R2DUrMw20oTtU3bNAFI7KNBGcBQzlXChyf3XIuhUoNua
	 Nx20MBHlg4e3HtsC6wT3yB/V6E2533rulZnqxQ/7Og7YA6hPSl3/xqQ/IUigQAfo/zA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=HpEMn35w;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8C94606A33F;
	Mon, 30 Nov 2026 13:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8C94606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=HpEMn35w
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::ac])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 6B5AC205BAC;
	Mon, 30 Nov 2026 14:57:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796047063;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=OoWW7DA6lkdH33QpH1zAQaDNWSTVm84irKVyjj/xqv4=;
	b=HpEMn35wYVfiVE+VZPqxlMUAlDLA7c7qfj8aYpkKs1iWsVb/0rt/IAY4Zi5cVi4Onoaw/C
	poMkc6xtDeIgawEdUkR/Zw10nw4YI7dWurzMeZ/k13sL1bKxFK62KRiXe6eRsdW+aRfbyX
	YHCvzj5LGHLnrIpQ/L8UvPOp1oDtcQ35BCO8rU+57e7wV7Y0SCWY3SoxS2Mkl5pPaF01d3
	OL5BrB1DqInTe4ZD9k1tFgPMl4fET0d0jWZSIxdTmsRmkZCYQvZXIidMtt4yaaP6KZrdkb
	faxyZc4ymUrD2Mmtbhx6B7o51c6+bv5pTRaYyH1HrxnTYklQv7+u4x8hqT3XzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796047063;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=OoWW7DA6lkdH33QpH1zAQaDNWSTVm84irKVyjj/xqv4=;
	b=O8JJfEuS6wvYeawIhiSVQrkbALu28F24qAxHIISXTDK93vOJy2T3PJrsMe4hq1B7B3TpPc
	f2kPLcLqu1mrlojwJC+NALLEsNKRCRtwUCy0H7ZC1OVLAdjmHjSVoo6h32NqoihPUqUVhp
	1RyyXhO1LzVbNGaryA2jNsG+gcMaKkxUB91T4N5/inbLgl3R0TuBTF9CBKNudovCMmEvu0
	jK5Y1lVTX6oOL6K7Bc8qkkl/Oyl6ZlprmvYcq/0tSZQYkHQkyYrOSvMFvt5o/RSr2IoVlQ
	pzKQqZzsg7jgEHK8frHxbPjFhxGrY65HHgQqqJohHaoLV8iTP5/6rnS7siOzBA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796047063; a=rsa-sha256;
	cv=none;
	b=Gev4MmlsdMP4ajozFnP5IJShBVwfKWvpkfztcQkKkOE1mQ5NDIb3Mc4VAJqEDXgL3lRtSz
	aHjqapEpxhjqRnm3SaS8QGzkQ2Vc4J7hU3mBqZxxJ/VQzCWtuLCN2EPbUX/LwwnELxo2wZ
	fPyCJzA6ohcKbLSRvGyGha4I1l2NYhpOfoZNYvYHft1HoHXVSBqZ3eKrKF7LZ60OlQv8t1
	F/faWvku0TWwUAXlDCT5KJBrbd2Hllsd2lUwI/OU10hf/8YNdRBCZYwlrmhksE12O1evzG
	e1F7R3gp5Sm+7BqLKPqu3JxfEteAyVUijg6/gRge6K8q2bxCbAIt4iWZUtvD7A==
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1058)
	id 53AB7380C90; Mon, 30 Nov 2026 14:57:43 +0100 (CET)
From: Oleksij Rempel <o.rempel@pengutronix.de>
Subject: [PATCH can-next v7 0/9] selftests: can: add J1939 socket and
 transport tests
Date: Mon, 30 Nov 2026 14:57:40 +0100
Message-Id: <20261130-j1939-selftests-v7-0-2491693ccb8d@pengutronix.de>
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIANSADWsC/2WOQQ7CIBREr9L8tShgg8WV9zBdUPhtMUobQFLT9
 O5SXLqczMybWSGgtxjgWq3gMdlgJ5fF5VCBHpUbkFiTNXDKBWO0Jg8mz5IEfPYRQwyE8V43ggr
 ZaAq5NXvs7VKId9DKEYdLhDY7nQpIOq+cHneiUQlf2Y0lcXop6/b+aEOc/KccSqJQftu8+dtOg
 lCipNGS1dQgituMbnhHPzm7HA1Cu23bFzPWmFHjAAAA
X-Change-ID: 20261104-j1939-selftests-12fc860698c0
To: Robin van der Gracht <robin@protonic.nl>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 Marc Kleine-Budde <mkl@pengutronix.de>, Shuah Khan <shuah@kernel.org>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Felix Maurer <fmaurer@redhat.com>, Vincent Mailhol <mailhol@kernel.org>, 
 =?utf-8?q?Alexander_H=C3=B6lzl?= <alexander.hoelzl@gmx.net>, 
 Chaosheng Qu <quchaosheng000406@163.com>, 
 Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>, 
 Oleksij Rempel <o.rempel@pengutronix.de>
X-Mailer: b4 0.14.2

net/can/j1939 has had no in-tree selftests. This series adds a kselftest
suite for the J1939 socket layer and the TP/ETP transport, run on vcan.
All test programs except test_j1939_base use a CAN_RAW socket as an
independent on-the-wire peer. By default the wrapper scripts put the peer
on a second vcan, and the CAN gateway routes frames between the two.

The timer checks are relaxed by default, for slow CI machines;
J1939_STRICT_TIMING selects tight bounds.

The tests in this series do not cover every path of the stack. They
cover the main paths of the socket layer and the TP/ETP transport.

This series changes no kernel code. To keep it at a manageable size, it
deliberately leaves out tests that would run into known bugs in the stack.
Where the tests work around such a bug, the patches say so.

I used Claude Code (mainly Claude Opus 5.5) to write most of the test
code, the commit messages, the Q&As and the changelogs, and to review
them. I have read, edited and run all of it myself, on vcan under QEMU.

v1: https://lore.kernel.org/all/20261014154435.3577983-1-o.rempel@pengutronix.de/
v2: https://lore.kernel.org/all/20261104-j1939-selftests-v2-0-cf797c83317b@pengutronix.de/
v3: https://lore.kernel.org/all/20261111-j1939-selftests-v3-0-5a80277ab363@pengutronix.de/
v4: https://lore.kernel.org/all/20261118-j1939-selftests-v4-0-756768d32ff2@pengutronix.de/
v5: https://lore.kernel.org/all/20261120-j1939-selftests-v5-0-fdf4c242a37e@pengutronix.de/
v6: https://lore.kernel.org/all/20261128-j1939-selftests-v6-0-a9dc9140dee6@pengutronix.de/

---
Oleksij Rempel (9):
      selftests: can: install net/lib.sh with the CAN tests
      selftests: can: add J1939 test helper header and library
      selftests: can: add J1939 base functional tests
      selftests: can: add J1939 socket option and metadata tests
      selftests: can: add J1939 addressing and concurrency tests
      selftests: can: add J1939 wire-format tests against CAN_RAW
      selftests: can: add J1939 TP/ETP multi-frame tests against CAN_RAW
      selftests: can: cover J1939 transport abort and timeout paths
      selftests: can: check SO_J1939_PROMISC receive effect

 tools/testing/selftests/net/can/.gitignore         |   6 +
 tools/testing/selftests/net/can/Makefile           |  24 +-
 tools/testing/selftests/net/can/config             |   3 +
 tools/testing/selftests/net/can/j1939_gw.c         | 128 +++
 tools/testing/selftests/net/can/j1939_helpers.c    | 593 +++++++++++++
 tools/testing/selftests/net/can/j1939_helpers.h    | 329 +++++++
 tools/testing/selftests/net/can/j1939_lib.sh       | 171 ++++
 tools/testing/selftests/net/can/j1939_tests.h      |  99 +++
 tools/testing/selftests/net/can/test_j1939_addr.c  | 233 +++++
 tools/testing/selftests/net/can/test_j1939_addr.sh |   4 +
 tools/testing/selftests/net/can/test_j1939_base.c  | 241 ++++++
 tools/testing/selftests/net/can/test_j1939_base.sh |   7 +
 tools/testing/selftests/net/can/test_j1939_multi.c | 964 +++++++++++++++++++++
 .../testing/selftests/net/can/test_j1939_multi.sh  |   4 +
 tools/testing/selftests/net/can/test_j1939_opts.c  | 442 ++++++++++
 tools/testing/selftests/net/can/test_j1939_opts.sh |   4 +
 tools/testing/selftests/net/can/test_j1939_wire.c  | 202 +++++
 tools/testing/selftests/net/can/test_j1939_wire.sh |   4 +
 18 files changed, 3456 insertions(+), 2 deletions(-)
---
base-commit: 6584acd42820478910a771efb28a355a707e9cb0
change-id: 20261104-j1939-selftests-12fc860698c0

Best regards,
-- 
Oleksij Rempel <o.rempel@pengutronix.de>


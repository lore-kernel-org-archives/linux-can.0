Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796047070;
	b=DyGJavJjqqHYS918yq9wM4p7/UfWwl8SPG1zfHtfqjwWIeMHFQ5xCYRy8fM5TWzuUJie
	 U0piWrIaWTeZziq+CMHgtx8hRyRmTzWRne28FvhppjeAl+GkNkoaFLR3P1ao/6QVXKk6H
	 JgoEXOOZySAE4T6U5q+1hhOrNG+ABDutTZ5r9V2pV4sX2EtfBwCmDATj3FMxuHPq+0WpX
	 J4fyZcGSY+419NepYrucxp2Z9x8a9hFBwy/ApRqtXTSuyNYXo6f2qkbck1Gej/LdKZrqV
	 lERmNL7LbeRqKgX97y8vtjgSqsj2BxI5djfFEIu6laoqVEBwpBe+Guo0pZijRNMqEDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796047070;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=VWez6h9TtjM3ZyvkK0oIXaL6wFSmFqiiXRx/huQc1AI=;
	b=CbCGBGunOLf1hVGutSPUJ72jA+eDUi6Gix+9wI9x1C1V4SA0kRapE13eLpHiOpRf26OG
	 qpUq1MfMLwe0ai0RcJaXSn6Gg12NVjYi938CjIaeIrCbqEJK32GkzzukSol6fbFHjVyc+
	 EmNCRGwpk9L9/LkAM50BAXe/wBNmIMjD7LifFY93Xz/mUtH9mXh5udcQ+UdYi6qxUXqZh
	 A75CmTw852Wf2rFnn8q+4bbv617wphgGWzUaaulHWhvv4WY/7Z+Q6JZ7coGxBZd4FU83h
	 rSzcXENThCCS2uUu5bypscrIBn1ug4spIJ0q/H3ispLyyQSA4kpySDDjnBkDPQGu9MA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ZtMEw8CP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9AE9606A682;
	Mon, 30 Nov 2026 13:57:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9AE9606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=ZtMEw8CP
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.4.pengutronix.de [10.17.1.12])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 6E722205BAD;
	Mon, 30 Nov 2026 14:57:43 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796047063;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VWez6h9TtjM3ZyvkK0oIXaL6wFSmFqiiXRx/huQc1AI=;
	b=ZtMEw8CP3bMqwXHQp7GisNY8+zKxjmq3hv2IZX63hHXGEBjO8QKV3FFF21WaPT8telbouB
	+0PykxflO38ZHSB8oQqdVkXITWIpBb5WAiMcsUu6Vu6BJbSHPUnEjN+wtsTYTPLr1Tetlt
	l0gonccmuiv8t/naRbLoHXhG0yzY9uaqTuePQrCuTawRV5LFzZcdPMy+5ag00Bo6kt5dxI
	CLBxzkMo1fDAXGqcL61LDzPiUy3TQOBC9i8FDZOjTcguUaI0y7qzYdP0Pvw7/8zVozgJ5o
	2ojwt57GDX4ae7AiLbsy/H3+3+jU8q5gqQifGbqxQFYQNOzGh5wKO5YTeeDhGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796047063;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=VWez6h9TtjM3ZyvkK0oIXaL6wFSmFqiiXRx/huQc1AI=;
	b=HBFOuo5kTo5DGMxB6V33ymjYSBSUoBZncF8lq4U3WOBCs3OFa7Jtp2ReiGMbBz+bsBCFGu
	0yep45ULNuA3OX0rcMZIyFCgvNQ7ECWUU7sfGnkmQ1yvMq4V/+DFvseEINM9DXV/J+LCpE
	EyayB52I5Gth2uhbEEk52Oj8W/dNCAAOUs3jg+Cx2ELzZRsdiBFQAXJxkHMUFY+KIRY3z0
	md/sVuzMfioYkGR3AkDrIaHgMhphJAJVsrR7daBJdoEYPuHksv2jbf1nrZxZ5RpgvT1UoD
	HtAXbBbssFWASGC5teNMfep1J6gcFRwSDxuK5FTk4CoN9gfbRoLx8SmbV8kASw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796047063; a=rsa-sha256;
	cv=none;
	b=JHN4SGf5cgHEdiOqmdDji3PlEknpZlDUd/mYcBFdS0aEiESGQEnDXgfS9ppkdQQ3wIkIHd
	WjvVeAmGZdvhoVN0K3URcOvGDVX8fsYPzwTpKjQupz2SfFbJS+6n/2mYEMJJTqA3i0tDFi
	s5nu5jmAe5duIP8w5q/D4yN/UeYAfNi5gVBt7mzrgA7PpdOkkXaIc2YUaIgoIichrKbDI+
	1bu3st+Hhnr6JROXiuaCZ6UTZvhHZukl8+BmgNy9z70p8FVTkO72BT6AI7F6Jivh8VwOK2
	v14NHfaEp0v28Wecxy4KLGOSNQgyxyZMpTSck0Symzlv1QACMak3G8a3NYyq0Q==
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1058)
	id 5609B380329; Mon, 30 Nov 2026 14:57:43 +0100 (CET)
From: Oleksij Rempel <o.rempel@pengutronix.de>
Date: Mon, 30 Nov 2026 14:57:41 +0100
Subject: [PATCH can-next v7 1/9] selftests: can: install net/lib.sh with
 the CAN tests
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
Message-Id: <20261130-j1939-selftests-v7-1-2491693ccb8d@pengutronix.de>
References: <20261130-j1939-selftests-v7-0-2491693ccb8d@pengutronix.de>
In-Reply-To: <20261130-j1939-selftests-v7-0-2491693ccb8d@pengutronix.de>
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

Add ../lib.sh and ../lib/sh/*.sh to TEST_INCLUDES. net/lib.sh sources
lib/sh/defer.sh. The install needs lib.sh and the lib/sh scripts.

test_raw_filter.sh sources ../lib.sh, but the Makefile does not install
lib.sh. A full selftest install works, because the net tests install
lib.sh. An install of only net/can does not work. The installed
test_raw_filter.sh cannot find lib.sh.

Found by installing the tests with "make TARGETS=net/can install". With
this change the installed test_raw_filter.sh runs.

Fixes: 77442ffa83e8 ("selftests: can: Import tst-filter from can-tests")
Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
Q: why is this fix part of a can-next series?
A: j1939_lib.sh, added later in this series, sources ../lib.sh as
well, so the J1939 tests need this install too.

Changes in v7:
- No changes.

Changes in v6:
- No changes.

Changes in v5:
- No changes.

Changes in v4:
- No changes.

Changes in v3:
- No changes.

Changes in v2:
- New in v2. An install of net/can on its own left out net/lib.sh
  (sashiko).
---
 tools/testing/selftests/net/can/Makefile | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tools/testing/selftests/net/can/Makefile b/tools/testing/selftests/net/can/Makefile
index 5b82e60a03e75ace2cae949ceeab09a497c96074..3adaa13dcbfa303c4be2bb6a9b5dbdac76d68260 100644
--- a/tools/testing/selftests/net/can/Makefile
+++ b/tools/testing/selftests/net/can/Makefile
@@ -6,6 +6,8 @@ CFLAGS += -Wall -Wl,--no-as-needed -O2 -g -I$(top_srcdir)/usr/include $(KHDR_INC
 
 TEST_PROGS := test_raw_filter.sh
 
+TEST_INCLUDES := ../lib.sh $(wildcard ../lib/sh/*.sh)
+
 TEST_GEN_FILES := test_raw_filter
 
 include ../../lib.mk

-- 
2.47.3


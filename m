Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796578777;
	b=KRSIw4A3ZtnTzhZ/J/Q04OH5RXIYoYTGKZOjQQJYCuLfWzMTagCTxbGMIsHd8jKkzWJY
	 4rX82fQ1Cfz+TYMtgF5xQ53IDIFXmSuEucMfH5afqJETbj9AeFgonni0jYJY5gdoVbZ9p
	 eyr9TzC1uP/W2yc3aL6NJeVhiWgLurjv5NIGFfedErYt2WjnXOPrLb+c5YuC4HIawkVCO
	 xz0VQLNBKhNluTksZzvWNmXVJUd042Oettiv5sVR2uQGdQt5Bgng9KveiB5vU1dSN92Ju
	 eZM7NAtPRRwW2ntQ8YuymLNvYk1dggRnEmj4zdXh7Yh2d5Ss7QpFR4Nwgs2b+ngpNkg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796578777;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7eKEkWSQjRjSb5lVgkmlQJkxiSRkqocnyu6W2Qux+Hg=;
	b=kijrQh1xgWrKI9pGPvWCZwVq5saOPKqn1Q4W4RnYTFIWqB5xYaW9zgi0NPqPA4YHR6NL
	 DMdkk7tSv7jk6B7wyEoIzLnKzdKp7CZ/dpFdsSWdyqvHgRoSCFhK846veMDGtztMGpYQI
	 F7wPF0pqmnArssCZUY5q+ZkGA9iY65VNGnVZxynfJHUX2QfQtqXwY4ZfOeESyyuqZ/fFx
	 ApHeJvgibL9eWaQiSpDFYMEfP/kI2q3VANYlWO/ejTTS13Ltu3gm2kxn3uk1XT/mNPhTA
	 KyHE9gRWu6zgyEiMZPfT6433WZrgVHeNUvk6evW7F9ENjyavCHiciNJK/MnXobX8QaA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=WN21HYvF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99748606A321;
	Sun,  6 Dec 2026 17:39:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99748606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=WN21HYvF
Received: from pengutronix.de (p20030102af17cb00de37061c349f40a6.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:de37:61c:349f:40a6])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 0B0D82017FA;
	Sun, 06 Dec 2026 18:39:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796578774;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7eKEkWSQjRjSb5lVgkmlQJkxiSRkqocnyu6W2Qux+Hg=;
	b=WN21HYvFRSMUy6Fr01t49EfZeKVZ4kOhblKYRBBupPfpHYJnj0+qqp6udLgoabaZWZkJkv
	WpV8tIbiWbiaAqn3CBnuIjJwzuW7nqJseQDnvj1petdGyUw6VZ+qHzeeynQQXt8dhkQHIl
	uSI2q9gH1+7+cjVkHY6IzHhp5oypCycH3PacWctN8RzjVzxosZY8hUl6l5bdbq5+kRVVQs
	b6qpxo3RT6qDcwFM0RD6aZF5heDsIlhU+F2l4joUEeTUHquYLDb1x7GP9zDfP4JpLvThYj
	MlvZLA0kJr477kfb6qLzjnnPtscepsfpKbJuTaHdSZPuxRhb7LRFvvP0XjeYPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796578774;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7eKEkWSQjRjSb5lVgkmlQJkxiSRkqocnyu6W2Qux+Hg=;
	b=DmflxBPZeAylwGZRAJs5Pqz5olwq0QZdB1/q8BR1QW5tzvuk1vSlV5JQkb2iBC7loEGZMi
	V+Cah+613SgtMwlEpjRbvTLFg5ies+gbOV62WDnexeesx+3erx9CqUZvvi4VKnlG8x5+FE
	Rm/8eKGI/cKJ3Kc5c3z8HWN0IH1TPxomGxl1YaKTQkmP96z60eyJG4XKB6ON5NzOH7PoAv
	oxeSNm6F69H6bZpPlRAw9YWsVsNX3PkWfZe0uOe5ElNpPRaPeoc7iSXimteeDVhrwq778v
	BnmMhgXGyIaFtPA/swx5urPUhozV6d/OaQ9nGadVToUMRLjmh315CprBeJ9Ftw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796578774; a=rsa-sha256;
	cv=none;
	b=KpjB4tUsAASVZCi3zS6f/QS9fFSc93DDZOOF3WBN2zsFMraM0ANRZa4lSzhga0KWgvuG5n
	JyklRAWYkBa87HD7T9dyXXcHsfVx2Ke8BMoFn3S6H9q0sp+kBZnvnXiuFCuveMSbEC8dfu
	9O5FrDJD7IiG1UzzUfdz9eadgBfr/H7EhMD/xjEs4KgpZxL6f5mEpqkvrpuE2iXjTdzja4
	/i9R67MVBTJuyZYvK2PAiEKTrRernENY9zi995C8rsP/bqNGQvwMFlJOne5/lZ9wtJpxII
	3ov1teFJEvjyzG89+yJuamN3YKLULUOQeJrbUUZh7QzzKfBy6FjHe4Ea6TBXzg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	kernel@pengutronix.de,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 01/24] selftests: can: install net/lib.sh with the CAN tests
Date: Sun,  6 Dec 2026 18:37:06 +0100
Message-ID: <20261206173931.2992820-2-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206173931.2992820-1-mkl@pengutronix.de>
References: <20261206173931.2992820-1-mkl@pengutronix.de>
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Oleksij Rempel <o.rempel@pengutronix.de>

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
Link: https://patch.msgid.link/20261130-j1939-selftests-v7-1-2491693ccb8d@pengutronix.de
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 tools/testing/selftests/net/can/Makefile | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/tools/testing/selftests/net/can/Makefile b/tools/testing/selftests/net/can/Makefile
index 5b82e60a03e7..3adaa13dcbfa 100644
--- a/tools/testing/selftests/net/can/Makefile
+++ b/tools/testing/selftests/net/can/Makefile
@@ -6,6 +6,8 @@ CFLAGS += -Wall -Wl,--no-as-needed -O2 -g -I$(top_srcdir)/usr/include $(KHDR_INC
 
 TEST_PROGS := test_raw_filter.sh
 
+TEST_INCLUDES := ../lib.sh $(wildcard ../lib/sh/*.sh)
+
 TEST_GEN_FILES := test_raw_filter
 
 include ../../lib.mk

base-commit: 76c4fde2458287eb92924f35fe7888e5fc427ed5
-- 
2.53.0


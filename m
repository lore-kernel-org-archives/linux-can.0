Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796670261;
	b=kF4xaEkAglAVTzxHYejUIIKxFE8uJIvL6xUJIiy3tEA1Eaht/pgIljIReaGPrliDsqnH
	 loCzhi1plySimDCJrXsseGmfC+h5IzADXFJC8bJXgC6LMtalMGnnSQcox7ObtFitKHPPn
	 bUux9kOiTZeXd9wRJsiVFslO/f5EULixD4O5puTBXC/cqTmdJNHe7ZTZ22BhnSQHhyPUJ
	 qbCbRyX6fs8snhK5Jb5HBTFgKI4Gqqx8B0VMarMQOHxgI6ajzK083To/jIv69PRZ9OdtQ
	 dtZYyFHe3dNEeiHD9i3S0+miLeYZ/DAGcmk5Iy9mIB5j8wTt4TiIAScZ5F57RED2KZw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670261;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HTmFZpdxS1YD+ZNwdK61tpkdXDNT8MicV+2nZWC7R2E=;
	b=Ln0AUN+993HoRcynHVcnA78r3vPGzhrlG18xwMQIVqHQmyMJ+pXn87ziXz730MUNfv8l
	 JpoRpGu0UwxUuk+upa/g8ivcEBDVRpYerLgv50iSdCyJ7enwM6XmavP11lCoZuhwghfUH
	 5rIvmhBo5CdJJO5mWF0f/vujtm7CNgqaV3DOIlKmxkUAnE39hP88p6+iK7oDkFq0f3TQ1
	 qfBSAGgrWtC+cJsi/kSXi/wqdu2Ztxzvc37eKUS7GYrCGfWgKGMgdp3uOshbjNud+2j/5
	 am9jKY5ReDtSEje6ci0cHKjwXakNzIlZN63Ia5U8+ezK+Hadus2Y1yvfJDr445BKR5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=btvTnVLQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42AE6606A330;
	Mon,  7 Dec 2026 19:04:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42AE6606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=btvTnVLQ
Received: from pengutronix.de (p20030102af17cb00e451786be06892e0.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:e451:786b:e068:92e0])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 64CB8205B81;
	Mon, 07 Dec 2026 20:04:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796670255;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HTmFZpdxS1YD+ZNwdK61tpkdXDNT8MicV+2nZWC7R2E=;
	b=btvTnVLQuwcZjwWzcPoqLeQ9B5ZyKBA6E/hth0Dwg3/NjIQfwy2QMmuEq1gUdABoL9Wlcx
	Qo4eu/HWbwUo2TK/ORXzRiKOTXmZs8ns6dHD955zO1UHix/t3aqw1NYIf1etUW10/dftNE
	PKRpfTNEqTcr61vwkziQmwbFfqIoIsC2KXWMvg+kXgDhZLoSQkEeLF46H/VPWpKp+yLL0k
	5Axsc0wzSRbJt2YnuaIoEznrl1M6JuvJFd2CpYyDvYezicj4LYK9g9PExCAYeDWktcs8q3
	xiaPCF1O35tGvVxbB9x1jIza6RNiM6KPPAAHgWsOCCfxTn+cb7Spnuxph6DXdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796670255;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HTmFZpdxS1YD+ZNwdK61tpkdXDNT8MicV+2nZWC7R2E=;
	b=UfOsVJppLkfxMzczwu/eo9qGgLWXScuPGP4qhEiiQ1iJkmu/RiNOH1H3Mf+OJL+X2JJcB6
	B/jywCIKXqa4XXMy6qg/N/JvliVYnaUk++TGcmhOO0+mbVI3SEyt6MDgJ2NEKjhT4WSaUd
	uhQZJ3FmrFVVKKKmpiWgnmOE7nmO8Gq+Yd8qxdC5aBfyYoE+gHqhXDFpzj3ZYeJXTwSyq/
	lJokxbTKrbV5hfAhcESVtuM63B9tY5lPwpQwhr2XzJ6UXi+E7c/XnUodRScBp342u3aQ5l
	YtFbKTxsgoF15XGQ8HO+ajoFdaKf3Uziuocpo9/6vZeRXHOohgx/MS46dB39MA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796670255; a=rsa-sha256;
	cv=none;
	b=GyhLc5kfSRnzUklp8tboYczN6+VPbsxXGiHsTIO+uw3NY/ducQqRyLpIcw8fMFlNny5BK+
	d0o9QTq8mY4dk4gKr7FN14IZrKOBnIqrECLxdZmZMoA7GO3vmjtUwBiSHgPMawJOyk0cF7
	vvTwEq3FiZ2CUd2FyPXpNycECcFUXcxqcp6Y4W696FpcaAuUe/L2sH5nmjAKaaLsJxygxF
	/vGH45tsEKkro8G2V7U02ZoP8qU4IR9KVwFcAg4y/wW+GIKrT+DmVqaSYnzKI6/a6Gw8fk
	yG3aNFObgWH2nqFm+sf0+8hY3goO4of8zC7KG7uL3CH1PI03YjMkpnTnbahUoQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	kernel@pengutronix.de,
	linux-kselftest@vger.kernel.org,
	fmaurer@redhat.com,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 1/9] selftests: can: install net/lib.sh with the CAN tests
Date: Mon,  7 Dec 2026 20:03:00 +0100
Message-ID: <20261207190408.3269333-2-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207190408.3269333-1-mkl@pengutronix.de>
References: <20261207190408.3269333-1-mkl@pengutronix.de>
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

base-commit: a16891a6c2f7d76bc491eacfe35e9e6408d7e4b5
-- 
2.53.0


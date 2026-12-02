Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796252948;
	b=M8PU4umxgvO7e0unHcwivlu0r/l1haTCr08vaP61bip1GRJbKUalaPn6FbxC0WWVJBys
	 91ANyeCovuL9C+kVwKVeJmJ4aGeEu3vaAWtOKMgjpqiLfrwHoCzTGDbDR9NC/chrQtjPa
	 EFTQnWm3uDyNkFfTAqPfCXVKfJ+DSZk6vPiiLJgcn8pDoafPToEnKGTAMu4aTdRm9HCRz
	 kSx3eEU9kecrhOBhCmP/Dh4XCbY762Vq5zFeDUYRVHmmk7+E8XrSOwUUmH05QEgYxBfrJ
	 hVueIyTsxkE8wvGBnXLW3/f4qrYv48kv85nraP/LxW+Qze0aNR3rdxIza99V0W7OjEw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796252948;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=T3S0jGU3bsc5UW8MZOqdnMxOHFPjiipTKYjt3im/Bs0=;
	b=ugKJpA7/dHHkUpveuIBW9s/KFO5Go4aAO0e3wexJqhQqHexpwtG2Kw+DUWgvkRmQeLGy
	 DmRiTRJmpiwKJO5DQxXQLzViQ6pmGA1kEXBed0yQZFS2VN1zXAKaM6YhGjMfo4hIzflkq
	 BQ5evZClhDKeCYfOkXHY3TwHNIxK1m4j/oClchirsUXF1reyHCxnoTcx3YOxfWaOi9RH5
	 bx+Qd2HERzfGf7eLY1nKCzPxOf2Ev5QkO69BBkhZ3z7IB72Y/zWI0i6c1YcfgT7NAjZfw
	 d9QBnmjZ8tlzX4r/iJpv4vK9tGll1IZ9uGQMTh7pOBBxXEbNYF+zcwgS2+X6zirE3eg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=PjrDqXNF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89899606A322;
	Wed,  2 Dec 2026 23:09:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89899606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=PjrDqXNF
Received: from pengutronix.de (unknown [IPv6:2a0e:1580:1000::2dff:fe0e:e982])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id BAF992020B9;
	Thu, 03 Dec 2026 00:09:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796252941;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=T3S0jGU3bsc5UW8MZOqdnMxOHFPjiipTKYjt3im/Bs0=;
	b=PjrDqXNFAzuSRrT1T2kMGYFv8gVpjZ0fcdiHD1aQ/Z/+48Mj0nU4Oz0z6TAFvXaepe+N3h
	bTB/lBqNiPHwR96Feh7lOYIKRoJmtMQgTd0vSEcbMr58AP5tu79J6M0cGabsks+OdXvVKf
	4pJR/rMT3HmF6KxTUiJXhWU/utArCzhBtA8Dauc/5q0KwDpZpGO8NURKOTYhWehVxOB0km
	dwf7vbc7ETmDv51XLVgmsu5Hz9PfxPGXj2q0NNr8Gy57L5slbQfm7mYPJj2PtvVk4tyENs
	xBotk3bPxcCHk9GeUTWa34FC4EDEdddHTXwix4+G2kXTaae5MH6Z0qmdIpyMyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796252941;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=T3S0jGU3bsc5UW8MZOqdnMxOHFPjiipTKYjt3im/Bs0=;
	b=PzV+n5ts/4hskSDXa7dNLhjX2vOMpLnpecGviH+BsxdAOf0Ze/BkQlsnSvCzyu3WFBxC3v
	9AudVjWkNhuDem7jr1mm3lWIFVmZr9v8djD87Z+FahlAL8/NtsJjYrEZmkJtYNKnWxVEAK
	qkgL+smPj9IGb6sSKM9ASGQLtAVZrsg30HDikfHUiu5MrfRcHLZZ5uKS3aMjjAA27i1aSu
	QpSxShzU8e7HVSwd9X5tUN6UBNriSUMRIvrosLOjcPshTB00OPEKA10ReFzcztb8YCf/oC
	1MzLSaU6Mc+SkHRJ3RtT6LXyR6+x68wj0KJW74zBSW49DJfQojbxs14mwR97aA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796252941; a=rsa-sha256;
	cv=none;
	b=fKiV0m1ltL5Yq4HhathFwTCRAMxvmiTyYy2Nuwg2yWIBLGEzUOKSCxGJKAk4iwwPKfHpT1
	KkI8tQAl2txBbjDbheNkBnq2FDuPTqjmdKm6QlQ2p7Sk4gNlnkxQKm3AhpjhsuiXCGaxPd
	9gkz6h49U1SuAT/2Zx5IsCOSRpExXua5S0GTA7Gzix3qAJEi5piyxmVUBmWnjZtx/G7A1l
	YFqvNRKXbWN5v5SW8fFMrMRREg9M/KZVsPhXEWv4k9d8LvpaohVsIJzkmASSNtuW4B1Efa
	1tYeGrXhGCdXZ/dYg+qNVaOlueEveG5bIkQalEj96GEhje9LLAiw9A8qW3Efqg==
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
Subject: [PATCH net-next 01/23] selftests: can: install net/lib.sh with the CAN tests
Date: Thu,  3 Dec 2026 00:04:26 +0100
Message-ID: <20261202230853.2665144-2-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202230853.2665144-1-mkl@pengutronix.de>
References: <20261202230853.2665144-1-mkl@pengutronix.de>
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

base-commit: c63b67b946fcd4efb24439f70ee081dfa485dc40
-- 
2.53.0


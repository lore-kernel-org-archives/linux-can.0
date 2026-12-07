Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796670038;
	b=AHzDxFBGFXJl6ImxjCd43M1ajYIKYaOrG0JTYcN7W6mb9XHmccPuZU3NEoJD9HXo3wFN
	 f5NnCd+oLZkqD38L03Z0jPTbHcW0f2qFabUkzNkyGYDGYxPIZtZGzgcDVGCOkEZm767fn
	 H8fxx59qy1FVYRTMRib0AA4IHN4Gf1dvBW5MmwmCcWVutEMQPh3yAhdNgPBE7T+PsTsaL
	 5pxbRrtH2M6sLDOmwrgwJJM9QKv/XlJRTSmhYbzHoXy9ln9t3t0dckcizMDTq/Ts/IgL2
	 Iz5UQxp1H7ebjIHS8iq6SxqTZw4X/6e4JhGQ9Snb8BlvmuOoOYdk0qawZdUKVHHmn7Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670038;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HTmFZpdxS1YD+ZNwdK61tpkdXDNT8MicV+2nZWC7R2E=;
	b=YYW2HSSQDldj7p//gHkvG1IsYQ27kVuARWBsCxvdOetuAuQHy3iLRs5zPs6vN9aKgRe0
	 spuHTh7fDGLIG1b/1GSI6YG+shwbLJ6LTHDkrJiOmUkWbYPZf1voeZGKykCN1Tl5TlhhG
	 yICYfQNK1JxTCpqmax9Y2Pcek8Dy+XhawK8QsVnGA5FV+4egQYWtbwssvrtNPLzzU+evu
	 bne+oo/OsiNw3wJtCxjp3jZWLKXFatAQsY+fKL0pZTwWCmyIY9vRYrxXHtzPCxbvJyTvv
	 JDnVpiKd+fPpKjrtvbxSnzcY/4YtWSHXVCjzxp0dAl08vWhCExviFpqtrHWlT2FNHFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Wj3WXSib;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E93E606A330;
	Mon,  7 Dec 2026 19:00:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E93E606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Wj3WXSib
Received: from pengutronix.de (p20030102af17cb00e451786be06892e0.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:e451:786b:e068:92e0])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 403AC205BD2;
	Mon, 07 Dec 2026 20:00:32 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796670032;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HTmFZpdxS1YD+ZNwdK61tpkdXDNT8MicV+2nZWC7R2E=;
	b=Wj3WXSibqqe/mgj40UO9oBk1jSgLsdU64vzB7+NzZpLVhyU8GI14sQfvjZV3cFKM3k/azf
	fu5vuinjJThz+YWjv93jHnzuVOH/x2Uq8PtOWVXj/xvyWbFeh1EAGDPoRT4j4VB5ST5i17
	Xy4j9WnUyivQ5odvHJXFfea/2Q7EJDFNE4bEMRguQCtsfv9Ny8T8YWOtKEgP19Uy+5Q62v
	VOK8IpNFajDYL62HfpSYJEZk3qgjaYqQ4a916V3MelLUTSK36W6lKhm1ErfpY5KXKi8f9W
	opEptbo0Enzog5mRDeXmfdw0smHoJz7Y1jSVMAArPIyMrlTFntlN5ckCLbrb0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796670032;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=HTmFZpdxS1YD+ZNwdK61tpkdXDNT8MicV+2nZWC7R2E=;
	b=CgwM6ASijw6Ewc3hpkK1Y09BzvUwO+bFx6TTYYrTBrw3m7xiXGKo+piLO6xujiAJeD4/rC
	5Ja1bwYN0PuyTAigPtZY/xMuz4FICQazNS+Sr3eWUjulVX294R1H+LZE5566mUvw6Cry/2
	xt27Yw2jpYHupVEANx1hvco9xSr0R/b+aMf9Mghwpp8VOZtsZ14YqU1pjXh1fGTifA6Nei
	Gej0PVx1QeZY6n8sYM1sG82UJAkO7bzty0B4WEtrPc92usFUxD+QZQXgtszTjSfWcLbf4M
	7Urq55bcmC/KJO6qQvh1FXVx1efGegZ99ZfusaXpopcIehocob8FtCP6xgpBnA==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796670032; a=rsa-sha256;
	cv=none;
	b=SAjk82J/RjT9HHmPflgCSCc3cG38JUXScLcUXJApvQW3VdWss49mKl5y2TT+EM5q/ZmVvD
	hE6QmMgy+TTlv0QzK1zxQ8b7SHHfedpzkZ/xvs7pc5b6CLHraQS/W/BxyxchtD5QwrpkrC
	nIrDaKxKBDA6/8sw+D9DHFMnyboG1J2Tmxwko/GFc7KGbtDJdDMI/i4LTI+Ju3VFAdhyou
	+usl1R1uowWOtfq0OQGmC16Z3hr6dtZv/ZkcxdxA9rE4Bln8HnuQhqaouAqxzLikJ0GrXK
	DmQ0gildC8nw1RmOKIU6tZRuwPWlh19CBoVPpUFuELM0vZTB98GtKcz2WLHy4g==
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
	linux-kselftest@vger.kernel.orgd,
	fmaurer@redhat.com,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 1/9] selftests: can: install net/lib.sh with the CAN tests
Date: Mon,  7 Dec 2026 19:58:45 +0100
Message-ID: <20261207190025.3268261-2-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207190025.3268261-1-mkl@pengutronix.de>
References: <20261207190025.3268261-1-mkl@pengutronix.de>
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


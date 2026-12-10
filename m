Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796895136;
	b=YCSXMV8REqx2O5Ad5i77N8K0aUw94vnaQHIb09V6MwwBEH8EFvwllGd0dIqnFyzS+DNU
	 iSdbQe92Y4IwCG0/dUa00dzC2bZi6bbHDebvdg/Xb6pyy5w8r7oU8yA0wfp15t7OC+RBS
	 plcQSqWq7+JR6veo2Nc8aNMrqNfqbdCWP0hcoDvJB9AUe3YvIOj6jpEbY3yy2mrEAjOCn
	 h2JpNT45t92cla2HszKOJHSyiaQvckFqEwKirY4A7R4Vk7+OeC1sCSFjF2yKKwDDfntjZ
	 wj5xOdcD+DLtMnysThEreRGKzH2ar51n/gLl2KyRhR+zLelH86s6SMKvw4HAsCo4HKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895136;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sI93GmlAJom1VfXdz+UgsRsC6Dk6NjekZQUkoReCGM4=;
	b=kKw+/kJv/m7Mwrg5oUu05Vsk516K2CkzhU3Tm/yUA13J8GidggdUEZVVdWXWe/ehW6oQ
	 8Z3rv1GU6MI9Od36q9CQ8NLitfYDR8D9fkig0TfpCHb3iK1HyqzYxVGTpvOUsZDEP2mL3
	 vJYQ7Vbj6j0FcY0a49z5+zFoR8msr8uD9FrMYC8I8O46Ud3qxVBDOkcxuxblbzrvKW18c
	 7rJVn1j1vMQpEPlj+HrEIn2+lZkjIvnHEZ5BUdSJ33BWgAJE8tFCfmePHcI3m3YHewuKX
	 M0ohH4E3LNG4hlXEmEUt0NVX43JZ0BbVWqxeeVRizQBLXhQ4A3i8e7198nZAzr5upUw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="H/c9+YIL";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D160D606A32E;
	Thu, 10 Dec 2026 09:32:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D160D606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=H/c9+YIL
Received: from pengutronix.de (p20030102af17cb009256b99205af552d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9256:b992:5af:552d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 72BE1200F45;
	Thu, 10 Dec 2026 10:32:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895133;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sI93GmlAJom1VfXdz+UgsRsC6Dk6NjekZQUkoReCGM4=;
	b=H/c9+YILU/InB81gQrjs4NfQW+iaIEuXIoAq5DcQS3NW29RNt1wIK1l/QGJWQANhav5+Kd
	GiYFCFyLdPNPpzbeOB82QN/ooqbfiG5YvFx83507yr0jwmRqDfXpLdsxFFR96kdKMO2bRP
	yk8o+KrxvkAgQyzRvnS2KOP9Dn+p7zWzUvzsTMmY8VPrzNrc8u2YhJzL+Uu8UY314HNwWk
	7VVS38964+hG+7q7vdgg8FccpkYxDzOPT0v5OPlPAUK5fLEvr0pk8kbtsKph5bQAXHy+yF
	czrZZepNSiBJ7VntNhBtvU84Mosge+DPzTx+kCn0wvh++d2fO0nA98hD/zikLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895133;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sI93GmlAJom1VfXdz+UgsRsC6Dk6NjekZQUkoReCGM4=;
	b=ZvCFWHvLv6pWtJLEzreK/TMjp2nLPrqQtX5ZlGEGQ4OOSR0QJMmzH9K4h6i8KlMoWp2O0U
	lC9v/R3mwh8yXiMARJW3wi9kfF+uVZJ+Fawn+2gH1+ZZHqC8hukdoJeDDGfSTKreEZvnuo
	kr92vPMLoZHSAS3GXPYpzHEcta0JwDKnnX8O8KAONtdCNMo1Nuik3FJx80+wNJMkdP+YCv
	uQ7fs1SsfMhGp46C/x2PxJfp86f8dRE3xDGhBkYfIuaaaaGCkxGhEBwRCx44SQKgvScfDR
	OluYjeg/GVWb2DyZ4sbnjeB8+ds7S+w3b58Z26sEpBhtMuFghAStxEbMY3O9rg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796895133; a=rsa-sha256;
	cv=none;
	b=ZvguO/jW+bNVoZuHGSkduAUu537iVdCw3oXFNyXQP9nucB0WaDNTeXCpB0KwBon7rfEesn
	7yY69bL4g3ctf+jCLfGkP1vzoEuKfYmQefiuGYbxtFW3oteqgLkkKLidOiMU1M7DASKWS6
	2UDBX1hWMPBYKnQMlNNb5t2fnkcd7Q7AfcBS6JKXTRMEWF0Vi9eIcTW7MOLWAUOzlGBb70
	DE4mGCStlQYNVafz4pUGwENo8E+X4TErLsPdmgdKvW7g6+JLxzi0DtlqGqaI+1ZogeUh/7
	8TwdUrhGYmjC4KFlVCnkBBZ/J9eNa3TeHFusrX1lQUOUIgI2g4ZrmIFbYpeN1g==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Oleksij Rempel <o.rempel@pengutronix.de>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 01/33] selftests: can: install net/lib.sh with the CAN tests
Date: Thu, 10 Dec 2026 10:27:33 +0100
Message-ID: <20261210093211.3771009-2-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261210093211.3771009-1-mkl@pengutronix.de>
References: <20261210093211.3771009-1-mkl@pengutronix.de>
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

base-commit: 32f501970f1d0449b2f30e037de77afc8adc0689
-- 
2.53.0


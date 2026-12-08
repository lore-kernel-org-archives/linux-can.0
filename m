Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796761999;
	b=E59uwZ2lJO/i/D+4bzG6gzgl19VWQv+gQ5v84ve6fbuDigSmHIsCFoOnwwRrdAmHvFLD
	 6m/RwT1lAyVSh0CgEpKZ6fnzoAa4etguh3c+Wp7LoOqa7UAviMZlQk4Uup1w90zsm+ZeD
	 UiGE/mB3nBO7wvvVJ/qM1fBZZnw0kz5yJwMor1BDOE7Srcssc4u56B953GaLJK1EdHsOn
	 vHbezi8RpeDPPPdsPBHMbN0rOtsfUBJqYVhg1X87oQMymrmhow8wrU6CS13nuPxH4ZfWr
	 cUDFcwitiFkYPAwa2SWAi9kiaRnK2cnxBKI9cUnJ768w+7i2kzrJjMOCVrix5wrQS2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796761999;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sI93GmlAJom1VfXdz+UgsRsC6Dk6NjekZQUkoReCGM4=;
	b=hJ05zThpA1HXP1j1z4uBNdzX5aY2dyzeNbLVFTIQBkBEvnynicv1ywYLSEdIbSRd80Dy
	 ZzbAfULd2G008gthCGHj/8uapYZyJ4xPmgieko6pCHUPcuQM4Dd9McauaenzEWfZq3dy4
	 v2YFCxnPGRNuYQNbRAyjZzaWTQlc8alzXnc5sz8DtBafbP124wyKu60U5ObvBn8s7LjF7
	 HF/rePFiNAKUL0R0AIBgR6qjnnEiAkjk/sNCkdJ9CrqchUUq63WDOJmxNMdPGswLba4Zw
	 dD1BNHEE4rTyXgn+B8RNxOINgggleTNixsg9Lhc+1Olwufu9dgG+GMqU7vnumoAV1sA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=FVeSAzz5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A955606A339;
	Tue,  8 Dec 2026 20:33:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A955606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=FVeSAzz5
Received: from pengutronix.de (p20030102af17cb00a0c5f6d9cd7f933d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:a0c5:f6d9:cd7f:933d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 43CD0200B7C;
	Tue, 08 Dec 2026 21:33:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796761993;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sI93GmlAJom1VfXdz+UgsRsC6Dk6NjekZQUkoReCGM4=;
	b=FVeSAzz5G/hpbC6xjWLCOE3a+/ucTictNZlVgPDIpzFnwZuPcNb7sejOG0xB2Y4ncfapch
	arUD/A7JcRlIWn5YNCLrvfoO91MpzmbSrWUoKFyvkD9tCIYkKg92z1quGMXQCwkBOHyZCe
	HYGxPBAOTrsgpFHJMwnOM73rarNIkIsS661A1cLCK/S+zObTc6n11XQY6UVQN+okbe5LQh
	n3S79X6+AFio7tAlhGU/ReAYZLbznNQ2x3zU1WB2XobfRXwlZZ9apum3KlHCBoKI5blQIZ
	y5Zup//yuFr0LiMcllk2bayJPJ58fkKCDyLLXzFRwPAztcMvUzlZTqP03rDqUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796761993;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=sI93GmlAJom1VfXdz+UgsRsC6Dk6NjekZQUkoReCGM4=;
	b=M6dJdJ3SwBGMKqKWIhDyR7fSOKmIoU6fgvnkv9H7RbZ+mNI3n6zMcwI9CT7uiIbcWG/m2G
	JES/1BOUVs6LBLa2XXT8KyScB1MX+2HGUET8RhFStt13ngbXb95ZRAwDQWRb26bcT7tl2g
	8dTYAau4cT3MoJGzoF8tckamHjoQ9rh7QRGErDzWNYuSqd2Q/NSOZgmjA+XzaBGaCBUZC5
	1sDvK2I8R49GkbccygZmjBWoLv8w71V7VYMisB17BiSGUkwEXU9UMZ/NxkioPG8DHCxfel
	FgWbVQpZv3X7MYtuz0dWW31tsGoqSlZGWTRaoDcjzaGqzd589VElFEQAipBUuQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796761993; a=rsa-sha256;
	cv=none;
	b=OqnpD9+ilt+saE7nKk388YpJdDZKOB+A0Z2guxU84/Ok0pg/5FbL9DWLTROpyLmgxQCt6u
	3EbKzFl6HThYxWxMKpcqRCilOxqCTA11QX5iBD0AUZ0R9M4x7nyrevlTIewkyC6kli3SVh
	L54/+cKI+8QxePoyn3imzWiH7KHDVMEwfKO793vNrEKZrSuSgvibGiaBJKqlia5gZrzHjD
	E91EfgDIB7tL0iyBxb7oOh3D37q2xewYmU40D1ucfTchbx7ZXn4jpIJ4QsB/tHJa0GBnKH
	yFoWOEiFCOxOqx6xgQkEKtXv+IuHT1rl/Ejs6B2o4PrdOFY7pVGPUciPp3X+mw==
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
Date: Tue,  8 Dec 2026 21:30:08 +0100
Message-ID: <20261208203310.3507667-2-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208203310.3507667-1-mkl@pengutronix.de>
References: <20261208203310.3507667-1-mkl@pengutronix.de>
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


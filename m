Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796895143;
	b=hea2y0w7pGhvtjAQ6w87Ar3Chg/1DKYTTcNs2HMUPG5pvGMn3MkFr02oI40rgttMaL3H
	 WPPuKRzIrOEGmSX9tS0f91o+yK/GeIm1HSpDvdBf4FO04tOJFVh7JUM8RJCT2iXvAxHkr
	 GzFofM8OMn/KEX/TqYQ2+u2RfXcwmEqdv3wXRvrKGepUKkBmGJzc7c+w8SIMjHZSKM4za
	 ltUOJrnSZh5nfeX+E8VKIpctbwb608eJN0pocjlvDPX2olFQaX8GLRImZiloK1d1x6bFl
	 DQn93e+lgWm9FsNpl0gZnHb5VUlIdrd6rl/rzdz4Ty+BBiLpTmA0MaQMYQMmXWLNh6Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895143;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C9Eg239EB6z8t6FdpiystC1EkWCeQqUIr58jykF0B4w=;
	b=d4sfnLF/KZnGopyLZSf1VVMTpZFjtE2+yaSZRJfNRCXmqQlGZtOcqmOY8Rohne8TttRy
	 V0YK+ubfxxXSKEXMzMQGyEAWwpNmpfXVVLobVgNhK/1iWhqTUhY4fk7NgmIYs5AeCpB/n
	 a+IFN4S6bx+IuqtrG4YGtlfr623ByGh0JXHJUtpFhedwaLlBkSJ0Z8LJ5ma1kA0O7+kSO
	 bfcreuNcO1hC2SFCsReVQja/3DgTZ4fpFawxn7p8ylkDrSLRoyTplVOVPCcZCqfeCaz0F
	 uNcGFaqADW7ZgTJBurK/yyFWmmhWCr6DZ18WWGJkEoUgFvGTUUfE0NWLKacMkpIiQFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=g3k9RjYE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5446760A2639;
	Thu, 10 Dec 2026 09:32:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5446760A2639
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=g3k9RjYE
Received: from pengutronix.de (p20030102af17cb009256b99205af552d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9256:b992:5af:552d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id BE8AD205C8D;
	Thu, 10 Dec 2026 10:32:18 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895138;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=C9Eg239EB6z8t6FdpiystC1EkWCeQqUIr58jykF0B4w=;
	b=g3k9RjYEdL15T0ipHaMavSBLtAroNa2rglyEmR5xUVNlw3PhJRmTXFrgfu2oPV6U56xiS/
	STS/kjwZ6HJLo2w2+zd4FoHckOlpH8fqDOyy8StOeoP7bky87L8xykdvKg2joLsHTnjnW0
	A5KP8SAHNzLK2+XsH99UgkASl5vN4cTugp1tLpNR9uC6FbMftSlrNL0BL/PJcPfBN2fTjq
	3RS36tNcfAIQq5HpXngUmFS4YzYafsF81LyO/MKAGFddB5TgQ+yfyvG7qmjJZs3XhsPPjF
	ctEH73Fy868fpyqNV6I03fXYqf8KAY/Rtrfbx03H+WLjbd6k3i26kTXx9J0pmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895138;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=C9Eg239EB6z8t6FdpiystC1EkWCeQqUIr58jykF0B4w=;
	b=HQfQKLqXoT/4puHM0FVe0EthsrgrWO0OhOBHqIx95s44he1+H86vhXuG3Oa2m0GqZbhJ9v
	n22+cWUuw012G0ugqwFxGCE9cM/+6cZIIGD+rlo+C9kB1WoybqxZ1vSOJKcRlqOqng4jA8
	e5lOH57F68LeFGFnB5G/pFM58j8NnzF5Fw8DBvB7g4qeHA5scEBpGj/3F3QLwWkE3O27tp
	pEYD6LisqJChGHEWxvv34CwR7HsU1cMTVePR+O7DYjZ30KP415szCeMUp6VRF1IL/4s+on
	hwGiixopX/hezf7R8sTCjCBfOQkfoXM369SQLUZ2wI1fjwxj8Z+/TSZJiaCNzA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796895138; a=rsa-sha256;
	cv=none;
	b=eF3xSAtMiGgmCmStkZpwv/JD3bUOeqzaGwy/3hdtS5EPVbrsoJ5kUePmgz7VXMavkYYJJS
	7X9LDqv2hpESoI/sj78gwntWFc3mmRtpMnDm7Q/zGAZrTmYxNj/52+FMP09eOx+NNAEbtx
	zp++ThMqF0QQVrB2//ytZGnq5yxD9zQ4ZSJQheyRxhAfhq0xgbUTbBVP/5mQUMf0qG6va0
	0xKovJ6ePXX3ztdAZJGwHJsvdYWWcHTVmzS67xiKcGMcTLqIfIwSWoN2xnb6GDEV+D4dYr
	RyJVRf0MnNX8JB+aS9oFIn9dAHJouiyvjsvzy4W7bGrrFC6jh8VUmJzMQ8fMHg==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 26/33] can: isotp: drop inline keyword, let the compiler decide
Date: Thu, 10 Dec 2026 10:27:58 +0100
Message-ID: <20261210093211.3771009-27-mkl@pengutronix.de>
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

From: Oliver Hartkopp <socketcan@hartkopp.net>

Modern kernel style avoids forcing inlining via the inline keyword on
static functions - the compiler heuristics decide better on their own.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
Link: https://patch.msgid.link/20261208-getsockopt-memcg-isotp-v8-17-9048c0f3919d@hartkopp.net
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 net/can/isotp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index 66331b65819a..e39793a7b853 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -249,7 +249,7 @@ static bool isotp_tx_gen_done(struct isotp_sock *so, u32 gen)
 	       READ_ONCE(so->tx_gen) != gen;
 }
 
-static inline struct isotp_sock *isotp_sk(const struct sock *sk)
+static struct isotp_sock *isotp_sk(const struct sock *sk)
 {
 	return (struct isotp_sock *)sk;
 }
-- 
2.53.0


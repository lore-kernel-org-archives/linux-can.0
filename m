Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.2
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798352108;
	b=ItflM0Ia9fCIcT6CAtbvggqXIwuiwAFllQRT34FxjOtyEzBMUzSDnb5a7oR0r/+Trtl3
	 uKIGYt9z8xoXcvwl80676oe7y9MIfaFgHdbIs4tRT3Al4Cl33Tq0GJgPnoapOFTfgvgOB
	 I3AhMpqPJNVlWQG6gDsgUBH9f6xhZfEolx680kh0mlbtXxkWapES8DF0sU9DxCsg9VVTs
	 HFeNKIuL/WFoK2737uSfToOEOn11SuywAzBf/O/3b/+2CVa3NQObTnhtSwA2m5wTI87O0
	 5rTvBDEHKEixFWDTCEvnZavyMJUONWVx6kxB9DCX/sbjWTAlyiRHKCyHawNCiE1xpFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798352108;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=QODzUKM+jhws/24/4FYBgJBbVdGJBjXZocm67tz8j2g=;
	b=yatWbn4d5EUG/20yAjJraMU2z2xZaMFVu9IjfQXpjUhvD7ZohNLcxHwty4xFKbZaUWiq
	 PmKjdeeSxfDlETttm+KNvnMqbW7lwhl4kvLvm4UHyp9BuIQb+eMJg+leYnGtQHkPVX985
	 Wo9+V6TRpLu5IWoIPmAXmdSwFLW2UGxybdekecNobGRsAmkNfEtPFjgRN+GwnPEAcDsTJ
	 LXMg44q6jRm+w34VzqYpC5ToNSmtT7tt5eicwLK6AWcgdUyh/p8KxPxguXktYAwUWCpfX
	 tdZp+bM+ub5anm2oHszKm9gZO7d7IwTkk6DxYG2fP5bcCYwAQ+IiJYYiF48sifWClYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iMVy2Myo;
	arc=none smtp.remote-ip=117.135.210.2
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDB78606A333;
	Sun, 27 Dec 2026 06:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDB78606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=iMVy2Myo
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=QODzUKM+jhws/24/4FYBgJBbVdGJBjXZocm67tz8j2g=;
	b=iMVy2MyoW7emCFKCqtvKJvxqw58J5k1pCZUAExnQ565iWjsSwJ2hyHzXdj1Q6J
	yWFrGg4v6oW3kqjOTAUSCinsBMNwMBOe9XwGmlGYlpXXrPpEOfPlKarE+1wJQLuB
	IRgDObZBytIYyFGEJWNamGyYvpP5puFooPVOserpAdGmQ=
From: Chaosheng Qu <quchaosheng000406@163.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: Max Staudt <max@enpas.org>, Vincent Mailhol <mailhol@kernel.org>, Oliver Hartkopp <socketcan@hartkopp.net>, linux-can@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH net-next v3 1/2] can: slcan: clear tty->disc_data when register_candev() fails
Date: Sun, 27 Dec 2026 14:13:48 +0800
Message-ID: <83507d7804243dd714624c00ab8cfd0e22072a9b.1798352028.git.quchaosheng000406@163.com>
In-Reply-To: <cover.1798352028.git.quchaosheng000406@163.com>
References: <cover.1798352028.git.quchaosheng000406@163.com>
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
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDX3xPBrDBrmd90Rg--.29951S2
X-Coremail-Antispam: 1Uf129KBjvdXoW7Xw1DJryDuw4fWFyrJFy3twb_yoWfWrg_W3
	4kZrZrWwnxKw1Ikw1I9F43ZFyIka1UXFs5XrnFqF98t34xJa15WFy0vrnxJ34DGrs0vF98
	Grnrtw40g347JjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7IU1FdyUUUUUU==
X-CM-SenderInfo: xtxfxtprvkv0bjqqikiqw6il2tof0z/xtbC5AJCt2swrMKeagAA3S

slcan_open() sets tty->disc_data before register_candev(). If registration
fails, free_candev() frees the net_device and the slcan structure, leaving
tty->disc_data dangling.

Keep the ldisc/netdev ordering and clear the pointer in the failure path
instead.

Assisted-by: LLM
Signed-off-by: Chaosheng Qu <quchaosheng000406@163.com>
---
 drivers/net/can/slcan/slcan-core.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/can/slcan/slcan-core.c b/drivers/net/can/slcan/slcan-core.c
index c9414faafe66..fa06b3d63bb1 100644
--- a/drivers/net/can/slcan/slcan-core.c
+++ b/drivers/net/can/slcan/slcan-core.c
@@ -853,6 +853,7 @@ static int slcan_open(struct tty_struct *tty)
 
 	err = register_candev(dev);
 	if (err) {
+		tty->disc_data = NULL;
 		free_candev(dev);
 		pr_err("can't register candev\n");
 		return err;
-- 
2.43.0



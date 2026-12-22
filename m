Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797972897;
	b=jggc77XJrJPzqbh4NXZXMb9jXefuwj99jk4OJ+SfUI50vqOy/U7gw2axJ0eU8BJtGlrS
	 8S2JLWOd29D6cv+tGZHowWZ9HkQ+WlY9FVaGV0yCbQwX6/SEFuQQMBe3jyGG65t2JlJsD
	 +hlYbIUZgNUQcfqE4w1XXiT3Msst/eIrkKLZIE7s9rghe/DKIeULwGMe9b52b+KUSZr0x
	 RoOXukYX9v61y/m7DUVZ0mgvTHNemt6X0FYpQyfv2tmKSAn3yCvnnC10uoFSBdY+cVAXj
	 a8Kjz1jyKpJIlZgUnZBJdvjmWyo9/1+m/RH5Pvuejb3MeO6ClpzS8KMtOqk5JBpRsJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972897;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=GjHGpa9P31Z59zYNdn/XLp1qb2673k85qDGsYNRu9Yk=;
	b=jGp/Ar0hK9e6AmhLz23MStkaDHWZ/ByEvacDJL23TR+fBgVj2Rym/hRV1/0SgPDY1i+z
	 bdJsS/PjyAUqoJXGBqDudpWb2j22izIPc8uRfLU4EMRZDnkn0lGtLVuG0D/LFtngGTCrs
	 YG/c3lZvwmf3QmWoOUg5dg4axDtw1d1PWEqUvI1ylrA5lg0Us6x0o6ciRu1DDJR99kYx/
	 6F82ugFjR4Ufu+PyhTL4Rl639H68Gyprvg7DncZcn0CYp44+W95nDvNoUzsc82UUXYS59
	 KF/+OT2T9RALytOoiPZoK3AMvyXmds8zuP/qCIGDP1pZu8C7R1GW6DE4rsmObwCxYkw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=E2MLk5zn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7DBF606A33D;
	Tue, 22 Dec 2026 20:54:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7DBF606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=E2MLk5zn
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.4.pengutronix.de [10.17.1.12])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 1BD6C205CB6;
	Tue, 22 Dec 2026 21:54:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797972891;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GjHGpa9P31Z59zYNdn/XLp1qb2673k85qDGsYNRu9Yk=;
	b=E2MLk5znh1Joe7A8YGFoytyHcI4w3I7vbKQRn9ThqJlT++p2PINYzoyYoS8/V2uPwbuFb1
	JTn9H20uz0LIDO+YcHaABwvCtFidhy3LhJOO01S6KRGlChvPFn8SUpf2wU/hdtaj4R8oBV
	f5PAbs6gJBh9V2fOhAj/pRqAfLqfo9acxRzkRrSniH51bX/GuZVS7k6STeBGL6DdmpUl/b
	aKxAMR23oRZ39RQGHfvrStFSfiH2fJyFRIi1jVU6aEa1/seZchw8iHFFLOgwitpCwRQsJ7
	qgZNFQZujiKhvBQA0K+kfoCvXcpkZAkWbjriZ68qTKXuwMPmI/zJRheOKYRf6w==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797972891; a=rsa-sha256;
	cv=none;
	b=ffkSMny7QBXgPxw8VOqpg3txmJBXIk8k+a9arzfXPglk7hD7UFN6PXbHQCzeK6EqHVWIWv
	xCKYp1LfGUNGEiR8DAbuPPJFWqErXfFtMpnMRM0EPW78r3uivRBMLqG7C24z8VHPLYPilo
	ovvpbTuWiPpzOb45JHpavnkb9I2r+xAY+TcqE7IaWiBWmFJ6ZevVhAiFROORJrYwN3X3v2
	Ciq9ySGduYGn02zucrgCvZMZzGb7IuyaqsKg0F2LFaJnSULshDtMnYNGUzY+LI5LlvM+VO
	y6WKhrTdqThRVrjw4mITaXVLmQixh93/ooFoCY7A3hB1TmEjPt0yqeaYDl9iyQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797972891;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GjHGpa9P31Z59zYNdn/XLp1qb2673k85qDGsYNRu9Yk=;
	b=Y5ZYmZgXXalkMVMMgEXF6YGWRrGoXsXOySUkNvOU3qKFIvWp5JSIXZLLzReqd0iWw6kHCG
	1g6omNPhKWN/0R+RFwf6Xymwg4MVpag/gOzT16Qyt3IqY1WkTABoJXQEuzzUWGYFLxhORx
	htQEEPqYMftQBjXWICjLG39SbStdH1cbowOCiVk7TDhfBRRwBsEwxMwOwgiX5FvJC8Sww+
	UA0867RPgIOVtwU++m+kQ8u+qkrR5lULv/O17IA22RIYAOnLQ07cAYQuAy4YdEq2I3lV2N
	wFcBXOqpu0Mjm8jFpwW68xR8TFbnD/k3OuBKBa+e+gCJMJXMiRVn9t9LvTWYOw==
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1058)
	id BC4D2382083; Tue, 22 Dec 2026 21:54:46 +0100 (CET)
From: Oleksij Rempel <o.rempel@pengutronix.de>
Date: Tue, 22 Dec 2026 21:54:53 +0100
Subject: [PATCH can-next v2 10/14] can: j1939: transport: honour the packet
 count of an ETP DPO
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
Message-Id: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-10-e3a5f622780f@pengutronix.de>
References: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de>
In-Reply-To: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 Robin van der Gracht <robin@protonic.nl>, Shuah Khan <shuah@kernel.org>
Cc: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>, 
 linux-can@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 kernel@pengutronix.de, Oleksij Rempel <o.rempel@pengutronix.de>
X-Mailer: b4 0.14.2

End the receive block after the packets that an ETP.CM_DPO announces,
when it announces fewer than the last ETP.CM_CTS allowed.

ISO 11783-3:2014, section 5.11.4.1, NOTE 4 allows such a DPO, and the
receiver has to accept the shorter block. j1939_xtp_rx_dpo_one() ignored
the count. The kernel then waited for the rest of the block while the
originator waited for the next CTS, and the session ended with an abort
after the T1 timeout.

Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
Changes in v2:
- Take the DPO under the session lock from patch 1 (sashiko).
- Patch 8 now checks the offset, so the block end stays above the
  received packets (sashiko).
---
 net/can/j1939/transport.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
index abf01db7a7da1fab91351ac1a75cd65d6337db00..4d4e964617d7bdbcbaa7d8f7b84ee168467dde5e 100644
--- a/net/can/j1939/transport.c
+++ b/net/can/j1939/transport.c
@@ -1992,6 +1992,16 @@ static void j1939_xtp_rx_dpo_one(struct j1939_session *session,
 	/* transmitted without problems */
 	session->pkt.dpo = dpo;
 	session->last_cmd = dat[0];
+
+	/* The originator may send fewer packets than the CTS allowed. The
+	 * DPO offset is one less than the next packet number in the CTS,
+	 * and the DPO count says how many packets follow. End the block
+	 * after them, so the next CTS is not held back by packets that
+	 * will not come (ISO 11783-3:2014, 5.11.4.1, NOTE 4).
+	 */
+	if (!session->transmission && dat[1] &&
+	    dpo + dat[1] < session->pkt.last)
+		session->pkt.last = dpo + dat[1];
 	j1939_tp_set_rxtimeout(session, 750);
 
 	if (!session->transmission)

-- 
2.47.3


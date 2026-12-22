Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797972894;
	b=0bSpRTvbCwb3xe9uR+TORu8v5QiiLEcD1KBbQNy2DN9Mzxkeu+QCsWT1qp4SMmGwWEra
	 O29XNIrJ7KadVXrmZt+O4gL5M6zSU8/Hpl2ibjZZO1u3YWYTXgC/H8b+FJMiOzn9MxCCN
	 sOapbqQXEWMb74/0zqRwTgzj+YoiC+c1oXq4umnRujiDht1Pi4bZ6CgnwUPBy99/jZTU9
	 RoRKqvK2/M0WXio5yXLD8YL114lL7Z3USX1bpQxq9cE1ZsLEO5+oCHTO2pWXQYAZ/tArB
	 EkdkgJY5eHZ6g9nbVFVbpnOiUvYeMGZsws0CkBegRzFr0AORWCyjK9giXgQkEPChwlA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972894;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=zE6Jx0w1v8FbmMSsfJJBRdJA9q41Qrl9UDtxd63Otpk=;
	b=nCRPP51B17NjdlZFamdwsx9N39LYIalWu/fQXxztZinQTDzHhtmYtxakzDq3+ld5gEmb
	 WqjrnNp+JvDmpFkVNDilnve1Q0IGaecaE4gNKFR5GTY1NBenuMAT/zyqr6gjd4/dxcvT5
	 Ao0k3ACl3nh7jV9x7G6WZcMQxB33CA8RebBTJIlZOPTIZ24FExbBhpQ75A5b4jWuB0fbq
	 RXX67tG/vLspvmwEI8LyYSUW5on5gCKrR1WPCC/40xdfb0LhREBK8iyHWhphCI3VfHrDT
	 yNtHgJNKZN1zqtSt+Tff7yNGmFysJvXSuKgOb2mVsJE5WNDYym0uVs4Y2wym9RtumdA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=YGLGOmbm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C5A8606A337;
	Tue, 22 Dec 2026 20:54:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C5A8606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=YGLGOmbm
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.4.pengutronix.de [10.17.1.12])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id CD8DF200D7B;
	Tue, 22 Dec 2026 21:54:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797972886;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zE6Jx0w1v8FbmMSsfJJBRdJA9q41Qrl9UDtxd63Otpk=;
	b=YGLGOmbmeh/lAyQkNO64IDkID0t9JAWtmmC14miWmW9Sihayv8nRp6F48jnFIDaQZ+8bJg
	TE04tYLm9veC9cUYp597hVmNDHQwhmED2HEmXm6MhbexynMX2vbLWZhtl+ZhcIPQ/NfvAz
	gKI8wtIrBMvjBHWxdB2b4TpYTXNkkHbeCBgauFIfg4rKDdksnPxXp9e5kB2wJrxtXpiOKK
	dt5u5D/EHMLVZlr3PHKXqKSKBUldYyUDUwifOi1in+hbkpNpH+Zi1kLYuyqY/OgjP9DEc6
	+TP85i+w0Zs4bfTAcF0ZNqfODQ6LZjhFvW1Y2KhuFxLMiGlb4H2AeLDBP4YZ9Q==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797972886; a=rsa-sha256;
	cv=none;
	b=XPu7XCEnL+0dvpq7hw8gviynkXTzpa8g1YNhzT6UK8w+VdENaqlcbuWkvN8kUPlAvILfQ+
	UposqBQTcqZDYXvWq+d0OKll5ElL6SV7HviN4ZkJm5mZ0ZNrARCpZD/wWV+BOPrw8EUnEL
	jMb4G2lO2vMvdUP3Cw2Q5g1UM//59q/EHIfuUFGvSFqxqeuXHIV943pc0ka7ElEdPXTPUI
	MG5FeFRo8en/wQNQAWb4MMEF5O1Usn8cOZVkKFx0MF5Vy4ulLBTEleesKBCIxINn6/mvTG
	qcAzYqwvLNZ1/n9Hdey4Z8MxzgQyHvG9+YB07QGux0dtkOf2Zvdb6e5EtTJ7BA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797972886;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=zE6Jx0w1v8FbmMSsfJJBRdJA9q41Qrl9UDtxd63Otpk=;
	b=dLGKB+3vwCqwULm27ees3zPG2ljqAvKgqWWx7SYTvPMuQpVQV4EuLTwrCoZBhwM3wkf64X
	2vShRBd7eO61RShOeeRN+ThpCPL/8a+6NaYYTy9Et6xyGX+EyZWZztmJ1dNWCcvHMjh5/f
	ndDQ9adEy5UqE5Z0NbisxIZx691yivI4YLlB+8DB50V4PVFVUAekslhOHzhM8LcnklHadr
	9ZTtDRbg30/6eYVxAwci0SkGF4FzvVeRhvuECTL9CyWe8bNIb32MPt7Z0AjKw5vrkbBWO3
	MPAM46vd1pxC75biZ9nH58ypzyA4dILJ6l2/zif5VxzPnHXGNUsjhowYPKJsdg==
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1058)
	id B1623381513; Tue, 22 Dec 2026 21:54:46 +0100 (CET)
From: Oleksij Rempel <o.rempel@pengutronix.de>
Date: Tue, 22 Dec 2026 21:54:47 +0100
Subject: [PATCH can-next v2 04/14] can: j1939: socket: keep the result of a
 completed session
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
Message-Id: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-4-e3a5f622780f@pengutronix.de>
References: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de>
In-Reply-To: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 Robin van der Gracht <robin@protonic.nl>, Shuah Khan <shuah@kernel.org>
Cc: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>, 
 linux-can@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 kernel@pengutronix.de, Oleksij Rempel <o.rempel@pengutronix.de>
X-Mailer: b4 0.14.2

Do not set an error in j1939_sk_queue_drop_all() on a send session that
completed without error.

A completed send session stays first in the queue of its socket until
j1939_sk_queue_activate_next() runs. The netdev can go down before that.
Then j1939_sk_queue_drop_all() sets the error of every session in the
queue, including the completed one. The sender gets an abort in its
error queue for a message that was sent.

An aborted session still gets the new error, so netdev down reports
ENETDOWN.

Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
Changes in v2:
- New in v2.
---
 net/can/j1939/socket.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/can/j1939/socket.c b/net/can/j1939/socket.c
index fafa9cd7902c20b0c304e7a0368fca1cd2e4ba22..a36030340ffd2af68109152ff30a10a103bb5d39 100644
--- a/net/can/j1939/socket.c
+++ b/net/can/j1939/socket.c
@@ -143,7 +143,8 @@ static void j1939_sk_queue_drop_all(struct j1939_priv *priv,
 				 sk_session_queue_entry) {
 		list_del_init(&session->sk_session_queue_entry);
 		spin_lock_bh(&session->lock);
-		session->err = err;
+		if (session->state != J1939_SESSION_DONE || session->err)
+			session->err = err;
 		spin_unlock_bh(&session->lock);
 		j1939_session_put(session);
 	}

-- 
2.47.3


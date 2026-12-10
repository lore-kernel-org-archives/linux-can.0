Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796895143;
	b=oAY2nuMj96ccC+Uyd91ZpRJSpUlFCP2Rzi/QYLVlNcZOmlLuMeU57MmxUbLXtN7/a95n
	 vns4jAnqSEgtVdYDPrV4JWTHywre+CWjNRzRWqGQ/tE5jYiQiMsZF34pFlhaGPX5ms/vb
	 SaUFpDKiDlud3dL1Owo7Rxfvh2wBAbrNDPDENA7CDm4rNt/0fpDxSG0DuYX5laGefM7V/
	 1UZ43O0R6lKcYxWzM/Lz/43wRBO3lnajRu/3FbPyJFL58bKgu3SSjlfJGX7wpZWfh/LC6
	 MfLrBRfM9WqrcaAklXQ6J2wNLBt37aoEQFvSnb+ok/tMvuQv/EscfxskqtN1ZH/vfaQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796895143;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SJi6M3n58u99wOffKwEz4RVJK49vVPcCZtfZQ6hjOcg=;
	b=hfIWFlPB1BRfUNF+bBDkFU+XpAnFVVwfAK97p9qpUi77FWqC6pQTvo8HqfKXNvZkXu+8
	 aUWSeilBiSyILWTuhS8YYPfy+Gayf+LlQbNFU6BSPbbISPDj+nsA4oNsStf0Hd7bk+F1h
	 9BEJwTIyA6lHKXEJ8JchAKHGCEEiqjMzng0ztRVgHKqNmBpDIfvBKjPngnaodsO78FVqo
	 3lGX0GDB8U7RnTy9JnrXCxVvX+MiZDCru1nXmJ2ovybV7vHxsPeG44p4ZyafrRry3x8eC
	 grGVViVZlm6ENmX0okpUQ3vmWM2jaAs0NYFy0JaFvoN6FT879d69mph2NdiZ64L3soQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Ys06rGeV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5627B60A263B;
	Thu, 10 Dec 2026 09:32:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5627B60A263B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Ys06rGeV
Received: from pengutronix.de (p20030102af17cb009256b99205af552d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:9256:b992:5af:552d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 2B596205C8F;
	Thu, 10 Dec 2026 10:32:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895139;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SJi6M3n58u99wOffKwEz4RVJK49vVPcCZtfZQ6hjOcg=;
	b=Ys06rGeVgapzRFMAxyED7cvl6uK1mRMQBcvPVU+6JGZhpqloSFIFNEFQFhgFSOpmjvnLMB
	CyR8ZZ2Sieqd6m/Sd69aNiiDO4coFxS1JhZpi5SF87ylF+MXhoZ+QSNhlyTzFnI53spL7a
	4k1Kicnoy/CGCE3xd/UG+cD/iMf3okeRz+Uul0bmdKhWRq5XqbzL3MseAfsLogJOlehsYz
	J1l33NiXP4WOigx7HK/9OYxxjqXG4B33wl7neJ3ayKiWnGHGRk0EoX9oEdnMEaLh+j3W3Y
	bP7qq0wI0dKxCTtRXSPQNxvmO3JCgP43pjYoPU/tw1ltmvbu5Xvx9AuPdya7MA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796895139;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SJi6M3n58u99wOffKwEz4RVJK49vVPcCZtfZQ6hjOcg=;
	b=Xqztk+pofX7mhgWT6VxzTBoJfsyWtR6+ktcI5dz5B+WFN1+c5webZUwtwm2TgIqcaWkO6H
	Jh6YKRTk2wWYyrsMaWduTkIdW1F3O9fstd9it0LUj9FjDWtMSk/zwR5OtJZLGfKFa1E1O6
	FUgSkLeDuef+3YX7Ss6SSqrt9GWtljPf8kIL6S21MmEJ+Vp39/Ny2Ef+YbaE4C9hMfXoos
	79I9+j9yNVGt/pulgk+7RqauQ1W3LunUMP2TvFjpV7h92yBmFvdDp8VovIokKJHtzPb8yd
	9o605gvRovswFuJSD7iEUOkAEHU5+YeuB/f3gWlwG53wfW3OSDAcOfRsv8wneg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796895139; a=rsa-sha256;
	cv=none;
	b=S6cotDE3tg8ZSrYKxktUFFvz83y+xjJlxrp2vGZ0e8/b0bO3IfggzoVtVvwgVobZjze5yF
	04KDIpSvIWghhCOdhEhNnTgFCcP0f/Ftxd2MnoAlQ4tY1mbWtAsfyeQOIbbn1q8AEts9Sd
	32D1ycSpgvgN+FIgfunHZJMVXY+QzU/oBckiD2IQrtXz+i18PTLb4iFv+ZFKF/HipZ85Qi
	gF9Sii4kLovu2zeqB66oXITTw7XE0Ge87NKaCzooVC564gjIreaTyEs7Z01u6VeOerPRON
	MENIoDPN2TrmAMsw4s67ZU+0V9dkgJmjZdBKRcotxErqOOtTklRe/tyLYSa87A==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 28/33] can: isotp: introduce isotp_invalid_canid() to verify proper CAN-IDs
Date: Thu, 10 Dec 2026 10:28:00 +0100
Message-ID: <20261210093211.3771009-29-mkl@pengutronix.de>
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

Move duplicated code into a separate function as preparation for the
CAN XL support which will need this functionality too.

While at it, move the rx CAN-ID check into the so->conf_lock section.
The check depends on the broadcast flags, which a concurrent
setsockopt() can change on the unbound socket until the lock is taken.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
Link: https://patch.msgid.link/20261208-getsockopt-memcg-isotp-v8-19-9048c0f3919d@hartkopp.net
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 net/can/isotp.c | 58 +++++++++++++++++++++++++++++--------------------
 1 file changed, 34 insertions(+), 24 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index d625172612ff..e2badaffb6ce 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -1593,6 +1593,23 @@ static int isotp_release(struct socket *sock)
 	return 0;
 }
 
+static bool isotp_invalid_canid(canid_t canid)
+{
+	canid_t sanitized_id = canid;
+
+	/* sanitize CAN identifier */
+	if (sanitized_id & CAN_EFF_FLAG)
+		sanitized_id &= (CAN_EFF_FLAG | CAN_EFF_MASK);
+	else
+		sanitized_id &= CAN_SFF_MASK;
+
+	/* give feedback on wrong CAN-ID value */
+	if (sanitized_id != canid)
+		return true;
+
+	return false;
+}
+
 static int isotp_bind(struct socket *sock, struct sockaddr_unsized *uaddr, int len)
 {
 	struct sockaddr_can *addr = (struct sockaddr_can *)uaddr;
@@ -1611,28 +1628,10 @@ static int isotp_bind(struct socket *sock, struct sockaddr_unsized *uaddr, int l
 	if (addr->can_family != AF_CAN)
 		return -EINVAL;
 
-	/* sanitize tx CAN identifier */
-	if (tx_id & CAN_EFF_FLAG)
-		tx_id &= (CAN_EFF_FLAG | CAN_EFF_MASK);
-	else
-		tx_id &= CAN_SFF_MASK;
-
-	/* give feedback on wrong CAN-ID value */
-	if (tx_id != addr->can_addr.tp.tx_id)
+	/* check for correct tx CAN identifier */
+	if (isotp_invalid_canid(tx_id))
 		return -EINVAL;
 
-	/* sanitize rx CAN identifier (if needed) */
-	if (isotp_register_rxid(so)) {
-		if (rx_id & CAN_EFF_FLAG)
-			rx_id &= (CAN_EFF_FLAG | CAN_EFF_MASK);
-		else
-			rx_id &= CAN_SFF_MASK;
-
-		/* give feedback on wrong CAN-ID value */
-		if (rx_id != addr->can_addr.tp.rx_id)
-			return -EINVAL;
-	}
-
 	if (!addr->can_ifindex)
 		return -ENODEV;
 
@@ -1656,10 +1655,21 @@ static int isotp_bind(struct socket *sock, struct sockaddr_unsized *uaddr, int l
 		goto out;
 	}
 
-	/* ensure different CAN IDs when the rx_id is to be registered */
-	if (isotp_register_rxid(so) && rx_id == tx_id) {
-		err = -EADDRNOTAVAIL;
-		goto out;
+	/* check the rx CAN identifier when it is to be registered.
+	 * The flags are read under so->conf_lock as setsockopt() may
+	 * change them until the socket is bound.
+	 */
+	if (isotp_register_rxid(so)) {
+		if (isotp_invalid_canid(rx_id)) {
+			err = -EINVAL;
+			goto out;
+		}
+
+		/* ensure different CAN IDs */
+		if (rx_id == tx_id) {
+			err = -EADDRNOTAVAIL;
+			goto out;
+		}
 	}
 
 	/* Publish the device inside the RCU section of the lookup: When it
-- 
2.53.0


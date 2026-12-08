Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796762113;
	b=TgSjhGX+CBdZd2KlcaELKIJ8oxK+2FGSErWwtuiApKQSFpGi/AGF6Ymfx/NLsoIHyxxc
	 XNTXcqXfNp1e8wwSpIysL8FPBonD6HgtvwMlieKpJyBAoFMP6P5fRqQe/poZuQDOpJrmz
	 aw7VEL+VjbWTg7OULzVn+9SwY81Rd2o4swVDY2Qi1cEldt2BVSCiM/Tr2/PYhpIijO/i+
	 YlAFJoLPXmDOCLq4uPzYGEp+PnjMT1OqMgvOZE+GIXYcJL5m59C+R7c1w2kPPOyeY2ZPg
	 /xIs2zKaMOMK8CVyhxw76Kj4DMm+tA0itwocyvTlNc2Pj2CB0UKtI4d/1WNkoMoj7mg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796762113;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SJi6M3n58u99wOffKwEz4RVJK49vVPcCZtfZQ6hjOcg=;
	b=qXvVprLKPu/1c9vdZX6nzNRHOtIfEU+EzMpHX0zYQt9yuHSbTm2yhj9shi4EQ368UKig
	 PxApwk/v9kZzN9w5Q3G/McPI2XFm2x1uGso+kZGDKGj+lD+5Pzmyx2YlZGK8yc3i2TGVl
	 9r+kucmAE2R6C8HYnU2wV8ImEoPkjbmDyMa3CR41HEnctVVWwlxzghbZHls/wNZxObmS6
	 aGCVmFZ2pd3qTM9H2d3TNUkDuqwL5AnHJ8hO4lamZI/Vftt4AxhF1SgBXUSs7RtS2Cllq
	 vtsK1BOoX7cFsvgcptHckqzNf9nly8S9AVP3xkod5hmverV2VNZRzn3sZe3T1HVWL8Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=dT9nGdeQ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B272A606A334;
	Tue,  8 Dec 2026 20:35:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B272A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=dT9nGdeQ
Received: from pengutronix.de (p20030102af17cb00a0c5f6d9cd7f933d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:a0c5:f6d9:cd7f:933d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id DE3E82021D5;
	Tue, 08 Dec 2026 21:35:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762107;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SJi6M3n58u99wOffKwEz4RVJK49vVPcCZtfZQ6hjOcg=;
	b=dT9nGdeQxNRhFa9ounDxTNMRiBytJkjCLwsyi5zJs32F2CAlK8SY6L49PCI2dqx9jym3uM
	hPYICmVMz983NmjfinuuZtYHBLlCyVaewygdvBBq57LtXlvgQL6uvsEluiDPvBdVmOi5M7
	3Wc/VUlpZO8DeMvfoHAkQyqvyV8imPOCz0Z1tzPVY2Nx/5TGHi4O2n2I6NG0tt/s/WNpFc
	sqNbsMJKDbMn6cpE/lTCr1Qd9St35Gj3Xnui7GI0M6V0Qdm2plx+HC5pwQqnHv4M+qZcGw
	pqvRH1Kbrdx7GDupcgGi3p1je98c8sOo+jXLXhSUkb37KMYeXNNvyOcn4P47oQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796762107;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SJi6M3n58u99wOffKwEz4RVJK49vVPcCZtfZQ6hjOcg=;
	b=SK2YJLpJ/eOlNgdR0jitRARtLtBtDjG9K8ZD/c4Oy14Z3zakX/BD6i2lPXpWstLmu5dV+l
	hiZGDWhOfoddMGh7zGOAaO1Y9Akqz5u/1WG5uztH/mS3WnV2VsIC66q5y24WqN/so7UhLV
	xNuI9clV3o+LehAA/wCZ1zXlZJPz94kmOwzyPs/UraMLjACd1+IQL0RIySoobJ3MyQNnWX
	ZLnMytMFArJw1rd2J+XLvYgat6/e4zaBvCyerbSjjyZTjBcuvp1Qkf6YbLBihgmPkHF8iZ
	aqwUztvSYFRmrU97rwbckOND7Cv7LQm9PF9u277Au8MvbNJJ8vfmbBgPXTmDEw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796762107; a=rsa-sha256;
	cv=none;
	b=avuzPryfEYfVUSsuHqr6Hbbj19KdGA0nnto635VfZ7C+K0vGRodED+aCXKvlN4nJRlAoIv
	aehImoPaJgfr8L8Gk8F1tJejtufR638n/Jvw2XFgqLxul/Wmf9hqDSA2pM5Ih1+Ljzb3Bd
	omsoqXV+/zdFAOOuLPg8Up1aU/7JvytBUdRg9mL8vWdLblWNstg3icJoXnlFjYDZhGSGwO
	9ZuFl1k14HJvBYYNlOHVvA5ujtgtsCVquEvyAI1xmBniqkNyh1Y/oQSXDwepYSsxJiBZ7N
	ejqWXKRuNVnNfa0Vqq6ZpZfAbJ/f956E+cDsGeYnPp2Jg/DrnT1PAFcaQtj04Q==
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
Date: Tue,  8 Dec 2026 21:30:35 +0100
Message-ID: <20261208203310.3507667-29-mkl@pengutronix.de>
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


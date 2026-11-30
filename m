Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796044025;
	b=qRprtASd0kIh5PkUVKuiMMCMSo6DZPhVvzEGDhAwNX4FmyVO1RWCfq5qjkGy6timd4ul
	 e7D/k/9AJEM+BJeuCnQuIhhw/LPXw1PfPiuFJUJdfHWuE8vxkmRJwD8Ohmaw8JMK8OMTz
	 ju0yeMuOYPgWeuw3tcfVU/GHZV72qu0a2u1dt4Qr+pA37DxymxzHtzUq2bz6ddGw+U+SU
	 n+qhponoNOuEyvDNegEBgxxQc8rfl+KDrJPtWLjB+/6v93L7sgsLMEoi15CkjDhQ2SBK0
	 578z3AntCx6ViOX30Z7IJ+fldyUHdHT6JVoOs7EKE71ccyLlSqjXj41LVxWMesE6NCQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796044025;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=44nUr0NLZxZi0/Zcpp0iV84rFLxriFbmk4FF3+OEX3o=;
	b=D/oQF6QyMHPwuquwUW3Y8LGhAZm3WWV+6MUlUtSjhWDs2KsF8Yvjaeoo/WpIsNq1Y326
	 BwAcp8sC07Ycxpt7BuGx4E9dVktx6gmKMkDSqMSnPnwH0xOb2ZohVke8rzKch+9sVvAD8
	 7zHx3F1kOOp0Q1pCmD0/V1s6nSz5frwIu0Hj6GsdGOqmUto0JqbPUCcH4mrJka8nTAu8S
	 QRPCl0EqjMRRJMih3Z67gbWGN4MWTjy+1JqX/rUFfm3Cehj8Y8dGvdH7Jyg6KPLR1LByx
	 fenWD4Pi+4mZx26QJhd7d0JZsRxNIIh3eTeX6ibG/2Lefwd7j0ybK2R+n7Y2VkBma3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=FmoLDnKB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E202606A329
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 13:07:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E202606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=FmoLDnKB
Received: from hardanger.blackshift.org (p20030102af17cb000b6919cc16900304.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:b69:19cc:1690:304])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id AB680205BAA;
	Mon, 30 Nov 2026 14:07:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796044022;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=44nUr0NLZxZi0/Zcpp0iV84rFLxriFbmk4FF3+OEX3o=;
	b=FmoLDnKByPjO4uQ9Bowml3QVJzMTnIurwO7DsiXlkf4wil+tUFmqFh/sB1x15cE9j40UAq
	EsW0J3YmYjrLvrSZFTVRHgNbE3a7gjLdfsgQ1sweSPap66Pt9tEXFLMsdhHvXozmw5oFTO
	JTnjop+51dl3zSwEgWNTBz/qE6oZpZ9o9xZaOgJoTYg7/leC1/HJi9v9J8pbrUEdh73UVY
	2ePVVgSGJCuuMee4oPNYLwJ65VDVM/eDuQ7wEt7/OVdKBvRb/5o8flszMHpS4oYMCDH79U
	6cvtLcF75bTONyKqeEeiKXuYeE2NTNCJHInyv4Mg/Kks6OIjjYo87XQy56SHNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796044022;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=44nUr0NLZxZi0/Zcpp0iV84rFLxriFbmk4FF3+OEX3o=;
	b=Yjq8/pidMb9pPxoGegsK9uc0yFj4qNdH5G5A2vXvLmj50QlUgddIm92Ns1/DHOh7kgfCu5
	/evYEXDZI7IhHsHxbNtGFXgHI7vR1519tMRE8tArZWYwkIsxSbcA/ILOhmrRYu87e+DfdR
	QBBStA2EINw2hRwCG1J6Ec7Cp6gjTB5zsK3pdedwHLSBZp1sAuyBtiPAdaIHtFZIW7MPVI
	9qPtE3srcrv8dyOtYDkwEuGmrzc5eMqTK551TWtD/zeULdZX1i82MXAeU/vGY0vtV3r6DN
	dwAb9LgWkHlpa14PvcAocm0L4cux/W9Px1hmyVVI3yEM2uFaM4YlBvq91n4TlQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796044022; a=rsa-sha256;
	cv=none;
	b=NDDa9pzQ6Y4PuKFd0R5ZCNJs6NHZggs0F9QkMBRWfS/gB+xpNdNOonTr9UaqbFZhXZB4ll
	f6FLv9nRZfyz+6ly5fQOo14ulzPIMMZqZtj1Ao687L8pqUuKEaP5R11FojmmkDOtdTGjUF
	9N+E4BkVJ0Tjf+uFS0sn3y7BQhcFR2Us64qCGQf791+PnuK3VQquTHSgdzzPSUZeDck5QY
	Yfe1F5FbXnbGV4QBvrZSOnFTbXB728NKRDhxVgjwZWVLnhsAxLx+POpppD/al1VZVirM5h
	dRsUa2IxtXpmnHnnYcuUadBnWTLgqaw1ww/hj9Kvs78Gpf8Uz1QxgVAtaE4Bgw==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 30 Nov 2026 14:06:50 +0100
Subject: [PATCH can-next v3 3/6] can: bittiming: can_update_sample_point():
 fix sample point error calculation on unsigned operands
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
Message-Id: <20261130-bittiming-fix-conversion-v3-3-e61f92dc76d0@pengutronix.de>
References: <20261130-bittiming-fix-conversion-v3-0-e61f92dc76d0@pengutronix.de>
In-Reply-To: <20261130-bittiming-fix-conversion-v3-0-e61f92dc76d0@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Vincent Mailhol <mailhol@kernel.org>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 Wolfgang Grandegger <wg@grandegger.com>, 
 "David S. Miller" <davem@davemloft.net>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1371; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=SED2oc2hi2FOO9TjimewAFvIg30c8TSpcxBm10V6VRI=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjmLXl/MHUa55SZa3ksQu+/n2yxZMnsJjXlHqlNUod+3
 NHR3q1o2VHKwiDGxSArpsiy9McJRYFAh9LelwmTYOawMoEMYeDiFICJuG9h+GdZa5JZqCyruu3p
 gbDOhnje4JSg7Mrzzhk1EfM9D84Qd2Zk2M5+ec/mQ5Hqk0p/NJwRnRe92pJv4seCdxHzqgvYJ9h
 E8gIA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

can_update_sample_point() rates each candidate against the requested
sample point with:

	sample_point_error = abs(sample_point_reference - sample_point);

Both operands are unsigned int, so the subtraction wraps instead of
becoming negative, and abs() resolves an unsigned int argument to its
int branch. A wrapped difference is therefore reinterpreted as a small
positive value instead of the large error it actually represents.

Use abs_diff(), which subtracts the smaller operand from the larger one
and keeps the whole comparison unsigned.

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/dev/calc_bittiming.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/can/dev/calc_bittiming.c b/drivers/net/can/dev/calc_bittiming.c
index 84825f2252ca..480257772acb 100644
--- a/drivers/net/can/dev/calc_bittiming.c
+++ b/drivers/net/can/dev/calc_bittiming.c
@@ -74,7 +74,7 @@ can_update_sample_point(const struct can_bittiming_const *btc,
 
 		sample_point = 1000 * (tseg + CAN_SYNC_SEG - tseg2) /
 			(tseg + CAN_SYNC_SEG);
-		sample_point_error = abs(sample_point_reference - sample_point);
+		sample_point_error = abs_diff(sample_point_reference, sample_point);
 
 		if (sample_point <= sample_point_reference &&
 		    sample_point_error < best_sample_point_error) {

-- 
2.53.0


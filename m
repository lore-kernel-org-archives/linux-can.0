Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796037208;
	b=vcu7EWv5ZipanV6IiNGCiwBg7BIxemmnsTo1f3l9yJE87cNPHOCmCKUSdqxmz2uGOtjJ
	 jRrHC3V7z9z+hLj1J1wt+y3jiCQfDDB9FVLXKIkqiNSpEVHGy3Lh5SBiJwzJsmjAfBRo2
	 sb480lar9GqpaYLW9BmDtdj4sql2xGDYWpfe8Pl0AyUY4JHx9I5pD0gw9vvDBr37/w/No
	 X5V+eoBdjCi5ttg7wpxMqx7O7xbKQZGAM5ett5gjizhmbZOcBC3Lossm/VGayU2d56QBL
	 R9voLNP9VfwPI4VhNkoNrHeL8GKuwktYa5B5Lw4xkTvUGVNThIZ8411ZVnBRiqsXKeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796037208;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=n7eOFnbguEMvsXuIPLNFWbMtmFxVZTbEnDBQa+sfRdc=;
	b=IHtOnilaDVSMV8ryi8pVXgkVnrwn+S6966qO+4/YvWEmuwR61hCWrFGtTHMg7DUBx3jD
	 M7X2Wm49GCEg5Fx4lU8r5ZxGdEqpOojBDFuKwrOMmC+Xsupl+JxToPUjntZYXB6DEzNfh
	 y3s+qp5WHxy1A43APkn3Sd73XH/ox5WkH1EgGIJ2nx0Pn8J9vlCXdBmzxUOGvObdyoAvf
	 1eRX58peVo+6ZxdR8Hb/E5V2MpAx8jJcChvjfsQECc3AOMMuiNxYYaMVZAizBQ4S3JqPi
	 xcAP9gAimGPVOSGaHjXhwXYbKJD0Yn/DLA+BxGSKKwHe/sOYV8BSylcs9i8OA25DIUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=FItPRQZm;
	arc=fail smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE4C3606A31C
	for <linux-can@vger.kernel.org>; Mon, 30 Nov 2026 11:13:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE4C3606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=FItPRQZm
Received: from hardanger.blackshift.org (p20030102af17cb000b6919cc16900304.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:b69:19cc:1690:304])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 0902B205B1B;
	Mon, 30 Nov 2026 12:13:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796037206;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=n7eOFnbguEMvsXuIPLNFWbMtmFxVZTbEnDBQa+sfRdc=;
	b=FItPRQZm7+SL6vRKzaTtYY0IHBrlkyLWY5vt83DBZDoyPiMpALAkXYco7NY++NZH1ImWxd
	t3xsGTBLPOYQDwVgnO/2ENMui8hqPb5EEdfSKpwvRzBcj6YB4hTwfI6msx+UCWn7lR8o8r
	tvzeT5EGe+wRDVs95ovzI7fvkJkyqpvseW8BUi8rmGgHJK9aLWeu5kzKte4mkCcugkGh9J
	vEqCgXElxZGBe6NSBJoWL//hMBc4OUh01O0E0MopRe5AqRGlyl3Sp5UrpcQXYmoSU88UYJ
	7sIPyz82/Y4GQeyfyiyl34SE6c5R8iFZR8dG5pjLdd4mkKavEOdIPZ33JOTeVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796037206;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=n7eOFnbguEMvsXuIPLNFWbMtmFxVZTbEnDBQa+sfRdc=;
	b=EaoNFlgAsgiffO8zUwTTaex9lPwRhg23m6sNHcL843VJtL0+sllfEzaZonIujS313rOYXj
	IqXeA+lAAG1D442RICUB6S5ZyRhsgMk4coTlUq5mbyc74p2It77Q8/ouq/C5LlNy1h2YJe
	2Z1epPNf53j5IhkYdlCVRa0MEgEHvcMvL7majerjJJv5ek9rSR0r5NiWWsdgTYCpAAxkK8
	/YviEYIAcb4lD5D0u9IkwTt+gfvlxRRbIkkbImUp0aZ6hJLqsJVG3HLPPmr+DwfqbaHj/3
	+gg+clrMn4lE5YoRWgNObI5SnkaTTdwlPF6eIct4d0FVSCUl1coJ2nE3xi0kaw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796037206; a=rsa-sha256;
	cv=none;
	b=BpA8ahNosCxPIsJ1qvItaGZ7w0r+n6JOP8LAFSem9+SpJIv0ZM2EDXQJW+KZ8ebgw+nqKK
	UoYs+T+7NgTG2z9Aj5JoCTUxNCenL+uqp2B/WU3mhv2rUrBhMz+y4i6iKrKlJz8VYrIdGF
	jUEYpAue+nFlWTPPyqZA1GAkIBmAm7T1vJxcdKFoxg3B0fERpwppyYKTFTJPBT6zvv91rr
	T6B/zcz1tGBtpYgZMqzXIIxPO2u3pkHeRdtrEFBHNaLWABFW8Xw8drLVRsrCgbebCbpNJ+
	UM7kNMvrfxUlZxABRN8k1Z7W3iYrs566d74evNeKsU4qm5y4dmkoP6TPBO1lxQ==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 30 Nov 2026 12:13:16 +0100
Subject: [PATCH can-next v2 3/4] can: bittiming: can_update_sample_point():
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
Message-Id: <20261130-bittiming-fix-conversion-v2-3-36e8a0275923@pengutronix.de>
References: <20261130-bittiming-fix-conversion-v2-0-36e8a0275923@pengutronix.de>
In-Reply-To: <20261130-bittiming-fix-conversion-v2-0-36e8a0275923@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Vincent Mailhol <mailhol@kernel.org>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 Wolfgang Grandegger <wg@grandegger.com>, 
 "David S. Miller" <davem@davemloft.net>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1371; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=Q2SPD2AqOB9FthluV80dkEBgbp8f7bq+FWP4lAPXrWs=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjmjQqeGHX3+I0Pb13NvRpmGN048uFjHNdbdpZLrr73H
 acFy9aodJSyMIhxMciKKbIs/XFCUSDQobT3ZcIkmDmsTCBDGLg4BWAiddkM/yMOFcy8dtftq+5d
 DsfPPxbcFP1yXXeTLkcSU6yCXdtLsb0M/x3z/j1QifgVyV/5bYKKyvyZ/y0jKkxe/7h6ov/m8U/
 /fPkB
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
index 2789b99ab6a8..f081819fd8f9 100644
--- a/drivers/net/can/dev/calc_bittiming.c
+++ b/drivers/net/can/dev/calc_bittiming.c
@@ -73,7 +73,7 @@ can_update_sample_point(const struct can_bittiming_const *btc,
 
 		sample_point = 1000 * (tseg + CAN_SYNC_SEG - tseg2) /
 			(tseg + CAN_SYNC_SEG);
-		sample_point_error = abs(sample_point_reference - sample_point);
+		sample_point_error = abs_diff(sample_point_reference, sample_point);
 
 		if (sample_point <= sample_point_reference &&
 		    sample_point_error < best_sample_point_error) {

-- 
2.53.0


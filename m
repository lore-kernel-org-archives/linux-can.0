Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796219886;
	b=gpN+fQPJHDhNiit2a4sGzeovy6thlylEeaaZYTq2TMMpVHc0Z/QcDw/HxtVDiy0AvRbP
	 CFnF4Hl6KHFcVFCZu9pjdKGCqzoLKjTfh0szMBEWwISUUhMoCovZExgXmFp6A878jp3b+
	 Fz2Arry43BQjF7BE47H04Zb0diCKsk/uo7shl17N7jeV9ZPyWkNv00DY8H/T4PX4OgAZP
	 NN1A0jkobQMNmKD2c3DB3EMS4KK7EwRCUOHpIZXzZeCh1rnALIZceYn/WjVQG1cRRYWbs
	 lmY77/AxgDaquBu8OLKXp3KQMrzAATRcV0m8pDM8nH/5iy8NREjHPPKwa3A2XDMAjDg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219886;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=GGskGmReEG5wur6TT0MFBDC7BoU9tJkX1ufIH/0Be30=;
	b=r8pF3Z7oH8BqoHqaDw9+L9ePWkkErWlxZbZbpudX/0rXD9Zk6X891q/CCLjz2t1m/Phm
	 JLoGbsDlsgQNBr5q5cdPpfnf0e5jHZEijlgiNXfIV+4gkizBhCPH2V2IW+P1Enzp+xomh
	 lYIySJ4VgpD4IyRAycO8t0TWQSGrRw/3qJBnsVutiw9Ek7CaeIjdJlJQF8Rc5+dqeKlIC
	 J/8c0TYPkJTH801wK7rqEhC2urpauKyKP3ZDRoMIwwD8ZoTAQ43F3d+qsXIR9HhSU0Y0/
	 OT4K8MrwMaaYc4+RR3f6TBczJPdkU2rIr88AynCSFazZ0k20TYwENXY5NTnoaj2vLTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Psu2lclD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6B02606A31A
	for <linux-can@vger.kernel.org>; Wed,  2 Dec 2026 13:58:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6B02606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Psu2lclD
Received: from pengutronix.de (p20030102af17cb00796611a948ef4207.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:7966:11a9:48ef:4207])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 129BF205BF2;
	Wed, 02 Dec 2026 14:58:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796219880;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GGskGmReEG5wur6TT0MFBDC7BoU9tJkX1ufIH/0Be30=;
	b=Psu2lclDiprIHGkY0LSQYyXxFIY/UWPnM7XmlGdLvSKUhC988LY4XKAMROIcXdEqjGHgFL
	4XEIj6e7q4XD4PhOH5wjw7BldpE9NiKHUM8ymhvB1s3wbPSJ5GMc6gBwyj9lS2N16gwPOX
	5kE8sROWpuwbMEOmizxenQCYN7DjrTbijgQD1wjvuR8wPtewRAUDkSq2z/lfKpjWlryseH
	WVYwCM2QwZ73oBEdFffkmRhV2kEKylEl93gPb+Nw8QLonPRFiuzREVPHevhyj1E+4ATgLk
	zfi1sFQMFksT9Qd7Usw72Mk5EblT383yyItqiOc+0F2H8aCiX8+y3twtf7BzEA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796219880;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GGskGmReEG5wur6TT0MFBDC7BoU9tJkX1ufIH/0Be30=;
	b=AV6Vr7CoMGgHwQAidc6E6er+8RsKM+FkefQ1uS5EXSxqR5DuLpv+NDWSaW1eZ+QvcKO+F0
	/b4ppYZIlL9om7N9xeedKCUo47SMZjAdPIb653tqQsMblPnnz/OBcU24k3DjH/2PUZ9KoJ
	b2lACRcshbJDsXVFKcB/7P+pkRGZIPnxn7xBiBBFBinNQqm5RJnUwyM6bF0VYNyFlNsVKN
	edJjlvEK0+AMBPGLaG43d3owiWcWbkCohjp2v4yQm0AEpfahE5Vlw9GTsrayZUiOjdATZm
	PwK4K7+aVcwgh0C119u3ULZF4ap9fo+fUci66aHAS8K1nLAIqBvaKBIwUih6Mw==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796219880; a=rsa-sha256;
	cv=none;
	b=Jn6ywicbjy5/+/JbQUmLAi8p/Z0Db9LRGxEbYyWw02x6duwou0uzG2C+F3bUjmQso6tArZ
	BhBOUYHsB6qm4ad+Fjc7uNDKFpcjbUHlbvgU0pINYaj4gq/WIBa/dSXXR9zZIQnRF54Bna
	hDEIq5eNA4XTpBrR8xcNP548QuvgKkw+cjZT9uBlOh9Ss/wvij5zUCEI62GmJ4eOelrx8Y
	dez4b0RlrKDoVfe/7FdaZJPrUqmGSc+hYk9H3AygPLY2dZCosg4gNfP7d+BfNHwPgnxAhc
	2IM0DcUqEDxjaMrFif66/3Gl2vUndhfrILasRcSLFYqG+p1JamRMP7yS8vaRCQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Wed, 02 Dec 2026 14:57:30 +0100
Subject: [PATCH can-next v4 4/6] can: bittiming: can_update_sample_point():
 harden sample point error calculation on unsigned operands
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
Message-Id: <20261202-bittiming-fix-conversion-v4-4-fae7aaaf3191@pengutronix.de>
References: <20261202-bittiming-fix-conversion-v4-0-fae7aaaf3191@pengutronix.de>
In-Reply-To: <20261202-bittiming-fix-conversion-v4-0-fae7aaaf3191@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Vincent Mailhol <mailhol@kernel.org>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 Wolfgang Grandegger <wg@grandegger.com>, 
 "David S. Miller" <davem@davemloft.net>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org
X-Mailer: b4 0.17-dev-79e7b
X-Developer-Signature: v=1; a=openpgp-sha256; l=1367; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=0tj61CTj5NZkWxKoW3spug6H9WoQB4/hUH+ZIRxn21o=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsgWUL50W/3wYQ+Gpy2aB2WPXF+tXMq6gaWxg4vhZdbz5
 UZ3THS6O0pZGMS4GGTFFFmW/jihKBDoUNr7MmESzBxWJpAhDFycAjARoYcM/3RvL/6/yFhBYeP8
 x2mLpr5XOtA4v+1aq+a9Ez9WPc9bvZKHkWHFvphjDBzczaFu13XebAy3L7mzcVXGT/UMkfOHu4q
 zHnADAA==
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

can_update_sample_point() rates each candidate against the requested sample
point with:

	sample_point_error = abs(sample_point_reference - sample_point);

Both operands are unsigned int, the subtraction may wrap instead of
becoming negative, abs() resolves an unsigned int argument to its int
branch. A wrapped difference is therefore reinterpreted as a small positive
value instead of the large error it actually represents.

Use abs_diff(), which subtracts the smaller operand from the larger one and
keeps the whole comparison unsigned.

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/dev/calc_bittiming.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/can/dev/calc_bittiming.c b/drivers/net/can/dev/calc_bittiming.c
index 7b5dc72d1127..9984641ddc72 100644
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


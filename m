Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797972894;
	b=IE6eshfnEY6KqoMcyj/vkO3araeAPIKA9+zIzGpz1KtK4zL5qgnpQTdEUF2mlTtCO8GJ
	 nK4if7xTOp2r57Vj03nmZf09n1qES8KfUEQLk7vRc29pTIfSuXtX39eqG1VjHFBZzUk+c
	 ezCtxt57vGfVPaZ1Kgvbt/SI+S/GpyY9JRVZiCLI94KOrMM0sYhQcGr0cptCVEGBUFpmt
	 ihgkAvmg/GMQAWEGZJCrVFQr6VCiGhnUyTM6VoWJTKoulJxczd6JRLs3maeTnBK9Xopja
	 GlbpTbu3LVUtuiasUDNz3ZGL1A1hXCD/98yDh+mJdfaBEDy8GLc5GMPDiJVe2KgMbOA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972894;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=5Y+1Oyl3S3L4awNsDTHMwCvPSaI/RhrrpDE1rnFvcok=;
	b=SJb1r/fIT5BhCAtsRTJgjaRZMogU+Fcc06M4V0+6b0SOXKjCP8004HsTCOaVNQNa81dS
	 SulDZYRH2tyN0sbnns1CrsuYjEAX2zmiQTusjJwlpfvFzIDM0FvE8d7PL6a/n1eqErSHv
	 roJd8l7l8oS9m3hIsODPzZdTwyqLxf5Bo8Km0KyC7GlDtENtW+7qWZ0A83yqBCJ6qEWur
	 ggRdwyKdZLRW3g0l5fZwX4sbxEydIQr9NFKsRhcpBres0M1dIdhJWrh0DLxChbM0bIh1z
	 3qw2IYiGpCLL56WSd30WVKzkPpM53bXzjSZWuOENpcY230krpEUUh9c+S4A94JoqVKA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=K+stbWln;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C3BC606A31A;
	Tue, 22 Dec 2026 20:54:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C3BC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=K+stbWln
Received: from dude04.red.stw.pengutronix.de (dude04.red.stw.pengutronix.de [IPv6:2a0a:edc0:0:1101:1d::ac])
	(Authenticated sender: relay-from-dude04.red.stw.pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id CC4652009E6;
	Tue, 22 Dec 2026 21:54:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797972886;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5Y+1Oyl3S3L4awNsDTHMwCvPSaI/RhrrpDE1rnFvcok=;
	b=K+stbWlno4criRVeY6ZHGRDZTA/HWyd1JOdUjn/xkya+VHAzKbYLuAwP+2314l8s17P/jM
	c5OActCl9b4sTvpkk8zhEEiWP3ac6DxzENPStSlA4QGI4LlydPNrTL5DIDyU78qNd5YS05
	IMC3u3CcBrF1+/Ewp1yT44DVBpl2eNbYy94jWDe2t/4H0MvOrh/9ZQ19xDMtYYldm7CfzS
	bgqvKZ6leRZsLd7n/ot5n37NuLMzNuzbY9fJuoxgbYb5H/Yxca/0XyAIha+w9rwazeWnXq
	BD35bJcDwUubSw6RlqIhSnvlz2zGwDDyI4f2Hf81syYWgpJooPNZMTvW8mX00A==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797972886; a=rsa-sha256;
	cv=none;
	b=f9yHzVnCkcJdWSHMWBviBYjs081p1Ujcub89pWGClPdIydj7ib6PfhDdgEqy60hO37arMY
	mVOIKmEGw3xzi/4gCp1qKQoykrcVV1nhMJNsSWGvO9lLI1Kml67ZwPZ+Qg/xAAjJ0p1O4R
	6Jut0WDZQ2gj5m0pt1nPkji17Ws3MMZCrOcOYqa9rzMoVoufAtTjCDPh+THu0nXl162ES5
	jwPAjzKaD5rhSkau7sgVPnLUC03yfIMAqRFFh1CRjUR/R8imL0nuyA7OJjbbKacUmzuxqm
	Y1I7WsW34F48upKeePcFu0HKdg53Cx1VzEZ/+/Y29WnoEd1J8Z/t67QxGkws2g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=relay-from-dude04.red.stw.pengutronix.de smtp.mailfrom=ore@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797972886;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=5Y+1Oyl3S3L4awNsDTHMwCvPSaI/RhrrpDE1rnFvcok=;
	b=gh5JzIn0V4X89rm1iaK/6aV0bGO4k8Kb4CS3EkSiQOgE78V4GdQrBo3Ek+gkMSYQFfJMaM
	3SF4MKDvygpsMOMCcXrcy2jAPEWa1LUN16R3TUKB4BBiFFA5V0Ky5b3aV8law9ndYRLfF0
	RQd/8h1+J1jHC7SlQ0w48OQD7XZY36RWIEp7ZYrzrZco2XSquynYJEc92Mj2PUtkLpBzjx
	kbCj7GdejP8VpVEgIZ8yq1Z2ftgiyXAAMJU8iqSSAPXBXRZH3x5suya4qYdq22HWJ9Hthw
	nNUVJFLciqOyFL0Z/UfRVt2WhZBHYAHPYjxw7G4/2cVF+wMmfDpIkj70DW4NqA==
Received: by dude04.red.stw.pengutronix.de (Postfix, from userid 1058)
	id AF72B381398; Tue, 22 Dec 2026 21:54:46 +0100 (CET)
From: Oleksij Rempel <o.rempel@pengutronix.de>
Date: Tue, 22 Dec 2026 21:54:46 +0100
Subject: [PATCH can-next v2 03/14] can: j1939: transport: handle a peer
 abort with reason 0 as unknown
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
Message-Id: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-3-e3a5f622780f@pengutronix.de>
References: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de>
In-Reply-To: <20261222-ore-j1939-rx-fixes-2026-12-13-v2-0-e3a5f622780f@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>, 
 Robin van der Gracht <robin@protonic.nl>, Shuah Khan <shuah@kernel.org>
Cc: Tetsuo Handa <penguin-kernel@I-love.SAKURA.ne.jp>, 
 linux-can@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 kernel@pengutronix.de, Oleksij Rempel <o.rempel@pengutronix.de>
X-Mailer: b4 0.14.2

Treat a received connection abort with reason 0 like one with an
unknown reason. The session then ends with EPROTO.

Reason 0 is not a defined abort reason, but a peer can send it. When a
peer sent it, j1939_xtp_abort_to_errno() hit WARN_ON_ONCE() and returned
0. A remote node must not be able to trigger a WARN_ON_ONCE(). The
aborted session ended without an error.

Fixes: 9d71dd0c7009 ("can: add support of SAE J1939 protocol")
Signed-off-by: Oleksij Rempel <o.rempel@pengutronix.de>
---
Changes in v2:
- New in v2.
---
 net/can/j1939/transport.c | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/net/can/j1939/transport.c b/net/can/j1939/transport.c
index b824dbd1cd6cd3accb867a15be2899449ff9f1a4..92fbc2eebe9320277d957f3fb7fdd910ff78662b 100644
--- a/net/can/j1939/transport.c
+++ b/net/can/j1939/transport.c
@@ -174,10 +174,6 @@ static int j1939_xtp_abort_to_errno(struct j1939_priv *priv,
 	int err;
 
 	switch (abort) {
-	case J1939_XTP_NO_ABORT:
-		WARN_ON_ONCE(abort == J1939_XTP_NO_ABORT);
-		err = 0;
-		break;
 	case J1939_XTP_ABORT_BUSY:
 		err = EALREADY;
 		break;

-- 
2.47.3


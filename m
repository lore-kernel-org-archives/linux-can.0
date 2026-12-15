Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797333477;
	b=A6az5ST+Dn/hZ60mk8s4pznbbt7Z8z0WWg3aXPdr0QxRe1vqE5fHxa08XqK0gVc1D2yA
	 Wla5LgQZQuZbEMV0vP4kcgMjTppP6o7Vg2Fj2uSkypfIXqpmDhGHDAcE/KVyggzQG3REg
	 yE/zfHlyCokAeNLGGDqoF4FIxpiij9CwFjJwI3flMOvcV/cAR36wtcHghvlJpEk7vuWTT
	 AWkznhJdj8Q3WC/zyGGAbCdlqo2+ostL1SZMibJaUyHVlu0R124P30zb+/Tl3v6a+1MW1
	 1cz8wYvJSRgrg3R1Bka9/xi431ppIw9VFJwGRaaPCqUd1pnI3W7+UheYnhovvzuBiFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333477;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=KPbED6sDvVjLLl3oYLSiIv0poOe6JefDC43l7HXibbA=;
	b=QI7fLR4tcfqaoRf4Vhw2H1c0yuu4Iec6xxTaiIlAYAu+v9rKdtEKcCh3nSdlZGNl1i+v
	 fhnfP6D5+WfbbkwoXo/gHgerxhVc0iQFyeYlFi0wUbclE6hIOcxh69Q2Qs/zz7FGkh++z
	 IDm1WZTTZSUjFlm/Hoc7MryXTIh/Uq6J5jjpEMNnNAC9g0gEqfnoudxeeaHFW0yHMzIsg
	 xvigohELp7UwV9TbZceYRnlv3NuRnJPIXVrTT1EN+S/i6DbJwvQECLtU8x5uSK8+n26EC
	 x+2lBUYtAh6d3NuVYMtmCU4mB1eQzxE7K1cq43fkC1n3U8P3OPIF+AdSEVcqf9kRv9g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=TxmO2l9M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A339606A31F;
	Tue, 15 Dec 2026 11:17:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A339606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=TxmO2l9M
Received: from pengutronix.de (p20030102af17cb000aa232f5763dc5d2.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:aa2:32f5:763d:c5d2])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id BBFF0201F1A;
	Tue, 15 Dec 2026 12:17:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797333475;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KPbED6sDvVjLLl3oYLSiIv0poOe6JefDC43l7HXibbA=;
	b=TxmO2l9MbS6L6xliSjS55IMIGGu7LxbvNjYJFVLKsSN3T1lSI+Bt3GNtdMwUaKfWhLDUm4
	shwC+fbkWLGldwBA3CFmX+nEatv5Cz+V4UDSvGsgqIMnIl/2fdPGqZKg0ffQ6Tv3Xq0K6C
	sn/SWAFmA+bFiWtoCXRouofA5sbDcxjt+rhrdL1iz+VEHRpIvdf3e/6elDlItm0UfKgqhB
	ypOK7o4UZyexTYWfkNjbz4O1JlUKoGetweX0fqFXKTgSQkF2lElHpW4BmAIZh41d1bOTAI
	fB4ycn+XyadY7y/kP8ctdFmzSKIsshEs+h/cY6zEFiyweiBiv6nlq+AWmevaSw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797333475;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=KPbED6sDvVjLLl3oYLSiIv0poOe6JefDC43l7HXibbA=;
	b=URTFnofyfqpYuGPeLJR8knZ5lMdOAtItcUiP9eZVA3TH7QJB17sJjKt50QLkzvkcndaXoL
	VBWkRw6Yl/DvsnePlrz7S7YCH/CVcM/vQmOEZL0WGxKEFOCE2DCkzsnciFDpWmxNmhq9Yw
	2y/OaRM/JJodnfGIADpM3JPlCywhd5bfLR0D/mFytshnG13uZNYmJBJvmQ/F2PMTlRgudH
	7ASNxUosz5044CUUJYDdWKLhCa9k0JVT87SVw/hd15U7xgvAkoazjIWtO8pAZqtffgeKsF
	WU9zPEyvm3TPQobO/Pk6tb1fEUDHurn11LPDBZqQrxLFzXJY6I/wLYl2AFCoOA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797333475; a=rsa-sha256;
	cv=none;
	b=b2TCvuHqxAfM6aTjcJ9W/JKRscTmEM7MKOPvDDh4U93vvB9yolKRkpfX10lx8tZ7lujEGI
	/riAi8Q/bJuq407iKnlBXiFKW1XMRgGhzFIbvc8g3A8uZUoGNpOKMm6lw0r62IV/s0mJ2q
	nmTt/OBBnqdIpmRwER0PWoVVHC06le/RFgsd+JQa2nRZ/BhCR5bidSv1BGEIsCT+05Ayku
	Llth4IZjEQMP7OC2+cHa8Ak9JfNXj7JeWrl8203tAqugF9WBHTqut6kdQV4iQgHqG20OXv
	R3S3ba4S2lbFARqhbgqmr8KsHUFDcTDCJfIN6kWZFxC1n3naGWnE2Z/tzju9Vw==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 15 Dec 2026 12:17:39 +0100
Subject: [PATCH can-next v3 1/7] can: gs_usb: remove unused define
 GS_CAN_MODE_NORMAL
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
Message-Id: <20261215-gs_usb-cleanups-and-fixes-v3-1-a090c9774d84@pengutronix.de>
References: <20261215-gs_usb-cleanups-and-fixes-v3-0-a090c9774d84@pengutronix.de>
In-Reply-To: <20261215-gs_usb-cleanups-and-fixes-v3-0-a090c9774d84@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=758; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=sXYK8o5CFIDr/+MG30AC+7w4FjIn7Gt/GHJD5PmACvo=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYshWVLxttEjXRaXd+CiXrtQS7RkdX46e+5Xum28p3CEwi
 fGR/KLdHaUsDGJcDLJiiixLf5xQFAh0KO19mTAJZg4rE8gQBi5OAZiIWBLDP+to/TT1l9xmLd3+
 cz1eRb1ly0hyWSb0c59OwVNh5R7POQz/Azac+26afzg5WHranvrLPfVXuFyuzfe+9PSyvunNrh/
 7GAE=
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

The value GS_CAN_MODE_NORMAL was part of the initial commit
d08e973a77d1 ("can: gs_usb: Added support for the GS_USB CAN devices") of
the gs_usb driver, but never used. Remove it.

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 8e8dbd1c0977..26d8ae3410f4 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -127,7 +127,6 @@ struct gs_device_config {
 	__le32 hw_version;
 } __packed;
 
-#define GS_CAN_MODE_NORMAL 0
 #define GS_CAN_MODE_LISTEN_ONLY BIT(0)
 #define GS_CAN_MODE_LOOP_BACK BIT(1)
 #define GS_CAN_MODE_TRIPLE_SAMPLE BIT(2)

-- 
2.53.0


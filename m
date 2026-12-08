Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796760806;
	b=XCGQwtMyc6HM7V1SFcpRHSQKuxH+jnzoUy+nTSuRRaPhdee7vADUm0nkYefjDDzr5Mnn
	 b91sQCD1lpJcaMDUe27Yqv/8C6NmZPAeePVdVOMN9xPhDAnYyE7jWVbgoJ2aa99vhrK+n
	 2HXxvK9pPvni+b6q2tpjj0QAt1ZKabicVk5vHrHuklfeVDTCMT+s4qT1HsTTXF2L4G01b
	 G+k3MUDKEGGewBwtlfJfBIAriQZB9Ez0aQ9+lJq8k1HT8Z4TFR+o/pLDiiTKpunhdlUhg
	 1Qr/588zHR6bWp82JXXIpOK2hpIQlwW598/sfK98Qf7FtbtYGBi9RSVfneRasNqSTmg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760806;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=4xGDS3sOK7N0dwnyumA17+9P+EORfma/R/MGRq3DmD4=;
	b=vf4EU/GpgwYo6ZEmyi6fEPCUFDceNv2wXRzESpBWKBK0cD47Gmncc+kMDbwKDYZJrIlv
	 yyHjL67F7rPNkLQds+SEl5PQy+7b8QE03NPsPZqs4rGyEORSjRry6+GCFohUsCnKnLXq0
	 kytGIFdAR06L3aycqXlQG4mYrVV3UodVoLB+SvAKbOwfa8KfmidB+yUIxE5OuSSohvaB/
	 NI5BHnhrnKPdrGbZ/DHmbad3wvxqdgJPBzfAwykON7rVPKJ1fEzvG150DN4b9RdxPl3nt
	 P7pue8HW9t0zcsrLQkcygjdjQRzyzXpXU0KYFOVGmNal47WwFW+mijrXD5NieL09C3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=J1VwPlwo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA981606A335;
	Tue,  8 Dec 2026 20:13:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA981606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=J1VwPlwo
Received: from pengutronix.de (p20030102af17cb00a0c5f6d9cd7f933d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:a0c5:f6d9:cd7f:933d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 32D1B200207;
	Tue, 08 Dec 2026 21:13:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796760800;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4xGDS3sOK7N0dwnyumA17+9P+EORfma/R/MGRq3DmD4=;
	b=J1VwPlwoMwvsH+OyBz9ob7hIzeb5SNc0ZvqAFSM8RnbC3Qto01D1aWtyXFZ5fauwcHIoAu
	9NhsBwJnqm8vXmQYrbcpCF4KHPyIX2u774gB/wEczvxfFoqOWDugxgY5SasCmQ7sG3+H1C
	8RWVTDRGCYvElQuTDM1jlnPGWtucENczGrxoNaoB4LXQpvwhH2Xr3qaj/iv4bJUNUSQQee
	l5HW+yrZu+KoVZNGE88W8TbRzmBJX9MjWP3YZz5gxWIF6jLyOsiGilFxrMWLjhOLlYTPm+
	8jkFlYuW9Znb53noEpg4rKchFTY4DbF36KwxAaA8m/DcP59997lf273v0TgIug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796760800;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=4xGDS3sOK7N0dwnyumA17+9P+EORfma/R/MGRq3DmD4=;
	b=OH7y9ts6pDlHfNPJCL2dF99OC3+oGAoF84Y5aTjGT0tHoVI6tWS6FF5cYKFXNTaFXK1iT4
	v20B8II66WcjczokAMS5KxmUdVyp4/dTDWjW1YJ1bxYb7X8kHg603x39dWS5N/H6H/wgud
	5peFxEY1B/B88FhKeUqQ1tlARS9twbVc3YA2We78tN2o98EMl6xQVrG6vGTUUhnT0LnZfq
	474bqPlwXMUSebbUV8s9EfQHXpmJuPL9+QzvWHmabZ94MVRwN0TWpkJfIIeCzfrsExL+9Q
	8ecqdSQAkH5uyVxXW9o50rJeMe2v+6jJlEJnfkVPV088ZU8oq1cCZW8NKLuiMw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796760800; a=rsa-sha256;
	cv=none;
	b=cdzIODnPQLKDozdfRqRzreaA03+08WRrICaDDh/UilM3dt4aHQ6o6A/NeWP+c64IxuDm7G
	CpBqviXzOzrGOXaXnjcX1G/riY5KHkbztJUnGgH+Q8Y686dlPXUml88zHXXtsND6zt1os/
	uTn4qfWqMfddT5w4hK98mJwdVycUTUaTEkJCDUyGKW7GiR/OSACY2Y93LLpQdSMwrBXvxB
	/8NllIauSg6PR5RNs1rx8jtCO0yO2xE1XVbAs5u5zjH29cGB4WpmYEtJYeVO86On48apEx
	Hi9MYcMFAKIElLItc8sGOX8OXsj+PHTL5PHs4/vfwGCM3Y1bSVWtpjr8FH9PbA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 08 Dec 2026 21:13:00 +0100
Subject: [PATCH can-next v2 1/7] can: gs_usb: remove unused define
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
Message-Id: <20261208-gs_usb-cleanups-and-fixes-v2-1-6425fe68619b@pengutronix.de>
References: <20261208-gs_usb-cleanups-and-fixes-v2-0-6425fe68619b@pengutronix.de>
In-Reply-To: <20261208-gs_usb-cleanups-and-fixes-v2-0-6425fe68619b@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=758; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=OQVCDH7vepRe3dVy+lidWrh+D7w55amnORLU/eDsOz4=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsiWSLleVN0w5+RRJftPT6S0Jvb535uj+YjhQfz64McvN
 0lwFJld7yhlYRDjYpAVU2RZ+uOEokCgQ2nvy4RJMHNYmUCGMHBxCsBEqnQYGW7nyc7+v2rW6Uv5
 krXPPV8+7I3/1t25de2RM5uezP/TLVzMyHCmkFFcNO4IX+PEi5kZz64pX5zesMdzQpe707Xk984
 Ms5gA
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
index cb2278142e1c..fb0cbf5e6bf8 100644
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


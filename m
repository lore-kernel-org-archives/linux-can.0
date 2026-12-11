Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796997964;
	b=jSj7MQR2dkF4TxXUQfzMo2/5YVnwX/Ph5uV7Z49PVvCQiY7ym6tpQYQdXz2I2rS8iWpd
	 Z42mr6W8tBSq0+TFnzcHjVDZdvqMFSitXCLT2dQvieBMYdci/I8EA/s6jF0Vb55HTZZjf
	 gIlZqTR2bv8o81M3dH3lJZLJ2AdU2rQe8V02DzqMJCqbFUfu1TlxaV9SGnXAVVJy5MSvV
	 gRh7QSJXnUoAAPlPl1mBK0hgBMnDyN5H1UUwJKVKNmV2w2Ro+EEFtJK+BMpRro7vKjyc6
	 Xm/T7wRF7fosEsFxYVL9y39bVz7FJGh2UlOhMcBUzdcfOefQVMf3WzRzO7dv3T97B7w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997964;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=GMHs6KWmi1ofnQzBtC93H5cRVOTwTWW4yq4jUFTSxFY=;
	b=A/gfFK+a0S4Mo6NlVjTphgaTwXjV1WP8zeS0C4wXlzxtibwmpemziJSLxZNL6CoRaxJ8
	 OX6b6tYUbATNyuKlP3M5Pqi9tXblAqSkfUQ2M5rb2lcUTQooXjRi8i8YCcAD1GBChwke9
	 AbYoUSRUQgG9YWG5YFZcjxbBfXMzV3HsHs8cmRUemOXm70fecO1FYmjshYMLt9FP3B8jQ
	 m8SUis56U3dHPkASzd6uXy7Ph6r4nv9O7Yav1NM6MQ5qrGVYnAZbheazhj1hfaQmiqV0N
	 Z0o28CkPmBXDUcrMUlO708OmCdvrMBIJ/lS46k8xIXunKFtq1TEO4DWmEmWxR9fpBGQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=f37znc2t;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A2DA606A6AF;
	Fri, 11 Dec 2026 14:06:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A2DA606A6AF
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=f37znc2t
Received: from pengutronix.de (p20030102af17cb000705791b5e148598.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:705:791b:5e14:8598])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id ABF7F202B2C;
	Fri, 11 Dec 2026 15:06:01 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796997961;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GMHs6KWmi1ofnQzBtC93H5cRVOTwTWW4yq4jUFTSxFY=;
	b=f37znc2t0K9Y5WqyXpU9v3hqCKdu1PcwkVetsoR6hN0v1psEm28Fwfg3Ji8GS8UOCF+dJm
	XndWNOwvLu+8lBwWOus+pls95mtZGf7XSapfEg4+F5F31g4+ADagLYh1JRtBVJXSBb7Wko
	gM4xJ0xlFQ8uYtQMPBggAKlGoe39pCFkpGWZ2JBTyIQAiiEd5z4bR6NhFhRgnYjWCWQ3H+
	5jeF/JMhtxothtg0i6tbdEyum77ImMLej2yygrbOTo1A1LI6SlQZ2HEFlEeAM08u5DKVCc
	nqAz3gpQS9wmb7VYOJomy/PbbkbMGgV9iau5nxDlunvtsAGg7On5RhoN7wTh+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796997961;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=GMHs6KWmi1ofnQzBtC93H5cRVOTwTWW4yq4jUFTSxFY=;
	b=Y7+npdRZi1ruWOwPO4jWSwufajeV/9zEfUrcOCeIPtxGaGFR0SgFK03oirIH5Hvl2Ejzif
	9Xp+DaEB9ClTNVLcPOgM8lL/40sY7rKza8NOIrFerOFBCqIQu6X7eu7dGWEudco8gExspt
	Ja3AbG3Dv++t03LZSAHSYqO//LvRWZx6Cn7CxYMyYep7zq781gds7sWXUypJ4eKUbUqfFB
	M6r3/O6T63MWrBWqwmmVIex84agFOlOKuHdVPT5WxYeRZUVRFIwSoFz/J/unBIQnxQfHFi
	wTYxxKg5OJ3CZipHhuDtMzZo5O/4Dl3QZ7xnETN4fmgi+hyO6cwBOVMcjyCdTw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796997961; a=rsa-sha256;
	cv=none;
	b=ZID2iuS1YfdOHIy8cxFgo7+aPi16uLG7H8xrFxu3DlTuSOMpUaopDbOlQZoqZgT72JGdKR
	NgamvAy6JPMnaYrDHVWxMgxRXbXqZB6G+PgqOEzw9ZCALDDhxXNYE1D92MpqycJeAUt0KE
	T0y1qlnciCOasZe66wwLgRPCohtNlW0Pa5YLpEGEvSPnQlfUxXv9NNVFQXi4ZHfgLSVcu7
	STtg3Y1fakSOqALcBG/Xz67LtTlDjnDnH67XqQhZ/7wAarloDyEcuM5KtONas2LXNcejwA
	qbeIZCp30ZbxS4LtZAyhpNYXvOpQCG6DpMVxDZrnzQ8QJ5pPckKkFtsPV6FDZQ==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Fri, 11 Dec 2026 15:05:50 +0100
Subject: [PATCH can-next v3 4/8] can: gs_usb: gs_update_state(): set
 CAN_ERR_CNT if device sends CAN error counters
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
Message-Id: <20261211-gs_usb-new-features-v3-4-7aa56a3ee16f@pengutronix.de>
References: <20261211-gs_usb-new-features-v3-0-7aa56a3ee16f@pengutronix.de>
In-Reply-To: <20261211-gs_usb-new-features-v3-0-7aa56a3ee16f@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>
Cc: linux-can@vger.kernel.org, linux-kernel@vger.kernel.org, 
 kernel@pengutronix.de, Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=1012; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=xFg0M4G/UkbXg53nR/kSeg4yM3NiUqQtD/AnxeckVcg=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsiWYXaqYLsWNpcp17A1UjLZ7ujE/e8d/q+amaHA1hdtK
 stmPvN8RykLgxgXg6yYIsvSHycUBQIdSntfJkyCmcPKBDKEgYtTACYis5CR4ea0LzubJtRWO2b+
 vl/4jjVvv6afAyf3evdv+bYGFSbGfYwMC5tmegmGOb45tWA1s3pRdMjN/sd7FhiJ7v3P0Otorze
 TAwA=
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

Some gs_usb compatible firmware send the CAN error counters in CAN error
frames, but doesn't set CAN_ERR_CNT in can_id.

Fixup the CAN error frame by setting CAN_ERR_CNT, if RX or TX error
counters are greater than 0.

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/gs_usb.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index 922149f6df03..5099aec01ab5 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -524,6 +524,10 @@ static void gs_update_state(struct gs_can *dev, const struct gs_host_frame *hf,
 
 		cf->can_id = le32_to_cpu(hf->can_id) & can_id_mask;
 
+		/* some firmware sends CAN error counters but doesn't set CAN_ERR_CNT, fixup */
+		if (hf->classic_can->data[6] || hf->classic_can->data[7])
+			cf->can_id |= CAN_ERR_CNT;
+
 		/* clear CAN state information, will be set consistently by
 		 * can_change_state() below
 		 */

-- 
2.53.0


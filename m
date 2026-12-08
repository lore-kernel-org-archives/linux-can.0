Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796765522;
	b=ClWQuq67FTGezCgMTLM725X6dTA2MlP5eISqJ4XtGDvI37qnQ8e2trrLk5kZtP2vxWdU
	 j+r9nqBzLqu3fuUZ7XSaAq1xWmcFY/sFKsVrfo+U/4cHLRMKRtnlhNDNYUBRRtOxICUAP
	 b7YgMzvGGZw+pLUVf0qcFe4n9VOSz8Q0ZtaXtjbA0GI8v0t3bVUOH8uRWQoLnmkxDp3Jr
	 7qBklDBgezzkg2Zh+h/NEhrncNREur1lR31z8J+4qK/zNnzUpr7ywpb1TiJMszT0Rqa9X
	 NEdGFUOa2truBE48TFbgHCtE+KsugCfn9cdY6XzOkVagoHLO0A5fm47nCaKrqM1xLrg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765522;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=uYAAQv1E16jSN+SMfbSvOrBulDG/abVyXQ3ux3mHae4=;
	b=lVBlO862HRod2i0VCTKmwD47eC3lK910Fdb7U+Slry8Kwx8q7KlENSad9PCHg3FuPlMc
	 LLiKWo4w+f4OJgsNgRBfXEntogClDBeel1XD6FU37u1kvfF8TfHZhx96CINN9fWr+5SAX
	 KUmtk5G7MC6435VIQwFspIKkAGL11fUtqur+tV9SNNAb1FsiuPoqYAdZ5iT2au52EOT8Y
	 nWn/2n7cUWYbtXlLVevPDIfeVQH39kUZ+G4hKbBWEKn7jkjOUkvkl5ATWl6sIwquJquOX
	 ew2MfMcA36gK8VEg9OkTmsi7uZWQeHSJ/g/9YVCy2IZJNJ5uaWycsVdeIn/90c3yq3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=NsaVuKTx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A608606A68B;
	Tue,  8 Dec 2026 21:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A608606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=NsaVuKTx
Received: from pengutronix.de (p20030102af17cb00a0c5f6d9cd7f933d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:a0c5:f6d9:cd7f:933d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id A3060202490;
	Tue, 08 Dec 2026 22:31:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796765516;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uYAAQv1E16jSN+SMfbSvOrBulDG/abVyXQ3ux3mHae4=;
	b=NsaVuKTxgYAbGibIdUyh5gdtt7oSIhGsyeVKg5YtlF75etAkS2ubZ04H0DjB3b3ieEOZt5
	QCVH5qpI65oMxp2TUjz6Ao1llfpAqjMiZPmlQxI+Nmf64XPFm/TiRyMQf7SxVhM71iVoly
	62se2M/DaIL24h6dwDmIDMiO1PseudgmzE3/fUBhHZlfN6i+xk6lW/hRT3jlDVRIiX/hIE
	ZFCJBCITuN1n/r0eMeuJaEBoIPyIQ2kAffrkhTAJGXX/lhChJ72Se68TffzZZk1CZL3TvF
	+PCGon637Z8xcAlMBXQWys0hJtlhK+WXk1kF/9Meh7gvITEjHqc5t6mip2mcXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796765516;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=uYAAQv1E16jSN+SMfbSvOrBulDG/abVyXQ3ux3mHae4=;
	b=EE2XnGQ1qFMW2qljifh9abeMFwYzPCsA6+n0XwFdlUSPb3BHTe/aEgg5vON0ub02D5fh6u
	oRETlrWGS2MZq5X+MyBltEbtzzoymcYkpHZmPeDtT/fIAxF6i5xeG2VoB+/3ic/B/X8DQ/
	dgGMDmEenkdyv8u3COpTGnBdauHHk8tcY5GcUegbVS7sDI16fes1PivDMWfE7uJmgBfQcQ
	AqEW++QK4+h+UWNBOPQYHeTIcbK7tSyv12/eqvp9xI4iD+gk2zPvoD20UAowkfEnimFfpW
	Av1TIsXuZlFSFc0ITe28jwYQX/Cb7C200mFCiu/NPsZlrpRZPcuLsdnMhNhtcw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796765516; a=rsa-sha256;
	cv=none;
	b=dxyGkZ4MMcpQfABkl9JqmfYGjM6kCUUF8KsD7YYM5bpQBdzj/SXj9MDtQZJKHgLKxT4oPq
	PYQrI+pdWTHWe4JhWGPZ7k69sx/MwfAE5Wosq/tX1x8KZPZIA8fL95/jDaoyKB4F9XSctA
	PTdBzjBEkhwYGLQ97EY8x6U4miBqN2P+ZbQjHEVje9TBft0bqVWd6FQzeD5SnsBhmBizye
	CyaOHG1hDFdza/All0ylUlHusy3R75LAlAMAK5c4Jwt/+B2ilAl9HSblG3KDbVHcPeObUm
	O1nJJNi7SFpLWfFXFQwlwQ0velBbikbSKDo1n5bhV44rHoJL9b9RQGcpcYsfCw==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 08 Dec 2026 22:31:33 +0100
Subject: [PATCH can-next v2 3/7] can: gs_usb: gs_update_state(): set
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
Message-Id: <20261208-gs_usb-new-features-v2-3-11a4a1c62dc1@pengutronix.de>
References: <20261208-gs_usb-new-features-v2-0-11a4a1c62dc1@pengutronix.de>
In-Reply-To: <20261208-gs_usb-new-features-v2-0-11a4a1c62dc1@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>
Cc: linux-can@vger.kernel.org, linux-kernel@vger.kernel.org, 
 kernel@pengutronix.de, Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=1012; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=ZPMF0X8jrb5UBciDDA5amrEgK6l5ovPkvAZL3MALp3I=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsiWKLfsMKi4t7XwX4no0glzVmxyfSfxd5fpy7saG+ZMt
 Io5un3GiY5SFgYxLgZZMUWWpT9OKAoEOpT2vkyYBDOHlQlkCAMXpwBMJOkDI8O0wzKl95/1iG1P
 OafGuGqnT01jj71dR3yiZtiV7zsYH61m+M0yVVp47W1ekx2hl80rH4i/r3kdpJG9XjUn/03gL/Y
 mNR4A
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
index 242de037f39e..36c5025b3c5f 100644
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


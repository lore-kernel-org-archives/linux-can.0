Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796123350;
	b=Noh9OUtsS6dfJoq7ApwLKvG814Rj7aNVtSDQuLjXoVjOnrAIAQl3sEjWylbHKgwNyx4w
	 +PQM7zKcqfuW8eeT9pVX7l8UjLlT0yxtZLQAuAgQ1CKuqG/zpQTPQX0T+MIKZD4h+Yfhs
	 VSuEgDviQ3o82imQPMMMJlJJN8unrpbYRPpaJ7tRpOqWi1sAXtpwwVjn64CNBmxfsWoIr
	 IMEP3vLvtaUiQk7hXTShcBhqOw4nRoKd0NQAMYd/8LbqL0XgBiHl1N4b9yoLUKsjE7OoX
	 gd48v1u4r5KQhL+b47nqHSrfur09L7aMy4zxLiZQXDuoPpY0IEFO1M0OeEbcV4xM9YA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123350;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=DzkyRfnuzDo3T4W7QIi/GqcC70xjIMSKywk/QZMSu+k=;
	b=JFFMuseIa6CUcKnLtmZVq5Bokz1cquHYah934j8IbBhEmxowsS5q3eRMtNbyrBHf9qkC
	 4fyt3CPS3/ChNbhs8aYoJLBQkrrZT6f7fhLkkI4+4UfKcAicU5JYcCShOniNbhHJ+ef9r
	 tN8SUiCuMbbhrfJxz6R0XW9ljMjmv5sKY2K7JtrSu7LWLkX4gzN7H0ubdVkkQ5TNPSwrE
	 XXsTf3ZmNquJZTsCv7rTRpiv3jL8UJZWIvejoRh5La991h9HeRFvXFdSpGseU9DnbYpqZ
	 dEp9iIfF3Y7mRieQBXYBqK4kuAUxcmkMgH5rtSsJrygwOnoIjIeUUbenbryJ2L+2f/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=VPzzlgTf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9833C606A32F
	for <linux-can@vger.kernel.org>; Tue,  1 Dec 2026 11:09:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9833C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=VPzzlgTf
Received: from hardanger.blackshift.org (p20030102af17cb00d5d3014791167d95.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:d5d3:147:9116:7d95])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 48C8E20285B;
	Tue, 01 Dec 2026 12:09:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796123345;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=DzkyRfnuzDo3T4W7QIi/GqcC70xjIMSKywk/QZMSu+k=;
	b=VPzzlgTfwOxDnJpxbiW4F3rOU9P2m7xjVwJBuo0+F/1H6ofdrdSFECzzLcvN4swG6OyuxZ
	Viqd7FFp2ajupYmaWSO+blqSFHBPdT/BJieWndJ8j/o7KXe161UKLTgLy0wDUB38rioCDF
	faDKv0lMmmzoOExCSV0Q+ndzWMNBLpy76cMg79pvPE2NTkLwcxV+b82MlYrIsdeMgcPUl/
	gflvwcnw5RAmtM2k4PqCw551+H1CKSqTG00McLkCikTZU0B25lIiRvG1Faj0m8mgAbrT8o
	CqPz8lSwANcaZQxHnV4VtUlZwYjb8NvOKi7pND0ydH0uExByasT0pTeQrRnlRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796123345;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=DzkyRfnuzDo3T4W7QIi/GqcC70xjIMSKywk/QZMSu+k=;
	b=PNQuI2ao9y2aTuj4s1daXo2Q2Q/QJHgouC77oKmTjjdCpNY5Dwri2pzuP0YAtG5T4SuML0
	uyqplW6VcPRzak8fbU6v6xrvOYRnE4R856CBOWEvGLEQG2TYvDfhDJVU8681ZUHXpCRDC8
	8MFyhmVYAnRGl6scxQ8FMdUVgFrKEeO0iboo1n+QpMX5pNMJnJhKfl/VOcyZyivNKr+C1A
	SiJVNuC+yl/OQKZdmXR+Yv0O0f+3H6DdUm0ICJ5kYIgGe7cRSt0ATv2QfYuBSNDnHla7mV
	vsF4uLvLLjSf6CQOQG5bAMM4eKBxli6pqYFf83VwSC3N/ISIt393DmLAy46QYA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796123345; a=rsa-sha256;
	cv=none;
	b=ELCcBQ5Y0G7KDEqP8lcSUoeCmlVrEG0xk1cmDG3F+gO2nC3V8xWn7mV3UAB4D7PB/yrtRk
	XEZWP62Sc4D4QeMLAdhYtuIHiVtHNoRjnqs36IoMzaU7e15BtXLE7sdyo3xO8Y0t5cqNw9
	xzy/nX+Ealcsb1b6hl+Atn/VHzDWtpBeHPavBjo70F39gejlprpq0L4WCTrDaAG/SCHTZ1
	6WikG9GWT4H7Wkx9uOH/n9P5ulnod2bnsg45Q9XpzMBBNkguLU5LogPxPdknAk0r6Wv8bp
	t3e4V1P+l+ge13BAgAtiipLIzFh/Cu3DkXWkNEQZ9A37XOCOrKX4oyqVmr5ZNw==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Tue, 01 Dec 2026 12:08:51 +0100
Subject: [PATCH can-next v13 6/9] can: gs_usb: add support for context
 analysis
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
Message-Id: <20261201-gs_usb-fixes-v13-6-f28c5cf468da@pengutronix.de>
References: <20261201-gs_usb-fixes-v13-0-f28c5cf468da@pengutronix.de>
In-Reply-To: <20261201-gs_usb-fixes-v13-0-f28c5cf468da@pengutronix.de>
To: Vincent Mailhol <mailhol@kernel.org>, Peter Fink <pfink@christ-es.de>, 
 Eric Evenchick <eric@evenchick.com>, 
 Maximilian Schneider <max@schneidersoft.net>, 
 Wolfgang Grandegger <wg@grandegger.com>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-1b309
X-Developer-Signature: v=1; a=openpgp-sha256; l=1468; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=l7E7Eiod8uYZV36DItajgRy4s6WzFD4kBRIIW3CYsGk=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjmW3VSaUYd/4uJVzLC6r5tDVh+b6aXPm/h48u+gXcfm
 N2NU1x/saOUhUGMi0FWTJFl6Y8TigKBDqW9LxMmwcxhZQIZwsDFKQATSVJl+M0q+I5HuVliP5+/
 oM7sxP45074eN9488VfTJj3HGV1r/IQY/jvNMxYxj3/LdPDchurPed4/+NxcdnLfOea9Q/BPlLb
 CXnYA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

Enable context analysis for the gs_usb driver.

Tag the hardware timestamp counter infrastructure in struct gs_usb as
guarded by the tc_lock.

This has been tested on Debian testing with clang-23 and clang-24.

| Debian clang version 23.1.5 (2)
| Debian clang version 24.0.0 (++20261119065354+16721c9d8e82-1~exp1)

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/usb/Makefile | 2 ++
 drivers/net/can/usb/gs_usb.c | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/net/can/usb/Makefile b/drivers/net/can/usb/Makefile
index fcafb1ac262e..b2e1539f1d52 100644
--- a/drivers/net/can/usb/Makefile
+++ b/drivers/net/can/usb/Makefile
@@ -3,6 +3,8 @@
 #  Makefile for the Linux Controller Area Network USB drivers.
 #
 
+CONTEXT_ANALYSIS_gs_usb.o := y
+
 obj-$(CONFIG_CAN_8DEV_USB) += usb_8dev.o
 obj-$(CONFIG_CAN_EMS_USB) += ems_usb.o
 obj-$(CONFIG_CAN_ESD_USB) += esd_usb.o
diff --git a/drivers/net/can/usb/gs_usb.c b/drivers/net/can/usb/gs_usb.c
index cfb9d89df3b7..240609c2ad56 100644
--- a/drivers/net/can/usb/gs_usb.c
+++ b/drivers/net/can/usb/gs_usb.c
@@ -340,7 +340,7 @@ struct gs_usb {
 
 	/* time counter for hardware timestamps */
 	struct gs_usb_timer tc_active;
-	struct gs_usb_timer tc_snapshot;
+	struct gs_usb_timer tc_snapshot __guarded_by(&tc_lock);
 	seqlock_t tc_lock; /* seqlock to guard access tc_snapshot */
 	struct delayed_work timestamp;
 

-- 
2.53.0


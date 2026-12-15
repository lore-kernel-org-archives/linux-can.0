Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797335611;
	b=rBL4BPQJVuWNT/DCEDDPqe9EEiQg4gZVfA/LgqD7jlboHI+ynUQmWfT1EqdeJrQFXbbJ
	 J1GQ0wOeZ0Fi3jdbNZXnZx1peArQUwDGH3Smed+cEnmdELvXNsJjDtkFWFdzndG+MqXWj
	 elfu/IixuHeSw3sPClxkwN4a5UuYymtjjuGmCkWvtrX+Glq7iYB+HzO6JvvDp9/LoxYfK
	 vz1W+6LRasEe3D1QHoyTwCqBEnNwRIl02fowJXyGtdqV4GZOl/p0Cedz8G+aKfv8JBt66
	 xxsfxf65OAjVYjqHbfP5h+3rCH6Qj8av5QnhDRCb7RDmmAqGt0U9muv8anPS+0tUdAA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335611;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BQOcRt3EC7vMH5uLf37mai5Qcpo2bBxLRM4RLjKSTcA=;
	b=LZsIo8brrgKK5aTaPP2QvbsSQYag9m1WcjsdUFQyzlHhZPrI+XzIm89XiijOYUdN5cCM
	 SApML29FRVOswY87LQdFASpXwvEvRZTOY7Ic+RGU3UG3BV0nozzqgVxqN7/WBsHs40/qS
	 4/RYgXQQDE0VhaAQPb0WJPbi9P4BpSPdViz6ijuTSAjok8a4cQRY5i5BqQ0z7n+keNJB6
	 bYyBz75vWPg6sPcfLWXpvmf7j7Ui4xxEIFUFj5tU0x+PH6fZUcgodcCQdZHSOjTMJqiMu
	 /WBhgYWnMBrhR8x8MT4NWWn6W4AeQLsr7BxIRKmIKz1EM9RQXDuM8QNA8SJ4l/F/Miw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=P7R6yBo2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE0BD606A696;
	Tue, 15 Dec 2026 11:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE0BD606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=P7R6yBo2
Received: from pengutronix.de (p20030102af17cb000aa232f5763dc5d2.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:aa2:32f5:763d:c5d2])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id B2C4E205C76;
	Tue, 15 Dec 2026 12:53:25 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797335605;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BQOcRt3EC7vMH5uLf37mai5Qcpo2bBxLRM4RLjKSTcA=;
	b=P7R6yBo23VZ+vHwU+VDLG9Mf1K1Cghdy1gum9xog43C5N3qLxn42Z7BZCX/LYdJVapTfus
	co3m2KqAZqSnKXQfuzZ3130he0FMfaSQWbxHfNQIQgQo/MEho2Hb4hhHyChPzuIiYNQYZ3
	BKWJpZ+Y5aVuWOti43ixix18lqp4nFN6YZgN4H/62uB7fZZsjXNh8lr+ZdMSzWjBYTo4zf
	b6oOQ3n5JtU2JGW+UnfA+37nc/RL82J77h/v8GlI1laHqbLZ0Udii4ZVM04LljDCqrjGCg
	XmGLhE01cLGMLVqplj4ooCypUND45gACzVhPp7essS1UocdVmz8JNTJ8pje5rQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797335605;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=BQOcRt3EC7vMH5uLf37mai5Qcpo2bBxLRM4RLjKSTcA=;
	b=bcgg8qd0riZveh1x2Gh9tsDPoV0K9oHeEDvkjE2V3eBXni+pmf3cghKm9lIOOPwQtcDhg/
	C6f0IOvX4CTwltUAuOjM8ZzvB6Qa3CuMBimNkXDiGkCB9i/8Rgyka9LaGNyuwdPvrYL/gO
	kZAvAI2FBAOvJuU+NXEKDjlhLir8cnjosJHhC5M/Eg7Ir2In1bl35yWaVrMcnxZe7CmevF
	4XV4S/if9eIYMhuHE+PcTf0KRl7rBMMTUETrPVAHEiBnV4M9LwVr2D43clZOjTJxOYKg+p
	rfL80bVxLk1BpYd6EfDGWoYbPrE1ZYfLUrbCq/7a12SLHF/mNUGrsO4mRDXXwg==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797335605; a=rsa-sha256;
	cv=none;
	b=FACrJug7MHKh6M+NrcEhNfpg4qcBMiJecBkD5JYgI+OqmaDF1037pKfC79i+5+uaWnFOd1
	gGW+HnCZn8RmKhvu15CEw3v9MTw6khATFVm4EuaJYOhONyZjpqGSFTXhyQiGA//WVB9zSt
	nq6EapsFCf8IQicIKSwuCTga2BlT4YxMBbLTnb1C6O2+JKaFEmYn9/IVQMjDgXDROlkR3Y
	DGGz9/pAztMoTlqBppDyrwvnSQJvpOeEepqCj+310cU27cCd0mjMJgE2LMFgSGekHMXnJ9
	27LEuHckYreZQdsL2nE+4QrrXuDzU1pf+tkaEhK0cPeDwqLfEoZGYHYCcKBsVA==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH net-next 09/15] can: gs_usb: remove unused define GS_CAN_MODE_NORMAL
Date: Tue, 15 Dec 2026 12:49:40 +0100
Message-ID: <20261215115321.429216-10-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215115321.429216-1-mkl@pengutronix.de>
References: <20261215115321.429216-1-mkl@pengutronix.de>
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

The value GS_CAN_MODE_NORMAL was part of the initial commit
d08e973a77d1 ("can: gs_usb: Added support for the GS_USB CAN devices") of
the gs_usb driver, but never used. Remove it.

Link: https://patch.msgid.link/20261215-gs_usb-cleanups-and-fixes-v3-1-a090c9774d84@pengutronix.de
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


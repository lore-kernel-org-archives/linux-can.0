Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796760803;
	b=UStct2zTMzBD9eRpXUZe5KVOy3t52sThJa9qcuyt9liRzEF4dgPaYBU0oH8G673Xllrn
	 CZIp+mUs0OE3AxIJHI5DAIFIqs+TnwHl43XW0VloL/F51ThC8MU8dYYOOv+wP3MgJywdr
	 agqJygY0TDQoYqYHGb1kmml6FEqrcKPXOxvAV4p+oNMpxzYEKueQmkdrWjA7Kyh30gR5t
	 rIu8FP2sjH/QVlPXl4D9T39kHcxeWTsYuHeeMXr+l/87QlAglsjTlAYgDVYWVtk2C09Bw
	 HEkzRjmMex2FaZdEFx/mmR55F3gmVdq8RRJVkqXM7H0ELJMiYElmt+breRY4+XQ1lYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760803;
	h=DMARC-Filter:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Q8n57FoWtMFd6mj7HyMG3vUWIBZR3e8gZ2/s+gt3gdI=;
	b=F6JRdNbBr3XaP9Ia7fpXn+xllJEQHfkGULhL0vNl8dgIrdsVqW2GabcAsnXV9E4JMspK
	 bqTah1CAgeEKMQvemgeXiPe/z7J+nelj5mjo3Mq/QZUhCB9tjhEBAS7pKdUDcCi26y2Ho
	 41AeFG2w4LQ5o93sFR3OgtXfiTn9YaaQaqtHLpPv9ookCLx+RcIWBkNWnaL0ipDjwzrhr
	 IlGc0IcOxJuFuvl3HAoLU/nAlwH8XTEubLFg07XiEmfdrHgLrYfBkmSV4S7cuU5jSKlAf
	 viLHDGkl2CuI05HtTLSBot9ufsEdzbuJXC8brLEIFyToPX9oFe3ltsbGTp/70+Hp7KQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=bPvFhI3a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43886606A31D;
	Tue,  8 Dec 2026 20:13:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43886606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=bPvFhI3a
Received: from pengutronix.de (p20030102af17cb00a0c5f6d9cd7f933d.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:a0c5:f6d9:cd7f:933d])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 0810F200114;
	Tue, 08 Dec 2026 21:13:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796760800;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=Q8n57FoWtMFd6mj7HyMG3vUWIBZR3e8gZ2/s+gt3gdI=;
	b=bPvFhI3aO8dHdnSfGqSPmiesV9FC3eWvJLoAL999SGQ10ft80k8ZR2OI2VD1WGdDuvs70r
	FegEzBICuyRgZTBw78DQiQQ18OzyLLisECS+Q1b64BQSbjRxE1Uk6tN56tN9EN88Cjb144
	7qG7y2jzT6ohBqLSo6E9Iz3MYu3uFwJ6aScLYXh/USVN87LdWlyAZJVvyCbVeXtg1gCjlF
	HXK3p3Z4xkIX+K1Qc2opGYnjUksFAJSNmcUyNThbeKhou/YbZk2FnaSLFXS8kg+NrfyRi7
	Of6ox0k2MROn2xqYF5KqXoAeq6CoV2IkkJ86TV1C90+/d0VM0aS3wgqGre+eRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796760800;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=Q8n57FoWtMFd6mj7HyMG3vUWIBZR3e8gZ2/s+gt3gdI=;
	b=KcHf2mnkaK3O7HFA9HeBb/pYVgTBO+UB24ynXrCTIFHrgYqXeDrW8TwFHvErj+gzf5vNDm
	X4AURuzy+xhAZqHE1QqKyZ3Ih2hzyWJE9A8ADIuEfbHGVFyTyapAyjUFnDMWsOMSDkbaOY
	8/kH0yaVNdRPD/RyD5Q/UC+Umkfxf3P0kI+GwIXlktLOBclgT4l6uoxXxf+y7iP15RU1RR
	LLENfP5phRqMuq68vJT0WNW1ILz4jBWxCyd/WtkcUWlv/uj+LSW5p3374F+H8GiCHfdhT2
	HskemljRmGFZef8zJMOx/XMUn8xrNwj9VqnZGjuVAurqA0xndzia733toS3jXw==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796760800; a=rsa-sha256;
	cv=none;
	b=B7Mw5HWYhhW/mynKymdNBFYsmXXyS7y1cFCTC73voTl8svHQHir/Oc73AeVbUYUs+sReqW
	dWjcrF4TeyNn6JWy6Zfv6M0zsRaU8bZbF6gyEl2cnOK1jTu7lJHtBLv//nem+/B5LIf4Wt
	4qJjuU/DhtyOS1jureYWs4NIvq62XM4D8GhKvUKKNwKi1jkdazauqBVVl+PqEHA3JX84CI
	CottfCzJoXhGqctGt1HYpRF9+hVR0xIVqxzh8kb3INf6VIsmhSxXjzUrdHGnfYsiHqJySw
	3r4Oj+OrXf9/GJt1WIiTjWbusJMrbArTOzMy6ivllZ+UrESTnf3ZzYAPvHZpgQ==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH can-next v2 0/7] can: gs_usb: cleanups
Date: Tue, 08 Dec 2026 21:12:59 +0100
Message-Id: <20261208-gs_usb-cleanups-and-fixes-v2-0-6425fe68619b@pengutronix.de>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32Q3W6DMAxGXwX5et6SkILgau8xVVMSDM00AssPo
 qr67g1QTbvapWV/Pse+QSBvKUBb3MDTYoOdXC7ESwHmotxAaLtcg2Ci4oyVOITPFDSab1IuzQG
 V67C3KwXUpuaqb7ipqgpyfva0N3L8A4xy6GiNcD46IekvMnFbvc1ebIiTv+4aC98TT6L8h7hwZ
 FhrqVklpFR1/T6TG1L0k7Pra0dwvh80Tz8pnxafMloFQjONo41t4SjuZm+jsg7+3p3fsDnwkqH
 +1TjIs/JR4Il1vTw1ZcMMbxeRcfcHu7XsSFEBAAA=
X-Change-ID: 20261003-gs_usb-cleanups-and-fixes-bc71af91c666
To: Vincent Mailhol <mailhol@kernel.org>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=2265; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=ZKtZbKtkgH6sXMyBXr3IP4nv6Fx/sV4Q+3l9hYoZbSo=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsiWSLnq/CRj6pPqqkwhD+UajufMCjvTDiZdUBHO+OIW/
 vXyud/LO0pZGMS4GGTFFFmW/jihKBDoUNr7MmESzBxWJpAhDFycAjCR2HxGhl3HltXfPnnY4qSN
 99OnlodfBwuqb+qfE7ZtolpqpKrUticMf/iz2bK1zuY/sdzxKCaq4nvD/W+zHY7y5Nv76i36dDa
 3mAUA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

This series contains all the cleanups of the "can: gs_usb: implement new
features recently added to candleLight firmware" series [1], as well as
some additional patches.

[1] https://lore.kernel.org/all/20260720-gs_usb-new-features-v1-0-427a8013c380@pengutronix.de/

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
Changes in v2:
- patch #3: new
- v1 patch #5...#7, #10: upstreamed with can-next 2026-12-01
- v1 patch 10: moved to change-id: 20261130-b4-gs_usb-fixes-part2-50df459390c1
- rebase ontop of https://patch.msgid.link/20261208-b4-gs_usb-fixes-part2-v2-0-8ea2abd349a5@pengutronix.de
- Link to v1: https://patch.msgid.link/20261004-gs_usb-cleanups-and-fixes-v1-0-7b4b06244a77@pengutronix.de

---
Marc Kleine-Budde (7):
      can: gs_usb: remove unused define GS_CAN_MODE_NORMAL
      can: gs_usb: replace all GS_CAN_MODE_* by GS_CAN_FEATURE_*
      can: gs_usb: gs_usb_probe(): cleanup new CAN channel handling
      can: gs_usb: gs_make_candev(): reduce scope of variable bt_const_extended
      can: gs_usb: gs_make_candev(): sort evaluation of device features
      can: gs_usb: gs_usb_receive_bulk_callback(): reduce scope of several variables
      can: gs_usb: gs_usb_receive_bulk_callback(): no need to assign CAN_ERR_DLC

 drivers/net/can/usb/gs_usb.c | 114 ++++++++++++++++++++-----------------------
 1 file changed, 54 insertions(+), 60 deletions(-)
---
base-commit: 32f501970f1d0449b2f30e037de77afc8adc0689
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git main
change-id: 20261003-gs_usb-cleanups-and-fixes-bc71af91c666
prerequisite-change-id: 20261130-b4-gs_usb-fixes-part2-50df459390c1:v2
prerequisite-patch-id: 3572d58d64be2e580332c265df33305ba5435e52
prerequisite-patch-id: 7daf6bf6a08fdd529cc48da5d882dc401ee915c6
prerequisite-patch-id: 7396234d50f514e5546889b97c50ab785044d24a
prerequisite-patch-id: 03942470970ba60e8457b38a2469ec218cfba7e6
prerequisite-patch-id: 09bc169dcfc013c3639889ec401e1686b99594ac
prerequisite-patch-id: 208706372bb797d663be095174e4eaa62946c264
prerequisite-patch-id: f84a1b41041666d8f3ff84a09a44e203454667c3
prerequisite-patch-id: 297e0f0b225e42571ae03468040c82e1c815972a

Best regards,
--  
Marc Kleine-Budde <mkl@pengutronix.de>


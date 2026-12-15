Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797335608;
	b=2qjPi3NYwuaCcpbL3e/MjGj17MjIAxB8asW1GycGSJv67vMlfW6ZrZR3MGMhTf5pospl
	 +ZavhZ2hYf/agCp37XUQiFXhkA+VQan/YX2mMuN0ZST6Z8WMlESClCXtZx7MmTjYb/XFs
	 mnp8eeUHSLSSFHaD1uuqU4YLI2w91GKRoXFER6x8IDrtjHjNl1XY9zc780FiVgxd/S+fE
	 ZIkSR+iQqA9JjPB2ySitGehhvAbI4HCdigbmr+5tnbPMPGcRsnQ2YxmuU2v50ABlCkkGz
	 Ytz0nyYfQEcHxYwNbG5HkbuZYdXVk/GeJ/eDuVFGKocZLc9g5pVs0/giOpM3YlFB/+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335608;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=UGE8rXBp7AVrfNncrPKztzXleRIzz4N93GspZ5vMY68=;
	b=24vf6gsv3EeyIGRxsQVsz6WK/wQtSeHea8FNvXeWjwbfEKFOGSaXO3DzHbEys24DgBxm
	 NlWHYCDHh/d82R5CX7KrhLxQuOaspPg4BhpMmpuVc+yj9gM0NgkzedhewGcpsHAQlJlc0
	 Y/2oswJNZ3YwSAKspjxxka4q2X4R/MbQGwXaOf84GXE8yBnJPKEaGm/jG1PQG3IYxhDrs
	 x3lWJXPlb+ol1q0DqN/gcCk/gw/Viip30BD1HtFfszP/JspgjJlweDC3w/t1W1LlgM3WW
	 LwTGdPBMTBKUnoqQj0ouxt7OScMwc5InaVapJnFI2UwrUKfO56YJ7RD/8FotQZFQPXQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b="Y75VBu/H";
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C26B606A33E;
	Tue, 15 Dec 2026 11:53:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C26B606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=Y75VBu/H
Received: from pengutronix.de (p20030102af17cb000aa232f5763dc5d2.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:aa2:32f5:763d:c5d2])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id C0B94201F44;
	Tue, 15 Dec 2026 12:53:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797335603;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=UGE8rXBp7AVrfNncrPKztzXleRIzz4N93GspZ5vMY68=;
	b=Y75VBu/H4tYK3PxYTjL4gVosk7E3YiZJXI6CfLch39yqvBb8zyHqOl1IuNXIL7UnsIBv6j
	CCDfGEAwgWJztQkO9Wc5CbsSC7swcGXiDtPfmvUU+7WIhbHMm97XCnvKeiVlrMGSWhKCm6
	vIx3t4IKShB/T3fQ6DOoJ++NmXLSLlPb7NkEYF4uuObeB9gEh5Um29X8sPKZBGf56liW1A
	vIQ92SXw1j8s1vLqEgT7e4iOlxyRIy93xwQSwgEiKVNpwyTBKiDivyfgiMpMGd1mB1dEOU
	qCw6lrl2SKpRpQ8mnLh8f/6H0H91pwV+1QHjk99y0nZGbLyihl1awAAQiKeupA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797335603;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=UGE8rXBp7AVrfNncrPKztzXleRIzz4N93GspZ5vMY68=;
	b=JNXNaFhKSJIv/CrHXl7uVuP6MCu2ISP3LoIHtzF7r0BAp2RnjRPW7nPxd9tt6Ny+R16gk2
	NfHkW/iuLyiDAeBPYrxJc7vbd361Je7N2a+8fs7R2agWjP5SPxYISZ2Cyfqf65Xn7Ao14W
	Wlk3xlqKLztDEaySd0AkB6ecy60AZ8mek/oaQglUnPfvjlsDlXPHeLaz6+neepJDaI/q8E
	Rt76p9JwbNGOtULZrWcDv5Wnu2D6YWWixQIT2k8mujU3T7P3EomPr/rL49Xj/rCpFSkRM0
	9vtVYEwvITpNcF4pxCR+iqd7CLKRV8K6xWaVmzos6Aj8QdzVfUsBvIumgmXAEA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797335603; a=rsa-sha256;
	cv=none;
	b=O8ZGWNZQfAUl8nzgSJIu59aSyumPGSYLJ0ang/666BKJWtTRP9Oz8Cjy9RqNIzHXf6+Nfj
	D0jBiLy3VJeFZ5+PJZBtLWuWmyycOaMmu9f10Pn6GvsM51vke3iUjgebrFLpPbF+AW6v8f
	9BVyfE4LsI2VBg1v1z8dkDan7WKPa8rbX4/klmAxEquRX8vnFkEzN9J+8NcvfOjUrR9gbI
	5S0CJe5Nmh7em529YWkCKE2MA8PLAUotkXzXlNv50xabL85vzae3ZqyOTJj3OPSth7FxNp
	OOkk9EzgaAorGHGX58O+S2Y4OLOVUp2/fFiRT75C6qwZOrLDAgzsGi5EFHu+Tg==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	socketcan@hartkopp.net,
	kernel@pengutronix.de
Subject: [PATCH net-next 0/15] pull-request: can-next 2026-12-15
Date: Tue, 15 Dec 2026 12:49:31 +0100
Message-ID: <20261215115321.429216-1-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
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

Hello netdev-team,

this is a pull request of 15 patches for net-next/main.

all 15 patches target the gs_usb CAN driver. The fist 8 patches fix
issues found by LLM review, non of them reported by any users. The
remaining patches are general code cleanups in the driver.

regards,
Marc

The following changes since commit 8bfefbc8a65696fc8ce2beb5b981bc3bfb298a7b:

  ppp: retire BSD-Compress (2026-12-15 10:12:28 +0100)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/mkl/linux-can-next.git tags/linux-can-next-for-7.5-20261215

for you to fetch changes up to 1a09fbd5556ba2b8915762e1187cc6567d928d94:

  Merge patch series "can: gs_usb: cleanups" (2026-12-15 12:43:51 +0100)

----------------------------------------------------------------
linux-can-next-for-7.5-20261215

----------------------------------------------------------------
Marc Kleine-Budde (17):
      can: gs_usb: gs_usb_probe(): fix return value check of gs_make_candev()
      can: gs_usb: detach all interfaces if usb_submit_urb() fails with -ENODEV
      can: gs_usb: gs_can_start_xmit(): mask invalid parts of CAN ID before sending
      can: gs_usb: gs_usb_host_frame_header_valid(): drop CAN frames with invalid DLC
      can: gs_usb: gs_usb_host_frame_header_valid(): move gs_host_frame_header::echo_id checks here
      can: gs_usb: gs_usb_get_gs_can(): consolidate validation of struct gs_can
      can: gs_usb: gs_usb_get_rx_data_length(): new function decode the RX'ed data length
      can: gs_usb: gs_usb_host_frame_header_valid(): drop invalid CAN error frames
      Merge patch series "gs_usb: fixes part2"
      can: gs_usb: remove unused define GS_CAN_MODE_NORMAL
      can: gs_usb: replace all GS_CAN_MODE_* by GS_CAN_FEATURE_*
      can: gs_usb: gs_usb_probe(): cleanup new CAN channel handling
      can: gs_usb: gs_make_candev(): reduce scope of variable bt_const_extended
      can: gs_usb: gs_make_candev(): sort evaluation of device features
      can: gs_usb: gs_usb_receive_bulk_callback(): reduce scope of several variables
      can: gs_usb: gs_usb_receive_bulk_callback(): no need to assign CAN_ERR_DLC
      Merge patch series "can: gs_usb: cleanups"

 drivers/net/can/usb/gs_usb.c | 345 +++++++++++++++++++++++++++----------------
 1 file changed, 221 insertions(+), 124 deletions(-)

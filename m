Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796130308;
	b=kQd2eWcbU4sBYRw8WrS4aDcj5y8k8EjmHlhTBkr9Dh7luprB/Orohb9S3IkWL3URDK8s
	 vWaJXVKQQgJHu5h6tGPLtzCMh8VqWHdMN7Lh47cPgNP4JbMczqJDr1KACri/zrPMpvA00
	 gpUByQJouG1t1VQkyqLlSt51Bo0v1AnrpEWcolJTMFxYF6xsdbCzz7PbR5gQVRrMNwc6D
	 DmXGoNfdGs0Dlx4Ha0rCF01CJMKMWljcw0SNR+Ru7ck/NdLM8sFpR87ZM0BtK0rJAAQ4i
	 Lou7PAHkNGT6Q54f/bLKmhsmLd4ilBOF4TqswTATxFuTWPEG5Ptg8YOF9gvSC/wiN+A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130308;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=nSnu4AmTCc/DC90ZF9kDHSRKbINkTpEKuWmTijiLmqM=;
	b=yu6dR16bR8uN+3UwnQUxhh6qtUoCZSxnC5wNy+4bNLGDDyTZ8No5f5hkABJ/gJQjbNpI
	 ISRttrKDz8/4bI32aKX78OZbf7/G8yGX5HG+X1ZeramHBtL7ruCffQ0SJAs4VAaRbZT31
	 /8N5tXfJ1cAA8SNNDygzqP6CY+WVcNaNj/GYGOk2hKC2BHotx6FnQFYLQ0Vaza+ugWJKW
	 gW1QyD9NtUxzaOr3j8moCrqICI3+VJC3/CCTvSr2azaMB1qnUhKDtrvOWI6TRjFV3Ut7v
	 Z5ri0ehsquWyI4VTGotyABdzud41WviApBgjO7Y+H0W4bkqSVs3IKHoQPgEnHdEN12g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=YQY1j+aI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5464606A32F;
	Tue,  1 Dec 2026 13:05:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5464606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=YQY1j+aI
Received: from pengutronix.de (p20030102af17cb00c4330b233ae7cbb8.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:c433:b23:3ae7:cbb8])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 571E8200509;
	Tue, 01 Dec 2026 14:05:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796130300;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=nSnu4AmTCc/DC90ZF9kDHSRKbINkTpEKuWmTijiLmqM=;
	b=YQY1j+aIS4ZkZNdwbHQaUVIN5Fj4B/25H0ntfKADlex3BxeAJCldaML7akU1xZ2mRL2ncD
	pbakIZLRFJH2YcUxV1qIYzngsUgMW0OBjlM8wYnQKs+6ZpdOS3ANVq5QVkqy0hQ+79Evz2
	tfNxMUiAjecZtL74UhpNh0Z29cZMnLDmUW/MGHCiEndo3VLhomPmZbdZPqIYSzX+YmlcHM
	F05CYX6WxCWX8s/dfHEv31YgeqHUtGrbM+NcN7Z18lvs0pEtWpIFsPoDzR7q44k4xnGGrs
	XN7ovvdb/CgtCmTJn5F+D7FnqurzMyEYcYHjY+VlZIj6PD7kosoQA1qrDPMi5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796130300;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=nSnu4AmTCc/DC90ZF9kDHSRKbINkTpEKuWmTijiLmqM=;
	b=CixVR2JJ8wvxTTnUHs4iY7U0EsQKtbLrlCZt8D1Uvg0eNg5aGWq2VAx6iRiKtHhGQxm9Z2
	FMM1d2GeOwsaOyEbUF4HzM5jc2y42q2IQx52lVDmt/xJUPoV/bFPBT7Eh8v/m6a29goPzo
	zoFuXWiO+p25LfqDghky5hz3hI6n62hJ0+QJsi/y6nrPaUXeQpOGMxk3VPsWVgyzKr8EQR
	Pc0EzDQ8hn9n94aVsewi/rOzWI/dCqFp6jMz69pC4LDH1AMR6P2Y3hm2psIFIMIPSVyoX9
	id+nksQdyRX8dSUIno0XoGlVcAeVoJWYYYcwvidymrQ2UWb7iEhlYBZ7mFZ00g==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796130300; a=rsa-sha256;
	cv=none;
	b=YuxGU3NJd+PhXxBbGx7/JXwfcEAKWj4tWWkcmRX5DCaBVD/5JgER306bpKAUBrYPSkmZqc
	b430N3kzZXR0ycH++Zt31r6vVZO5sV0bFNashTGM5zgYU3zozXp0m5hs+XQwefVbtiIlrL
	ymMQf8opcP8sfrd+0CyGN5xLUsCTxyiCqdzb5fK/gJSP9cE1WhOUrzW9QrZjA0yc4hzSVs
	vm1gFH7cUITBoSNGR7Pa1gS5sdt46hN3ffACrno1yVRC9F/PXvOfVnznBkCbpwIqLPhH/3
	Sr6fdVrx7jXeOjQ6LYklH3nSE1jY1uEZ7WCGAF1zU7l57zaaWSducF0GN/t1Ew==
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	kernel@pengutronix.de,
	Vincent Mailhol <mailhol@kernel.org>
Subject: [PATCH net-next 0/9] pull-request: can-next 2026-12-01
Date: Tue,  1 Dec 2026 14:02:54 +0100
Message-ID: <20261201130450.2195418-1-mkl@pengutronix.de>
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

this is a pull request of 9 patches for net-next/main.

This series concerns the gs_usb driver and fixes issues discovered by
sashiko; none of these issues were reported by users. It consists of
one patch by Shuangpeng Bai, another by Ciprian Marian Costea; the
remaining 7 are mine.

regards,
Marc

===

The following changes since commit d7f7fac1c3220a430559c6d43904e27917ae1eb0:

  Merge branch 'ibmveth-prepare-the-rx-path-for-multi-queue' (2026-11-30 21:42:40 -0500)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/mkl/linux-can-next.git tags/linux-can-next-for-7.5-20261201

for you to fetch changes up to 5f19973592f6bbc58b2ba05c913c0e6ffefa5b5a:

  Merge patch series "gs_usb: fixes - part 1" (2026-12-01 13:31:11 +0100)

----------------------------------------------------------------
linux-can-next-for-7.5-20261201

----------------------------------------------------------------
Ciprian Marian Costea (1):
      can: gs_usb: gs_make_candev(): check can_rx_offload_add_manual() return value

Marc Kleine-Budde (8):
      can: gs_usb: gs_usb_probe(): init netdev completely before register_candev()
      can: gs_usb: gs_usb_receive_bulk_callback(): update state even if SKB allocations fails
      can: gs_usb: gs_usb_receive_bulk_callback(): check for overflow flag if SKB allocation fails
      can: gs_usb: gs_usb_receive_bulk_callback(): add missing call to can_rx_offload_irq_finish
      can: gs_usb: add support for context analysis
      can: gs_usb: gs_usb_receive_bulk_callback(): use dev_info_ratelimited() to print re-submit info messages
      can: gs_usb: gs_usb_receive_bulk_callback(): emit error message on invalid channel instead of disconnecting interfaces
      Merge patch series "gs_usb: fixes - part 1"

Shuangpeng Bai (1):
      can: gs_usb: fix hardware timestamp state for mixed channels

 drivers/net/can/usb/Makefile |   2 +
 drivers/net/can/usb/gs_usb.c | 220 ++++++++++++++++++++++++++++---------------
 2 files changed, 146 insertions(+), 76 deletions(-)

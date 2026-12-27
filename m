Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798352105;
	b=4h8Vba1fPvgSn3Gmcz1/9KQhmQ4aBPelRJiiVANzCrj/vDCIlz8CcFOzv9u72mlreqRY
	 V8cud4yssf873KqPMwHncdisF5fTVMSgS9kW/sPmLMj3X9bj9PAxBIpCLS12Tjn/piO4D
	 j0v4hNRD4BQKfNWMxgfFJGGWS92UNEnBugL0HjhxGFGMKXx5SAXIdJ+hsSdAYvw5PIXlv
	 hRXYJaXSXVUYK6RL0tjpEgMb36YFHvFpG7pKTg48E1YYlVRTd0tOPqhY9ZmN0GyBFkE4f
	 Df0DtW14PCFeR/1dsv28l2qbvrsYumYjZSiREtrCKG2hofGChq8eGdyeb/ETpgrXN/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798352105;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=fl9K0RlqrqAewP7FMZQJmCJHFcSoVBybD90UpZ/FzR8=;
	b=EaRvUp7FhlY+nDXZSdQCfFKTuBBZnc7geG4XS6RECxYvfqDGDStriHpMXIM1WWyJlKQN
	 nNatoDZJFolDCYwsj/Jv7pzHBeNjc9FLE8D4RXXx/fa+pz3azvd49azUK7cORiq+AmQ6f
	 GiMZZAzKYvTce4VBHXZMsMpd6J779ikudpa9tkGLDt8Dly8EmuuBiqtQzbBHu0/dKKEms
	 4hWxYpopIp4LsrPeBCDdc9zJaod4qzCTwIDjVXW9tUsXWS7l5NceQZ21eoYBZOfBS0NTB
	 Z2KNOcAmtBW2zAR0eATuXIH9FnWtsXObqdjzLxTbAeJKigGm0FQFfjKZQJmJjM8JF3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EUNyX4jh;
	arc=none smtp.remote-ip=117.135.210.3
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3873E606A31F;
	Sun, 27 Dec 2026 06:15:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3873E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EUNyX4jh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=fl9K0RlqrqAewP7FMZQJmCJHFcSoVBybD90UpZ/FzR8=;
	b=EUNyX4jhpJNOKzhmjuan7Ak0dkBXtFA/I/WQIPgVgvFaaQOisKg/+8EONUaUNX
	ECQFrVEWpHQNUJ4fwZWa5QQ0S17HHVN9PnLY34ebCvnN2DtBpjzcyqRq81YthDQQ
	HzQJ5XX6cs3hzRHxPmlV9gh+4aHrMmwiFLdU1sF5Ar5wg=
From: Chaosheng Qu <quchaosheng000406@163.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: Max Staudt <max@enpas.org>, Vincent Mailhol <mailhol@kernel.org>, Oliver Hartkopp <socketcan@hartkopp.net>, linux-can@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH net-next v3 0/2] can: slcan/can327: clear disc_data when register_candev() fails
Date: Sun, 27 Dec 2026 14:13:48 +0800
Message-ID: <cover.1798352028.git.quchaosheng000406@163.com>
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
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:PigvCgCXwCe9rDBr2Fd_OQ--.46947S2
X-Coremail-Antispam: 1Uf129KBjvJXoW7XF47ur4Dtr18trWUZr15XFb_yoW8JF45p3
	92kFy3tFyqyw45uanrCF4xZ34ft3W7GFW2qa48t343W3y5CF18WrZxX3yqvF1jvrykZrWF
	qr4qqwn7Wayqy3JanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07UAkusUUUUU=
X-CM-SenderInfo: xtxfxtprvkv0bjqqikiqw6il2tof0z/xtbDAB9BtmswrL+zhgAA3V

This is v3 of "can: publish tty->disc_data only after register_candev()".

Max NAKed v2 because moving the assignment after register_candev()
reordered it against ldisc and netdev setup, which his SMT layer relies on.
He suggested keeping the order and clearing disc_data in the failure path
only.

That is what this series does: in slcan_open() and can327_ldisc_open(),
set tty->disc_data = NULL before free_candev() when register_candev()
fails.

v2: https://lore.kernel.org/all/cover.1792118038.git.chaosheng.qu.linux@gmail.com/

Testing: built both drivers with CONFIG_CAN_SLCAN=m and CONFIG_CAN_CAN327=m
on current master. The register_candev() failure path cannot be forced from
userspace, so it is compile-tested only. The success path was tested in v2
by attaching N_SLCAN and N_CAN327 to a pty under QEMU. checkpatch --strict
is clean apart from the non-standard Assisted-by tag.

Chaosheng Qu (2):
  can: slcan: clear tty->disc_data when register_candev() fails
  can: can327: clear tty->disc_data when register_candev() fails

 drivers/net/can/can327.c           | 1 +
 drivers/net/can/slcan/slcan-core.c | 1 +
 2 files changed, 2 insertions(+)

Assisted-by: LLM
Signed-off-by: Chaosheng Qu <quchaosheng000406@163.com>


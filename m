Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797861168;
	b=HTkzL0BkLQ7NL0P+TdBZVnKE3wRItpKirOQAU0fp/rQno0MIfSjpAf0Ezr8viQKmQ9HG
	 TtqLntC1fVxRvSMWgSAUqOw18YlGuHnQzMHhXWceF4+UOdSQU3rw2yvjv+bGiPqKJecC5
	 Y1BSZHCwzxX96FHdr1lFtQniHdcOJIwZt1huH/qSW8FiaOd3vfnlHaPo4AAJx/yl1V+fa
	 az9xMf2De8YAoN3cWLdNqgLtUBPkdHNjDcop2gJReOnYYPU8f663OfHhnhsUJyFDG4iVE
	 Xr51Yz4dxPgg0TanProsMAueoIDu+Za5ISQ/6Ub09VAxyH/LPQ3xB3XAgb9qimXY84g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861168;
	h=DMARC-Filter:Received:DKIM-Signature:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Mh+VytgpjJ+PHNUlcgllR0bg+Nr/BzpHVNvvPNFoXcY=;
	b=0hYCvnL4Uv5hfIjG424aPCs/QL1TogE2GxJin+dBZZj2rUb97RBKW5BxFwfV2pKnFBdX
	 hdv3Be/j5SG2fddkXWqBQLNimF19SDgbYUYlTMAUKQNfwFK8bI/jAq5/41DVvwdkx6+Xh
	 xCom6iRwxo/hY8saWwovuJunqoe0IztrDHx5iXpsrMs+ikPNUEWnFuzKNfvzuZGi2eJiR
	 4xyWJUluueKe491VKFeAzfUwM+Jps4Reu8kKru1VSZyDP+eAx7mQvTK7VSdFfFb4id7Tc
	 7gJhMbipw78sgNN12R2QAiYHR+/UHneOFobo/9rv91AGeyNqihJc5JjX1b9Cl4qrLaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=OUyzMJFK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24DC9606A335;
	Mon, 21 Dec 2026 13:52:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24DC9606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=OUyzMJFK
Received: from pengutronix.de (2a02-8206-24d8-ea00-f13f-a77c-c1eb-09b6.dynamic.ewe-ip-backbone.de [IPv6:2a02:8206:24d8:ea00:f13f:a77c:c1eb:9b6])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 1DBF4205A71;
	Mon, 21 Dec 2026 14:52:46 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797861166;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Mh+VytgpjJ+PHNUlcgllR0bg+Nr/BzpHVNvvPNFoXcY=;
	b=OUyzMJFKKXZLwUPbHHWNW2CzFuZiRFkDz92YnrTd0gOSsa9/7oMznW1kx/+eZN6TvORld9
	BZKQHWwFY7Tqz1yKlvYPf2l02EdMKSxrvYGgI7I2y9rAAkuADVmOqwiAzDs2Hio/VLdovJ
	t5I3N8R5ZyJD+xYZJIF8jKJ1jsdqq/ev+05WwTvMUaHHmhfM6O7b+vINZKDrnYovci7A54
	0p2QI4JHFQyma3Zknl7sRFtdPlmxPHzuiXEAeSh/Cg9vFpG/aebDqJB+tiIwgYqCTe1ysn
	xXfUro/bp2kH6pr9j9qYLWEKu9ZuKM1npoBLsknR3YaQQ0lbT6ycTrRUwQnOxQ==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797861166; a=rsa-sha256;
	cv=none;
	b=QAApdvXHZTNWPojZ1LqwKUUgXj+QJRC7X0uUHSiVJE+s8DJoAlYdyUZ2cEwnCmqB3Rnnfh
	NtcjaNCnEA42kEj8oHrNmmIy7Qfb1GA3h2jTw4SWRd7DWnRlu5D1JtwX3GnjMVSzyvfbwC
	4kHvOmI6UqpZygp6eWbtJpU7xebMIHuVa4WK8DKAkV3WQSw7FVo32AHTzpmlTXb+sFHICw
	VzmVs/KLCrY399Tpd5j/bQw9u26C0tO4xxWFzJNbSEu4YqurGrffQNEnt+aUSCkhgx/5KF
	jn8CNEBshEiOl3THOdRRQsbAkVJjHfycZ27vFWpJNoNthHwV48uGwNyqibcqvQ==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797861166;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Mh+VytgpjJ+PHNUlcgllR0bg+Nr/BzpHVNvvPNFoXcY=;
	b=hHLP8yEKJZj3HehetzWv9oDvkzfF0RdCB6lHjU6fnMAKH/3APp0U6eW4nM0z60WhD49SzO
	XshRMmgHh0PzVThKMJ3Yr/7SaFtZwl/qHc480TpyBnfNMP8hUsTnr1s/QuKIPRZeIJbSOb
	oI2JmozjWTjznn8XZhyNMAuIlknb1T6f3LzRpyNJ+mzK+BUu0PSg57u0+KOpoh8ppGktg9
	JTqenHOJIo6+OGvKWnkZPWgVhe2uztOfonjzAXvO7Nkv9MxJn+Q5LpA9Fq23CRB06bpFUP
	Xi4LtzOTq6dGdYwF+Rs6IgcqswqdDuk74b6UVndu/ZwztMDjtRI7Ws44VZOQ8A==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Date: Mon, 21 Dec 2026 14:52:31 +0100
Subject: [PATCH v8 2/6] can: flexcan: disable all IRQ lines in
 flexcan_chip_interrupts_enable()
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
Message-Id: <20261221-flexcan-s32-v8-2-8c9c843df9ea@pengutronix.de>
References: <20261221-flexcan-s32-v8-0-8c9c843df9ea@pengutronix.de>
In-Reply-To: <20261221-flexcan-s32-v8-0-8c9c843df9ea@pengutronix.de>
To: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Vincent Mailhol <mailhol@kernel.org>, Peng Shun <pengshun2007@gmail.com>, 
 Angelo Dureghello <angelo@kernel-space.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 devicetree@vger.kernel.org, 
 Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>, 
 Haibo Chen <haibo.chen@nxp.com>, 
 Enric Balletbo i Serra <eballetb@redhat.com>
X-Mailer: b4 0.17-dev-61706
X-Developer-Signature: v=1; a=openpgp-sha256; l=2078; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=naZ68HsDICnwFANbGZ9Hp3LvKXNcLdR8VC38U++g3AE=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYsjW1FfzcFM8kJVpxcvz5uqXN1u6mup1q7yfz038asJ6e
 ePCgnb5jlIWBjEuBlkxRZalP04oCgQ6lPa+TJgEM4eVCWQIAxenAExEw5nhf/gx+eypHe6iJ/4t
 ebbzO8fWW7HSR2w458XJvv17daMt/waG/6Epl+8eXsq+Q+9Q9rZ5ravEmQ/8f1rYLmxqc3kWX8X
 eqawA
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

From: Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>

flexcan_chip_interrupts_enable() disables only the primary IRQ line while
writing to the IMASK and CTRL registers.

On multi-IRQ platforms (S32G2, MCF5441X), the additional IRQ lines (boff,
err, secondary-mb) remain active so their handlers can fire while
registers are inconsistent.

Disable all registered IRQ lines around the IMASK/CTRL writes. This
also fixes the resume path, which calls this function.

Signed-off-by: Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>
Reviewed-by: Vincent Mailhol <mailhol@kernel.org>
Reviewed-and-tested-by: Haibo Chen <haibo.chen@nxp.com>
Tested-by: Enric Balletbo i Serra <eballetb@redhat.com>
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
 drivers/net/can/flexcan/flexcan-core.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/drivers/net/can/flexcan/flexcan-core.c b/drivers/net/can/flexcan/flexcan-core.c
index 11045496fcdc..1d1aff644e1b 100644
--- a/drivers/net/can/flexcan/flexcan-core.c
+++ b/drivers/net/can/flexcan/flexcan-core.c
@@ -1540,14 +1540,28 @@ static void flexcan_chip_interrupts_enable(const struct net_device *dev)
 {
 	const struct flexcan_priv *priv = netdev_priv(dev);
 	struct flexcan_regs __iomem *regs = priv->regs;
+	u32 quirks = priv->devtype_data.quirks;
 	u64 reg_imask;
 
 	disable_irq(dev->irq);
+	if (quirks & FLEXCAN_QUIRK_NR_IRQ_3) {
+		disable_irq(priv->irq_boff);
+		disable_irq(priv->irq_err);
+	}
+	if (quirks & FLEXCAN_QUIRK_SECONDARY_MB_IRQ)
+		disable_irq(priv->irq_secondary_mb);
+
 	priv->write(priv->reg_ctrl_default, &regs->ctrl);
 	reg_imask = priv->rx_mask | priv->tx_mask;
 	priv->write(upper_32_bits(reg_imask), &regs->imask2);
 	priv->write(lower_32_bits(reg_imask), &regs->imask1);
 	enable_irq(dev->irq);
+	if (quirks & FLEXCAN_QUIRK_SECONDARY_MB_IRQ)
+		enable_irq(priv->irq_secondary_mb);
+	if (quirks & FLEXCAN_QUIRK_NR_IRQ_3) {
+		enable_irq(priv->irq_boff);
+		enable_irq(priv->irq_err);
+	}
 }
 
 static void flexcan_chip_interrupts_disable(const struct net_device *dev)

-- 
2.53.0


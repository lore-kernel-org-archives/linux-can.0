Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797944002;
	b=yNwzqz34Hc//cMjAnCTbxxnibCXbh6fLUitulrI20KL1dt8YFYeng3vyaH9twyJp+QeJ
	 9HStI1m782egbuDO51oBrxu+lDFxGa+AQv4uvyYErrAdZf8Aiw7pOsHWmhayJPdVPMecV
	 eqr56sjtEQOo228f5F/JOLz+dL1GHRzIEPBGYsaGAyTElHmRKIv6RUVEHsCmPJWE91iTS
	 9oRtkWi1Z7WGVgABItMTtLEQAOFAZzMXqAzvkBUT8pXTptrtUlnCpXmSsOjyfWKtMkmft
	 WA9STtYeojOgY+ObD4u0x7n5RjDhjz2NMxUXlcsy8jG4O2odi0zC0qe0wI+V6hO6aaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944002;
	h=Received:DKIM-Signature:Received:In-Reply-To:References:From:Date:
	 Subject:To:Cc:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iHeaRTY07JPB4ou7NwFy4Ajzn9P77VkYBhWt7Fxa9Mk=;
	b=zmjmjDETKrF8ozrks4wU0+PYq57ZSc3c9K8uR0Vh2NgYRJO7GhEZx1qZULCpKgC42kPv
	 yT0s6Qvubq8jxbvsra2aTbQQbCwK8Fm2JqkRpO39QQaSppMzvfXQYt/aO3jcS/XWJN6B5
	 HtcX9XDC31TlK6+XHGIcQefaYOZ55eRJ3PYW73QYpB//s8AVI2Lg3oS0Gk6aLQvWZDEVk
	 FR9fyoy4XqQDhPIEWYjdCiy4f7j1xCp1xpU8+pIw2XI5vRZEBjR4yo22JN3O0izl8sgCN
	 xGWZ4T/sTcwe/ML44A5EO9qrIee24Woa8jBKIjl+pIJVODerafCkz+xG5tUQUaCo6gA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+c2dNa0;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE14D606A31A;
	Tue, 22 Dec 2026 12:53:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R+c2dNa0
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797944002;
	b=3g4mTZ909qc0dEyGo0umQ4+SHBZ/2xkFBr+nTD8Is8NzmCtmf52K5y0HsbquQgAcGXdx
	 Q+zoDWvX7rkkcxaMxbBRpzSSUCjzoQtTYEw2PdC6rd2Kp6YKj5QHHLSaeUIk2y9Mj5a/h
	 +d7+44PZY/K93VMckhGzr43VB0JpIvNxewPWXSyYfe5ynCbfctx7enMODXYgp7ibTr5wZ
	 mSE7TFhtLonmnyt7N1+ivg0UQxosw8xtLieZWnqLoDeUbi7yPHSyyXF95fp14IwrgCf7q
	 TgjNC/f6s3ofE3jngmIXaovCGZOs6E2kYorkBeYeBwc5x+MLbPSploXqXpUQvhwwFeg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797944002;
	h=DKIM-Signature:Received:In-Reply-To:References:From:Date:Subject:To:
	 Cc:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iHeaRTY07JPB4ou7NwFy4Ajzn9P77VkYBhWt7Fxa9Mk=;
	b=TLpTFUrQmc7DIK8qWByd+xv4P09XgXGf6My3Kqx+2lJYi6PcOVvlfQMY9GL6btSitvmr
	 RlMzVgtPESdE+h56LT8fioC3XoPDJQxhlOA3sEpt5R4DEO2FeKCOnGvjd1YMvGqonokD9
	 +0O4VnkT4jIRzgr3z9iI7S4ECo7eKSf2bF7ixPW/wyzm2oBFoBafGlOk8BTyLZdz8/cBV
	 jHOvcS/eLZ/KPySifmUFTwggffpvoj5x5Hy07Hp7JBe0IQ1zRqTUez+pvvXNYDEGHSbFL
	 FOPKFIOe9oJX4PY/htAD713z13CalO8clYX1gxJOzpfWZX6mrYNPtxXxZLkFiiWkAJw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id D7E8D1F000D9;
	Tue, 22 Dec 2026 12:53:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944002;
	bh=iHeaRTY07JPB4ou7NwFy4Ajzn9P77VkYBhWt7Fxa9Mk=;
	h=In-Reply-To:References:From:Date:Subject:To:Cc:Reply-To;
	b=R+c2dNa08Jo/foggR5phUrR3oOUqnodebvAdVgJzEK27BZox20gQ7Yu+eCsnabyIU
	 KkQoCjz8H/ITHc9DkOSbE4WauKyIqQ27wAb2lMXTT2brlKcu2ge+FdFIY+0iMXcaRo
	 UxrzWXreSqTK254xm2raGBUa6jpNGLa2XpJ7S0RPItoNcaQymF7X0W3DjILH6eJ4sz
	 GXstHWazv4rnyqJcJyfdJahPEUeBc3o6H+6KWlFUJ64ZShEoWKr19JQvx0v4Aqyp0b
	 QeE4P9oJSE8xY1TxNlW37GA73Knvwp51IRw+UpbTDEsa53Uoyt6hi+gdm6HgidRTmM
	 abLUeOK0w4hUg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 34607567A7;
	Tue, 22 Dec 2026 12:53:21 +0000 (UTC)
In-Reply-To: <20261222-smooth-sly-cassowary-01d89c-mkl@pengutronix.de>
References: <20261222-smooth-sly-cassowary-01d89c-mkl@pengutronix.de>
From: Peng Shun via B4 Relay <devnull+pengshun2007.gmail.com@kernel.org>
Date: Tue, 22 Dec 2026 20:53:02 +0800
Subject: [PATCH] can: flexcan: read ESR only once per IRQ handler
To: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: Vincent Mailhol <mailhol@kernel.org>, 
 Angelo Dureghello <angelo@kernel-space.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, kernel@pengutronix.de, 
 linux-can@vger.kernel.org, devicetree@vger.kernel.org, 
 Ciprian Marian Costea <ciprianmarian.costea@oss.nxp.com>, 
 Haibo Chen <haibo.chen@nxp.com>, 
 Enric Balletbo i Serra <eballetb@redhat.com>
Message-ID: <179794398253.1828896.9113415542735178329.flexcan-esr@gmail.com>
X-Mailer: b4 0.15.2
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797943999; l=5104;
 i=pengshun2007@gmail.com; h=from:subject:message-id;
 bh=euiqjZN2VOvEqIS6uB1mfQvS1cYscvEVXnnBpta/IBA=;
 b=ytM60vTCsXfhCe5QhVwA4zt1ZX5xyOGMRJSZGCHofO5T5E0wnwYJ9exuAY9OToMCGh3dPoWRl
 alsQCf4+b1JAZLcXekeyq0no3WrBGZtk74JhqmFjt7i6bZLtmpTFHty
X-Developer-Key: i=pengshun2007@gmail.com; a=ed25519;
 pk=PcxB1P611n3ND8UiPiuKGNas9VBq2nchxephyca3YYk=
X-Endpoint-Received: by B4 Relay for pengshun2007@gmail.com/default with
 auth_id=1927
X-Original-From: Peng Shun <pengshun2007@gmail.com>
Reply-To: pengshun2007@gmail.com
Content-Transfer-Encoding: 7bit

From: Peng Shun <pengshun2007@gmail.com>

The bus error status bits in ESR (FLEXCAN_ESR_ERR_BUS) are cleared
on read.

In flexcan_irq(), flexcan_do_state() is called before
flexcan_do_berr(), and both helpers read ESR independently. The
first read clears the bus error bits before flexcan_do_berr() can
inspect them.

FLEXCAN_ESR_ERR_INT remains set, so flexcan_do_berr() acknowledges
the interrupt and returns IRQ_HANDLED. However, the bus error bits
are already cleared, causing flexcan_irq_bus_err() to be skipped
even when bus error reporting is enabled.

Read ESR once in each IRQ handler that needs it and pass the value
to flexcan_do_state() and flexcan_do_berr() as appropriate.

This also avoids a second ESR read in flexcan_irq_berr() when
FLEXCAN_QUIRK_BROKEN_PERR_STATE is set.

Link: https://lore.kernel.org/all/CAAYdFTeaWLKq+=aJaPki8iioubmrCwpWpfxfSjmfA5UUnO_whA@mail.gmail.com/
Signed-off-by: Peng Shun <pengshun2007@gmail.com>
---
Hi Marc,

This is incremental to v8 1/6.

I tested this on a SpacemiT K3 with the driver built as an external
module against the vendor kernel (6.18.3-generic). I registered the
combined handler on both IRQ lines. Only the error IRQ fired.

At 50 kbit/s with berr-reporting enabled, I got the following
results:

                         IRQs    BIT0 error frames
Before patch 1/6           32                   32
With patch 1/6             32                    0
With this change           32                   32

I ran each test twice with identical results. Warning, passive and
bus-off were reported correctly in all runs.

The new flexcan_irq_esr() in patch 5/6 will also need to pass the
same ESR value to both helpers.

As Sashiko pointed out, on platforms with separate BOFF and error
IRQs, flexcan_irq_boff() could still clear the bus error bits before
flexcan_irq_berr() sees them. This patch doesn't address that case.

OpenAI Codex helped with the test setup, provided a reference
implementation, reviewed my changes and helped refine the commit
message.

Thanks,
Peng Shun

 drivers/net/can/flexcan/flexcan-core.c | 26 +++++++++++++-------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/drivers/net/can/flexcan/flexcan-core.c b/drivers/net/can/flexcan/flexcan-core.c
index 11045496fcdc..8d28b242b803 100644
--- a/drivers/net/can/flexcan/flexcan-core.c
+++ b/drivers/net/can/flexcan/flexcan-core.c
@@ -1144,14 +1144,11 @@ static irqreturn_t flexcan_do_mb(struct net_device *dev)
 }
 
 /* Process bus error events */
-static irqreturn_t flexcan_do_berr(struct net_device *dev)
+static irqreturn_t flexcan_do_berr(struct net_device *dev, u32 reg_esr)
 {
 	struct flexcan_priv *priv = netdev_priv(dev);
 	struct flexcan_regs __iomem *regs = priv->regs;
 	irqreturn_t handled = IRQ_NONE;
-	u32 reg_esr;
-
-	reg_esr = priv->read(&regs->esr);
 
 	/* ACK bus error interrupt source */
 	if (reg_esr & FLEXCAN_ESR_ERR_INT) {
@@ -1168,16 +1165,13 @@ static irqreturn_t flexcan_do_berr(struct net_device *dev)
 }
 
 /* Process device state change events */
-static irqreturn_t flexcan_do_state(struct net_device *dev)
+static irqreturn_t flexcan_do_state(struct net_device *dev, u32 reg_esr)
 {
 	struct flexcan_priv *priv = netdev_priv(dev);
 	struct flexcan_regs __iomem *regs = priv->regs;
 	irqreturn_t handled = IRQ_NONE;
-	u32 reg_esr;
 	enum can_state last_state = priv->can.state;
 
-	reg_esr = priv->read(&regs->esr);
-
 	/* ACK state change and wake IRQ sources */
 	if (reg_esr & (FLEXCAN_ESR_ERR_STATE | FLEXCAN_ESR_WAK_INT)) {
 		handled = IRQ_HANDLED;
@@ -1238,10 +1232,14 @@ static irqreturn_t flexcan_irq(int irq, void *dev_id)
 	struct net_device *dev = dev_id;
 	struct flexcan_priv *priv = netdev_priv(dev);
 	irqreturn_t handled;
+	u32 reg_esr;
 
 	handled = flexcan_do_mb(dev);
-	handled |= flexcan_do_state(dev);
-	handled |= flexcan_do_berr(dev);
+
+	/* Bus error bits of ESR are cleared on read */
+	reg_esr = priv->read(&priv->regs->esr);
+	handled |= flexcan_do_state(dev, reg_esr);
+	handled |= flexcan_do_berr(dev, reg_esr);
 
 	if (handled)
 		can_rx_offload_irq_finish(&priv->offload);
@@ -1269,12 +1267,13 @@ static irqreturn_t flexcan_irq_berr(int irq, void *dev_id)
 {
 	struct net_device *dev = dev_id;
 	struct flexcan_priv *priv = netdev_priv(dev);
+	u32 reg_esr = priv->read(&priv->regs->esr);
 	irqreturn_t handled;
 
-	handled = flexcan_do_berr(dev);
+	handled = flexcan_do_berr(dev, reg_esr);
 
 	if (priv->devtype_data.quirks & FLEXCAN_QUIRK_BROKEN_PERR_STATE)
-		handled |= flexcan_do_state(dev);
+		handled |= flexcan_do_state(dev, reg_esr);
 
 	if (handled)
 		can_rx_offload_irq_finish(&priv->offload);
@@ -1287,9 +1286,10 @@ static irqreturn_t flexcan_irq_boff(int irq, void *dev_id)
 {
 	struct net_device *dev = dev_id;
 	struct flexcan_priv *priv = netdev_priv(dev);
+	u32 reg_esr = priv->read(&priv->regs->esr);
 	irqreturn_t handled;
 
-	handled = flexcan_do_state(dev);
+	handled = flexcan_do_state(dev, reg_esr);
 
 	if (handled)
 		can_rx_offload_irq_finish(&priv->offload);



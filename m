Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.75.44.102
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922343;
	b=Mq8UaZBn5yaUNKXeG6/+nkLzLaxxDFsY8GNc2O8Zl81JblzYORW+d6obwztGs0tiAYu0
	 AzzNp/tpzYSpizrkijPjg8LJS0K/25l+EPVIzutqfHUhaHcY9Le5QUxm1aT6ksYkoIUPx
	 mnIUsr9PaPj4bTtaPriK+8FJJfwamwD5EgxCm1Mv1UXh7yJZKsG9gpZwm32gZrkaFwLOD
	 QBgOuiw6Ch+yJVsqKZdTo9GUBbpUpVK7H8dTAiHSTisRuoqFYStzBAMN9Y9jN9I7vTmRg
	 vt3Tk0s9QnOxQrs6MEy26HuWYCaTeFv0Cid7tZbHfbtIhO/ENwaMSJIHRsOoQNeMVEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922343;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-CM-TRANSID:
	 X-Coremail-Antispam:X-CM-SenderInfo;
	bh=g/Td2PNpLrQSqIDVqqQSgBcleENq/REJCvAkpB4D6Is=;
	b=bXT4djURLtGoH3GNKBl5LuUgj2jtoQ0bnAs2JuM23bVSTLRwyQPwusFMoswQ2bY5TT3r
	 dItrBjk3aGH1YoSg/6587vbpF5+sLRJDpE58ux73/OCpxHliMSlaqnEWgTCjy0SOwdvXt
	 kRmsUzxv+0wyVu2GV/qa79G1avAzx2S2i9pcSlQx76d4Mom1jOFpciuH8Ajm8oYHV09hU
	 qRLfnv2sMZW/fIc7/GsfQ0VtRw5zRmhfq6RxQ/lhkfc/H6hv2oHLPZm3sibXuM4zTe3yK
	 01q4yf+evV1eUfkFqt2n3QGPNgSdsO6eWVAI89Iu+RC5fHyEws52bfghXyk5Vv5evKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=whu.edu.cn;
	spf=pass smtp.mailfrom=whu.edu.cn;
	dkim=pass header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=pY9QuHek;
	arc=none smtp.remote-ip=13.75.44.102
Received: from azure-sdnproxy.icoremail.net (azure-sdnproxy.icoremail.net [13.75.44.102])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 34BFF606A33C;
	Tue, 22 Dec 2026 06:52:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34BFF606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=whu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=whu.edu.cn header.i=@whu.edu.cn header.a=rsa-sha256 header.s=dkim header.b=pY9QuHek
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=whu.edu.cn; s=dkim; h=Received:Received:From:To:Cc:Subject:
	Date:Message-ID:In-Reply-To:References:Content-Type:
	Content-Transfer-Encoding:MIME-Version; bh=g/Td2PNpLrQSqIDVqqQSg
	BcleENq/REJCvAkpB4D6Is=; b=pY9QuHek95Bwhzm+lFqurOcV3BCRHbGv2OEcO
	mHFBeEQ0yWsOjBuKORuajhKlQBcSw+H88VyPbBOdzQl/eQ4+k7eT8Y9Qjuo7DqRS
	cyUyqO8OmUw3cBjJZ4M6kSRhs4TdU6o1jujONMlB6qQm9N4UmTvn283uDkgfEfUu
	iUs+tk=
Received: from whu.edu.cn (unknown [10.1.14.8])
	by app2 (Coremail) with UTF8SMTP id Bw4BCgDXDxsjHiprl2mMAA--.49360S2;
	Tue, 22 Dec 2026 14:52:19 +0800 (CST)
Received: from [127.0.0.1] (unknown [10.201.66.174])
	by mtasvr (Coremail) with SMTP id _____wBHTV0PHiprhIwdAQ--.15699S4;
	Tue, 22 Dec 2026 14:52:18 +0800 (CST)
From: Keqin Zhang <2024302183046@whu.edu.cn>
To:
 Marc Kleine-Budde <mkl@pengutronix.de>, Vincent Mailhol <mailhol@kernel.org>
Cc: linux-can@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] can: hi311x: fix deadlock in hi3110_open() error path
Date: Tue, 22 Dec 2026 14:51:56 +0800
Message-ID: <179792231620.288180.821799389767780036@whu.edu.cn>
In-Reply-To: <179791186952.243262.14859141430025933332@whu.edu.cn>
References: <179791186952.243262.14859141430025933332@whu.edu.cn>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-CM-TRANSID:Bw4BCgDXDxsjHiprl2mMAA--.49360S2
Authentication-Results: app2; spf=neutral smtp.mail=2024302183046@whu.
	edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoWxWF4DtrWfKr18tr1fJF1UJrb_yoW5CF47pa
	y7tryjqFWkWr40ka18Xw4kZFn5Xa18WFy7WFyvgryxA34YkrsYgFWFvrWSqr43GFWUZa1j
	gFWDXFZ5Wr4DZa7anT9S1TB71UUUUUJqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUvFb7Iv0xC_KF4lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	1Y6r17M2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6x8ErcxFaVAv8VW8Cw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc2xSY4AK6svPMxAIw28IcxkI7VAK
	I48JMxAIw28IcVCjz48v1sIEY20_GF4l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4
	xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r126r1D
	MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Gr0_Xr1lIxAIcVC0I7IYx2IY6xkF7I
	0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVW8
	Jr0_Cr1UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIevJa73UjIFyTuYvj
	xU18nYUUUUU
X-CM-SenderInfo: qsqskjqqsrmjqquwq4lkxovvfxof0/1tbiAgUJCGspRzUftwAAse

hi3110_open() acquires priv->hi3110_lock before calling
request_threaded_irq(). If an interrupt fires before open completes and
hi3110_hw_reset(), hi3110_setup(), or hi3110_set_normal_mode() then
fails, the out_free_irq error path calls free_irq() while still holding
priv->hi3110_lock. Meanwhile, hi3110_can_ist() blocks trying to acquire
priv->hi3110_lock, so free_irq() waits indefinitely for the IRQ thread
to finish.

Move request_threaded_irq() after hi3110_set_normal_mode() so no IRQ
needs to be freed on initialization failure, and disable CTRL1/INTE and
clear latched INTF flags (matching hi3110_stop()) before sleeping the
chip if hi3110_set_normal_mode() or request_threaded_irq() fails.

Found by code inspection and compile-tested only (no HI-311x hardware
available).

Fixes: 57e83fb9b746 ("can: hi311x: Add Holt HI-311x CAN driver")
Cc: stable@vger.kernel.org
Signed-off-by: Keqin Zhang <2024302183046@whu.edu.cn>
---
Changes in v2:
- Move request_threaded_irq() after hi3110_set_normal_mode() instead of
  deferring free_irq() after mutex_unlock(), avoiding a potential
  level-triggered IRQ storm if hi3110_set_normal_mode() fails.
- Disable CTRL1 and INTE, read INTF to clear latched interrupt flags,
  and reset priv->can.state to CAN_STATE_STOPPED on failure after
  hi3110_set_normal_mode().

 drivers/net/can/spi/hi311x.c | 30 +++++++++++++++++-------------
 1 file changed, 17 insertions(+), 13 deletions(-)

diff --git a/drivers/net/can/spi/hi311x.c b/drivers/net/can/spi/hi311x.c
index ae90e6716de5..99696c222cc9 100644
--- a/drivers/net/can/spi/hi311x.c
+++ b/drivers/net/can/spi/hi311x.c
@@ -762,34 +762,38 @@ static int hi3110_open(struct net_device *net)
 	priv->tx_skb = NULL;
 	priv->tx_busy = false;
 
-	ret = request_threaded_irq(spi->irq, NULL, hi3110_can_ist,
-				   flags, DEVICE_NAME, priv);
-	if (ret) {
-		dev_err(&spi->dev, "failed to acquire irq %d\n", spi->irq);
-		goto out_close;
-	}
-
 	ret = hi3110_hw_reset(spi);
 	if (ret)
-		goto out_free_irq;
+		goto out_sleep;
 
 	ret = hi3110_setup(net);
 	if (ret)
-		goto out_free_irq;
+		goto out_sleep;
 
 	ret = hi3110_set_normal_mode(spi);
 	if (ret)
-		goto out_free_irq;
+		goto out_disable_int;
+
+	ret = request_threaded_irq(spi->irq, NULL, hi3110_can_ist,
+				   flags, DEVICE_NAME, priv);
+	if (ret) {
+		dev_err(&spi->dev, "failed to acquire irq %d\n", spi->irq);
+		goto out_disable_int;
+	}
 
 	netif_wake_queue(net);
 	mutex_unlock(&priv->hi3110_lock);
 
 	return 0;
 
- out_free_irq:
-	free_irq(spi->irq, priv);
+ out_disable_int:
+	/* Disable transmit, interrupts and clear flags */
+	hi3110_write(spi, HI3110_WRITE_CTRL1, 0x0);
+	hi3110_write(spi, HI3110_WRITE_INTE, 0x0);
+	hi3110_read(spi, HI3110_READ_INTF);
+	priv->can.state = CAN_STATE_STOPPED;
+ out_sleep:
 	hi3110_hw_sleep(spi);
- out_close:
 	hi3110_power_enable(priv->transceiver, 0);
  out_close_candev:
 	close_candev(net);

base-commit: 7cd8495c0f16275c4f9abe1cef09a7b5fcd6d046
-- 
2.43.0


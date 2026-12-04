Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=81.169.186.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796395880;
	b=vx31hilWjx7gUqKx3YByhxN8oRwQZlqcZa4HJr0bf8xEYteLvqyfVLxvaO0g0NvCrT9C
	 /xEwuHAuqR2OY2S4ujim5MmSxKOUZp6T+iPnMADeOiAGQ+Ksl6ibCpIq2O1I+v8ftV9Xx
	 GTos3Aud61jyC7+XFbv0GUFOyBOMaBDhfswg2c2EhsFviubXSBmyDPyUDKbdQgj4KeeFb
	 50wynOjfCqqfJapHDLljB2Rnl/NTv3uyt23bwaa//UhZk10qGjgjhiX+uU/NrXNDXJMuf
	 QSOe1lOzkx/9JqpnAvPhMyK6aewe/1LtARCb/QJZU0n6uQs4ONRY96OMAukHYqxt2QQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796395880;
	h=DMARC-Filter:Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:
	 X-Spam-Level:X-Spam-Status:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qSwJCcTwkn81F0V62pmjF8AgTx24jz6Uq+LSq5m/mO4=;
	b=uov2tHjRk01eh6jzb+OuRqfwrchyE8wdwu8/aoAz2Q7fSTTvG3qakj70ZNBkD3DnOR49
	 fvXl7DZsq7BHjec8RoiBZphYxgzExL5Lb39Z1o0ChbI6G/kHJCqwaBy3MXiHNklDNJpHt
	 PKgrq+QgrdbzOqPrY3tNlGsG4lPGZ+0LScESi1dLoN5EAtj0BBipLty3k0tcBU+UQE7Zb
	 Q88bRslAX/yFMLAffOgd98E6KSW+cJ3u4MaABoRgb5YrnhlDRYQDxe2I/pvZTzL1tbo80
	 vwZ09Wx6bn3AeWHn8uGbf8dRKYMjs/IAVpc4kPJnmc1CtEV+Z74J58RVL/QDxpcSs/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ems-wuensche.com;
	spf=pass smtp.mailfrom=ems-wuensche.com;
	arc=none smtp.remote-ip=81.169.186.156
Received: from mail3.ems-wuensche.com (mail3.ems-wuensche.com [81.169.186.156])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F98606A322
	for <linux-can@vger.kernel.org>; Fri,  4 Dec 2026 14:51:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7F98606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ems-wuensche.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ems-wuensche.com
Received: from localhost (unknown [127.0.0.1])
	by h2257714.serverkompetenz.net (Postfix) with ESMTP id 64EA3FF53B
	for <linux-can@vger.kernel.org>; Fri,  4 Dec 2026 14:51:10 +0000 (UTC)
X-Virus-Scanned: amavisd-new at h2257714.serverkompetenz.net
X-Spam-Flag: NO
X-Spam-Score: -1.902
X-Spam-Level:
Received: from mail3.ems-wuensche.com ([81.169.186.156])
 by localhost (h2257714.serverkompetenz.net [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id pNXPDQKVCwcY for <linux-can@vger.kernel.org>;
 Fri,  4 Dec 2026 15:51:07 +0100 (CET)
From: Gerhard Uttenthaler <uttenthaler@ems-wuensche.com>
To: linux-can@vger.kernel.org
Cc: Gerhard Uttenthaler <uttenthaler@ems-wuensche.com>,
	support@ems-wuensche.com,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>
Subject: [PATCH] can: sja1000: remove the EMS CPC-CARD PCMCIA driver
Date: Fri,  4 Dec 2026 15:50:50 +0100
Message-ID: <20261204145050.19825-1-uttenthaler@ems-wuensche.com>
X-Mailer: git-send-email 2.51.0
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

The EMS CPC-CARD is a one or two channel PCMCIA-based CAN
interface card from EMS Dr. Thomas Wuensche
(http://www.ems-wuensche.de). The card has been
discontinued for many years and PCMCIA is not used any
more in standard hardware. Therefore, remove the driver.

Cc: support@ems-wuensche.com
Cc: Marc Kleine-Budde <mkl@pengutronix.de>
Cc: Vincent Mailhol <mailhol@kernel.org>
Signed-off-by: Gerhard Uttenthaler <uttenthaler@ems-wuensche.com>
---
 drivers/net/can/sja1000/Kconfig      |   7 -
 drivers/net/can/sja1000/Makefile     |   1 -
 drivers/net/can/sja1000/ems_pcmcia.c | 316 ---------------------------
 3 files changed, 324 deletions(-)
 delete mode 100644 drivers/net/can/sja1000/ems_pcmcia.c

diff --git a/drivers/net/can/sja1000/Kconfig b/drivers/net/can/sja1000/Kconfig
index e061e35769bf..c0215aa90483 100644
--- a/drivers/net/can/sja1000/Kconfig
+++ b/drivers/net/can/sja1000/Kconfig
@@ -14,13 +14,6 @@ config CAN_EMS_PCI
 	  CPC-PCIe and CPC-104P cards from EMS Dr. Thomas Wuensche
 	  (http://www.ems-wuensche.de).
 
-config CAN_EMS_PCMCIA
-	tristate "EMS CPC-CARD Card"
-	depends on PCMCIA
-	help
-	  This driver is for the one or two channel CPC-CARD cards from
-	  EMS Dr. Thomas Wuensche (http://www.ems-wuensche.de).
-
 config CAN_F81601
 	tristate "Fintek F81601 PCIE to 2 CAN Controller"
 	depends on PCI
diff --git a/drivers/net/can/sja1000/Makefile b/drivers/net/can/sja1000/Makefile
index 500ce1dddaec..9e663b795184 100644
--- a/drivers/net/can/sja1000/Makefile
+++ b/drivers/net/can/sja1000/Makefile
@@ -4,7 +4,6 @@
 #
 
 obj-$(CONFIG_CAN_EMS_PCI) += ems_pci.o
-obj-$(CONFIG_CAN_EMS_PCMCIA) += ems_pcmcia.o
 obj-$(CONFIG_CAN_F81601) += f81601.o
 obj-$(CONFIG_CAN_KVASER_PCI) += kvaser_pci.o
 obj-$(CONFIG_CAN_PEAK_PCI) += peak_pci.o
diff --git a/drivers/net/can/sja1000/ems_pcmcia.c b/drivers/net/can/sja1000/ems_pcmcia.c
deleted file mode 100644
index 3cae1cd1a104..000000000000
--- a/drivers/net/can/sja1000/ems_pcmcia.c
+++ /dev/null
@@ -1,316 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0-only
-/*
- * Copyright (C) 2008 Sebastian Haas (initial chardev implementation)
- * Copyright (C) 2010 Markus Plessing <plessing@ems-wuensche.com>
- * Rework for mainline by Oliver Hartkopp <socketcan@hartkopp.net>
- */
-
-#include <linux/kernel.h>
-#include <linux/module.h>
-#include <linux/interrupt.h>
-#include <linux/netdevice.h>
-#include <linux/delay.h>
-#include <linux/io.h>
-#include <pcmcia/cistpl.h>
-#include <pcmcia/ds.h>
-#include <linux/can.h>
-#include <linux/can/dev.h>
-#include "sja1000.h"
-
-#define DRV_NAME "ems_pcmcia"
-
-MODULE_AUTHOR("Markus Plessing <plessing@ems-wuensche.com>");
-MODULE_DESCRIPTION("Socket-CAN driver for EMS CPC-CARD cards");
-MODULE_LICENSE("GPL v2");
-
-#define EMS_PCMCIA_MAX_CHAN 2
-
-struct ems_pcmcia_card {
-	int channels;
-	struct pcmcia_device *pcmcia_dev;
-	struct net_device *net_dev[EMS_PCMCIA_MAX_CHAN];
-	void __iomem *base_addr;
-};
-
-#define EMS_PCMCIA_CAN_CLOCK (16000000 / 2)
-
-/*
- * The board configuration is probably following:
- * RX1 is connected to ground.
- * TX1 is not connected.
- * CLKO is not connected.
- * Setting the OCR register to 0xDA is a good idea.
- * This means  normal output mode , push-pull and the correct polarity.
- */
-#define EMS_PCMCIA_OCR (OCR_TX0_PUSHPULL | OCR_TX1_PUSHPULL)
-
-/*
- * In the CDR register, you should set CBP to 1.
- * You will probably also want to set the clock divider value to 7
- * (meaning direct oscillator output) because the second SJA1000 chip
- * is driven by the first one CLKOUT output.
- */
-#define EMS_PCMCIA_CDR (CDR_CBP | CDR_CLKOUT_MASK)
-#define EMS_PCMCIA_MEM_SIZE 4096 /* Size of the remapped io-memory */
-#define EMS_PCMCIA_CAN_BASE_OFFSET 0x100 /* Offset where controllers starts */
-#define EMS_PCMCIA_CAN_CTRL_SIZE 0x80 /* Memory size for each controller */
-
-#define EMS_CMD_RESET 0x00 /* Perform a reset of the card */
-#define EMS_CMD_MAP   0x03 /* Map CAN controllers into card' memory */
-#define EMS_CMD_UMAP  0x02 /* Unmap CAN controllers from card' memory */
-
-static struct pcmcia_device_id ems_pcmcia_tbl[] = {
-	PCMCIA_DEVICE_PROD_ID123("EMS_T_W", "CPC-Card", "V2.0", 0xeab1ea23,
-				 0xa338573f, 0xe4575800),
-	PCMCIA_DEVICE_NULL,
-};
-
-MODULE_DEVICE_TABLE(pcmcia, ems_pcmcia_tbl);
-
-static u8 ems_pcmcia_read_reg(const struct sja1000_priv *priv, int port)
-{
-	return readb(priv->reg_base + port);
-}
-
-static void ems_pcmcia_write_reg(const struct sja1000_priv *priv, int port,
-				 u8 val)
-{
-	writeb(val, priv->reg_base + port);
-}
-
-static irqreturn_t ems_pcmcia_interrupt(int irq, void *dev_id)
-{
-	struct ems_pcmcia_card *card = dev_id;
-	struct net_device *dev;
-	irqreturn_t retval = IRQ_NONE;
-	int i, again;
-
-	/* Card not present */
-	if (readw(card->base_addr) != 0xAA55)
-		return IRQ_HANDLED;
-
-	do {
-		again = 0;
-
-		/* Check interrupt for each channel */
-		for (i = 0; i < card->channels; i++) {
-			dev = card->net_dev[i];
-			if (!dev)
-				continue;
-
-			if (sja1000_interrupt(irq, dev) == IRQ_HANDLED)
-				again = 1;
-		}
-		/* At least one channel handled the interrupt */
-		if (again)
-			retval = IRQ_HANDLED;
-
-	} while (again);
-
-	return retval;
-}
-
-/*
- * Check if a CAN controller is present at the specified location
- * by trying to set 'em into the PeliCAN mode
- */
-static inline int ems_pcmcia_check_chan(struct sja1000_priv *priv)
-{
-	/* Make sure SJA1000 is in reset mode */
-	ems_pcmcia_write_reg(priv, SJA1000_MOD, 1);
-	ems_pcmcia_write_reg(priv, SJA1000_CDR, CDR_PELICAN);
-
-	/* read reset-values */
-	if (ems_pcmcia_read_reg(priv, SJA1000_CDR) == CDR_PELICAN)
-		return 1;
-
-	return 0;
-}
-
-static void ems_pcmcia_del_card(struct pcmcia_device *pdev)
-{
-	struct ems_pcmcia_card *card = pdev->priv;
-	struct net_device *dev;
-	int i;
-
-	free_irq(pdev->irq, card);
-
-	for (i = 0; i < card->channels; i++) {
-		dev = card->net_dev[i];
-		if (!dev)
-			continue;
-
-		printk(KERN_INFO "%s: removing %s on channel #%d\n",
-		       DRV_NAME, dev->name, i);
-		unregister_sja1000dev(dev);
-		free_sja1000dev(dev);
-	}
-
-	writeb(EMS_CMD_UMAP, card->base_addr);
-	iounmap(card->base_addr);
-	kfree(card);
-
-	pdev->priv = NULL;
-}
-
-/*
- * Probe PCI device for EMS CAN signature and register each available
- * CAN channel to SJA1000 Socket-CAN subsystem.
- */
-static int ems_pcmcia_add_card(struct pcmcia_device *pdev, unsigned long base)
-{
-	struct sja1000_priv *priv;
-	struct net_device *dev;
-	struct ems_pcmcia_card *card;
-	int err, i;
-
-	/* Allocating card structures to hold addresses, ... */
-	card = kzalloc_obj(struct ems_pcmcia_card);
-	if (!card)
-		return -ENOMEM;
-
-	pdev->priv = card;
-	card->channels = 0;
-
-	card->base_addr = ioremap(base, EMS_PCMCIA_MEM_SIZE);
-	if (!card->base_addr) {
-		err = -ENOMEM;
-		goto failure_cleanup;
-	}
-
-	/* Check for unique EMS CAN signature */
-	if (readw(card->base_addr) != 0xAA55) {
-		err = -ENODEV;
-		goto failure_cleanup;
-	}
-
-	/* Request board reset */
-	writeb(EMS_CMD_RESET, card->base_addr);
-
-	/* Make sure CAN controllers are mapped into card's memory space */
-	writeb(EMS_CMD_MAP, card->base_addr);
-
-	/* Detect available channels */
-	for (i = 0; i < EMS_PCMCIA_MAX_CHAN; i++) {
-		dev = alloc_sja1000dev(0);
-		if (!dev) {
-			err = -ENOMEM;
-			goto failure_cleanup;
-		}
-
-		card->net_dev[i] = dev;
-		priv = netdev_priv(dev);
-		priv->priv = card;
-		SET_NETDEV_DEV(dev, &pdev->dev);
-		dev->dev_id = i;
-
-		priv->irq_flags = IRQF_SHARED;
-		dev->irq = pdev->irq;
-		priv->reg_base = card->base_addr + EMS_PCMCIA_CAN_BASE_OFFSET +
-			(i * EMS_PCMCIA_CAN_CTRL_SIZE);
-
-		/* Check if channel is present */
-		if (ems_pcmcia_check_chan(priv)) {
-			priv->read_reg  = ems_pcmcia_read_reg;
-			priv->write_reg = ems_pcmcia_write_reg;
-			priv->can.clock.freq = EMS_PCMCIA_CAN_CLOCK;
-			priv->ocr = EMS_PCMCIA_OCR;
-			priv->cdr = EMS_PCMCIA_CDR;
-			priv->flags |= SJA1000_CUSTOM_IRQ_HANDLER;
-
-			/* Register SJA1000 device */
-			err = register_sja1000dev(dev);
-			if (err) {
-				free_sja1000dev(dev);
-				goto failure_cleanup;
-			}
-
-			card->channels++;
-
-			printk(KERN_INFO "%s: registered %s on channel "
-			       "#%d at 0x%p, irq %d\n", DRV_NAME, dev->name,
-			       i, priv->reg_base, dev->irq);
-		} else
-			free_sja1000dev(dev);
-	}
-
-	if (!card->channels) {
-		err = -ENODEV;
-		goto failure_cleanup;
-	}
-
-	err = request_irq(pdev->irq, &ems_pcmcia_interrupt, IRQF_SHARED,
-			  DRV_NAME, card);
-	if (!err)
-		return 0;
-
-failure_cleanup:
-	ems_pcmcia_del_card(pdev);
-	return err;
-}
-
-/*
- * Setup PCMCIA socket and probe for EMS CPC-CARD
- */
-static int ems_pcmcia_probe(struct pcmcia_device *dev)
-{
-	int csval;
-
-	/* General socket configuration */
-	dev->config_flags |= CONF_ENABLE_IRQ;
-	dev->config_index = 1;
-	dev->config_regs = PRESENT_OPTION;
-
-	/* The io structure describes IO port mapping */
-	dev->resource[0]->end = 16;
-	dev->resource[0]->flags |= IO_DATA_PATH_WIDTH_8;
-	dev->resource[1]->end = 16;
-	dev->resource[1]->flags |= IO_DATA_PATH_WIDTH_16;
-	dev->io_lines = 5;
-
-	/* Allocate a memory window */
-	dev->resource[2]->flags =
-		(WIN_DATA_WIDTH_8 | WIN_MEMORY_TYPE_CM | WIN_ENABLE);
-	dev->resource[2]->start = dev->resource[2]->end = 0;
-
-	csval = pcmcia_request_window(dev, dev->resource[2], 0);
-	if (csval) {
-		dev_err(&dev->dev, "pcmcia_request_window failed (err=%d)\n",
-			csval);
-		return 0;
-	}
-
-	csval = pcmcia_map_mem_page(dev, dev->resource[2], dev->config_base);
-	if (csval) {
-		dev_err(&dev->dev, "pcmcia_map_mem_page failed (err=%d)\n",
-			csval);
-		return 0;
-	}
-
-	csval = pcmcia_enable_device(dev);
-	if (csval) {
-		dev_err(&dev->dev, "pcmcia_enable_device failed (err=%d)\n",
-			csval);
-		return 0;
-	}
-
-	ems_pcmcia_add_card(dev, dev->resource[2]->start);
-	return 0;
-}
-
-/*
- * Release claimed resources
- */
-static void ems_pcmcia_remove(struct pcmcia_device *dev)
-{
-	ems_pcmcia_del_card(dev);
-	pcmcia_disable_device(dev);
-}
-
-static struct pcmcia_driver ems_pcmcia_driver = {
-	.name = DRV_NAME,
-	.probe = ems_pcmcia_probe,
-	.remove = ems_pcmcia_remove,
-	.id_table = ems_pcmcia_tbl,
-};
-module_pcmcia_driver(ems_pcmcia_driver);
-- 
2.47.3

--
EMS Dr. Thomas Wuensche e.K.
Sonnenhang 3
85304 Ilmmuenster
HR Ingolstadt, HRA 170106

Phone: +49-8441-490260
Fax  : +49-8441-81860
http://www.ems-wuensche.com

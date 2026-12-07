Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613315;
	b=Aj/ktNE7bhjj5+kM8TyIp8CYPKSm9FQqXd//IueyvMoFrs/Z9/8mp3qJxfwEZSkBLivE
	 18oZwVdmms+1rTh6dAO4O250hNAluMIBuL+eOyI+xdia3q5oRuJd6MTZEb4CSNjwSRp3V
	 hzNNldpO/h6diB0ntaK+6e8mJHKTEEOORlhkTwE8HjVZ+Kj8RK4z09f/GZh0NQjnUx3BI
	 XNf/j/df/VYzAcarUNF9vI5EYcy2xwMSorYUQUOAQfckPNpmAusf6o/CBTaLyc7p2GYSq
	 8X2Fb3smq992gCC4Nuuq9zH864bCSDy9v1IQoJHxvoYSTkba5abw295vpwX/J+okf0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613315;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=llmti6uiqlII6duyx3OnKMvcIHEy6iFaMWwHeD6AK68=;
	b=t3GpZx9P76VAPzL7nW6nUrWzVT67abfCE0YLzlKVnyBVJEZ8PDZLAv4rJiRY3ZL1/XSZ
	 GpYFiXtEOwS6UjLcXd1FFoXw12Cq1qWL8oPgfVc8qGsq7yZ7wkQJQDmDhL/UXCs0H3Jgy
	 OcxeUidyLK3zpsFeMMLMs5d8oFH9s8lFlOfUx+3R1T8pIRvsNVSgUx1+wPE0JIZnrN6+9
	 q72uPd+g/ENlUELDhvnsNnA5YN1VaFVMywq5+V9d7pXzZb2bpeEWexICU7J4Yt8raHT64
	 NnRc+mMQ6fIuL9gtYb7ikrbSjDFRvpryEbmD8x2Qwlxd8xgIf1MHeIxUMlMoHSu2SBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BfC1ZSkk;
	arc=none smtp.remote-ip=74.125.82.196
Received: from mail-dy1-f196.google.com (mail-dy1-f196.google.com [74.125.82.196])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58D25606A333
	for <linux-can@vger.kernel.org>; Mon,  7 Dec 2026 03:15:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58D25606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BfC1ZSkk
Received: by mail-dy1-f196.google.com with SMTP id 5a478bee46e88-3869f03af6aso3528014eec.1
        for <linux-can@vger.kernel.org>; Sun, 06 Dec 2026 19:15:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796613314; x=1797218114; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=llmti6uiqlII6duyx3OnKMvcIHEy6iFaMWwHeD6AK68=;
        b=BfC1ZSkk5XGH+3NGgIrKvl55LDG9UG6rw0tET+hy63q6vv/EefPTKaqf+1mZP6/RBh
         xwQjdWRCalN0AEak5edCTZ2idbs3+ELTG7GKeqHb7eZ+gCww5l7DEr3lhYtT+zHQbQTZ
         SM3lOvtcrIHkELlCht2RnilRi9QZdLmnqko2pSrGC7ZnpEC1ICXgku7YAW/M0Nv/Kra+
         X2RqIkJg2gxvXDumQBDOEov8LR/j8AkUXs/LP1ItNVSu8ozHbJyYCO8BzWui/GrkaUV/
         3Sf5BTaa2m9cuSQJ/LFsie7pgVnLJ0R2a1hHKa6ayoWnKXDKKySnobfs/vIBCHJ26s5L
         FTdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796613314; x=1797218114;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=llmti6uiqlII6duyx3OnKMvcIHEy6iFaMWwHeD6AK68=;
        b=V66lUZ+bTaODzGzXOKzQVn/ayoW8m7r8eIrQHaoK0Y4dJNql30nHTpL/Y5pTIv7BUW
         hgwiAVnXSpHxKXNSfxwSqrTgo7tkXVyPtUDiDpwVRa16gK+s87Mqw39X21N44kIgD7ts
         /Bi/YorvzHIotYZTTq8uq7uq2TVsfswZyAvt3m4Jrz5kaLiMc4eVNi8W4593TPuDerJD
         sBnMbz5GQlw/cabCHknEPt2mta/vDEvfsk/IqcGZX5r7lZ7ARb6eJJ9FxBg9gD7cVgga
         RGaCYwfiuP/BSWbExnugnRh3ydU7CZRpFHkgkYyNknv7zF37h+cdjIgyzpGeEOG0Yo+h
         I/+Q==
X-Forwarded-Encrypted: i=1; AL+hErHlRodxHeGb1F6l3ZC1dl+SvLJ45tV3HfqPm7gBehkmMcPByPmgOBUlwbDzrkiJd6wMycyjGccLWUw=@vger.kernel.org
X-Gm-Message-State: AB4q+uF30+ugbU3tggOmLte1raiJ309/FJk4xVG+b27EfVn+NMeuAz6f
	yOTRJYF275jgqF/A0nEza8unN0VUTBsKvr6VyLB5qXTnRvgJU0fUQtCTPcsH0pV6
X-Gm-Gg: AZFdTZdg1Fob19SDaTuYe/GJ8G8psFYpMSu1wMmQyZZ73kOK7J+HLn4XgnkE7aZHchy
	vwrq0q8SwLTgtQZwGi/8DjSrmMk172G4hKMVA9BBU0oRheCJfmfxJ8J00IiEV51EvfMOBSn+4aC
	tRSm8osrtUR0kUeu5OQJzI/H/+Wihp3d6Hiu49PfHW+g/3Qf2r+YbV/SS+LRI8yxbpARKu9Dykh
	hBciMCjqsB2bBcHQDyD71tEPJP/bmyxmYdWxvfo7ETBTYtS4ghsCFlWISd/TLbrbDHJRZXkdhx/
	jss59KiJGZKMVs8mhOnBp3zOUaGaudN7xU30FzvSU23TBPEfuiX14c0BxusiLY66NeqFPfVdvp8
	hgCR1/aYdApouTdEzQadjgRSeCpJfThBNpYq6ZZVKTgxAyvSqKMS4Wx1jy25F1TKPIX4L4P9fIG
	N2c3Ci0Yft0spVUqVBd73DtnOMiz9+SK4ZQoVgo0v+Wu2ML6pcDctT/m95zGvE+C8ApPxeivPRR
	TDedZ/Nk+B+8WuLZ66m5AvowmA2vb0jt0aKAHWUxRSPAbw3OdyCwRaTMNSailKslF3td74eHm32
	uDS08beIGR1rI/XghduCp3l+qzzVpPhWF7lxClXnrG6X90rH3OzXsZtOkJGKkbWRKcyRPjyn2t+
	rKtsLKRi1eWzSRyvSe3qLETOet0naQAVuUWs0i7z+nlZm4H6RIyXtJApZR6rngcDqYgQ8NiawO7
	fEe9/mkiQ0ZW6szfJYTDk=
X-Received: by 2002:a05:7300:81:b0:386:b4f1:dab0 with SMTP id 5a478bee46e88-38742bbf464mr11514931eec.1.1796613314312;
        Sun, 06 Dec 2026 19:15:14 -0800 (PST)
Received: from ethan-latitude5420.. (host-127-24.cafrjco.fresno.ca.us.clients.pavlovmedia.net. [68.180.127.24])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c6a6sm37674747eec.5.2026.12.06.19.15.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:15:14 -0800 (PST)
From: Ethan Nelson-Moore <enelsonmoore@gmail.com>
To: Marc Kleine-Budde <mkl@pengutronix.de>,
	Lucas Martins Alves <lucas.alves@lumal21.com.br>,
	Jakub Kicinski <kuba@kernel.org>,
	Siddharth Vadapalli <s-vadapalli@ti.com>,
	linux-can@vger.kernel.org
Cc: Ethan Nelson-Moore <enelsonmoore@gmail.com>,
	Vincent Mailhol <mailhol@kernel.org>
Subject: [PATCH] can: replace GPLv2 license headers with SPDX-License-Identifier
Date: Sun,  6 Dec 2026 19:14:46 -0800
Message-ID: <20261207031506.12262-1-enelsonmoore@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Several files in drivers/net/can contain GPLv2 boilerplate text in their
header comments. Replace this text with SPDX-License-Identifier
comments.

These changes were largely scripted.

Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
---
 drivers/net/can/c_can/c_can.h          | 5 +----
 drivers/net/can/c_can/c_can_main.c     | 5 +----
 drivers/net/can/c_can/c_can_pci.c      | 5 +----
 drivers/net/can/c_can/c_can_platform.c | 5 +----
 drivers/net/can/ifi_canfd/ifi_canfd.c  | 5 +----
 5 files changed, 5 insertions(+), 20 deletions(-)

diff --git a/drivers/net/can/c_can/c_can.h b/drivers/net/can/c_can/c_can.h
index 029cd8194ed5..cc251629ff34 100644
--- a/drivers/net/can/c_can/c_can.h
+++ b/drivers/net/can/c_can/c_can.h
@@ -1,3 +1,4 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
 /*
  * CAN bus driver for Bosch C_CAN controller
  *
@@ -13,10 +14,6 @@
  * Bosch C_CAN user manual can be obtained from:
  * http://www.semiconductors.bosch.de/media/en/pdf/ipmodules_1/c_can/
  * users_manual_c_can.pdf
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #ifndef C_CAN_H
diff --git a/drivers/net/can/c_can/c_can_main.c b/drivers/net/can/c_can/c_can_main.c
index b3b321d9ce68..129b45a8c92f 100644
--- a/drivers/net/can/c_can/c_can_main.c
+++ b/drivers/net/can/c_can/c_can_main.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * CAN bus driver for Bosch C_CAN controller
  *
@@ -19,10 +20,6 @@
  * Bosch C_CAN user manual can be obtained from:
  * http://www.semiconductors.bosch.de/media/en/pdf/ipmodules_1/c_can/
  * users_manual_c_can.pdf
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/kernel.h>
diff --git a/drivers/net/can/c_can/c_can_pci.c b/drivers/net/can/c_can/c_can_pci.c
index 093bea597f4e..91934af733f8 100644
--- a/drivers/net/can/c_can/c_can_pci.c
+++ b/drivers/net/can/c_can/c_can_pci.c
@@ -1,13 +1,10 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * PCI bus driver for Bosch C_CAN/D_CAN controller
  *
  * Copyright (C) 2012 Federico Vaga <federico.vaga@gmail.com>
  *
  * Borrowed from c_can_platform.c
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/kernel.h>
diff --git a/drivers/net/can/c_can/c_can_platform.c b/drivers/net/can/c_can/c_can_platform.c
index 75607b1afd2e..04559a0ba003 100644
--- a/drivers/net/can/c_can/c_can_platform.c
+++ b/drivers/net/can/c_can/c_can_platform.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * Platform CAN bus driver for Bosch C_CAN controller
  *
@@ -13,10 +14,6 @@
  * Bosch C_CAN user manual can be obtained from:
  * http://www.semiconductors.bosch.de/media/en/pdf/ipmodules_1/c_can/
  * users_manual_c_can.pdf
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/kernel.h>
diff --git a/drivers/net/can/ifi_canfd/ifi_canfd.c b/drivers/net/can/ifi_canfd/ifi_canfd.c
index 9eecfe5a87bd..15264ed89d13 100644
--- a/drivers/net/can/ifi_canfd/ifi_canfd.c
+++ b/drivers/net/can/ifi_canfd/ifi_canfd.c
@@ -1,3 +1,4 @@
+// SPDX-License-Identifier: GPL-2.0-only
 /*
  * CAN bus driver for IFI CANFD controller
  *
@@ -5,10 +6,6 @@
  *
  * Details about this controller can be found at
  * http://www.ifi-pld.de/IP/CANFD/canfd.html
- *
- * This file is licensed under the terms of the GNU General Public
- * License version 2. This program is licensed "as is" without any
- * warranty of any kind, whether express or implied.
  */
 
 #include <linux/clk.h>
-- 
2.43.0


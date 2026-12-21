Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797842110;
	b=toKyWEl9F1Q9T/G9wUpRXoQBVXl97bX5Z6d+bAEkz/gGHEp95wA3XYsP39h/p+1w22ZQ
	 7sbid/HzUDRx5ZsgyJLX2kiqiSARQx0tefBWPRVMEAtayxzU+5TFGpdDXbWP3yh+u1bkk
	 3WziWatLkeEtS5JiPFKFDeJcPKkdJtzhU/BODsoh9XYGNf2NumN0VVnFZaYSyYCCmTy1Z
	 HAk0HLI3a6y/Ayx68c5jEmJjQ79JVy659nGvX/UyYemGUgC1uZ1h+NbgJGKrUJWovQWE1
	 rPrCNDkxtVxBmHn90rzAZfRzf6ubmaQWuIB3ppFvM/l7LO7aK7Plm1DlZ9Jt1em3SWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842110;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=wuVmm4omfjYlwXsLYa7PlQlEkTve/14bGI5/kiMNy0E=;
	b=OF25jd8Qsz+isiucY3/YThh/DvimR+vwOgEoH0bVKwQT45VqDtHbG8e5hRgs6AQQltI+
	 D0rozWMwsbAqSvyclt9d6vWy0YOzuW6FJAYYrjv6jNLDnk0+sVvxwr2I1y97wGUdbEI1w
	 xC3WY385rU2gjocMNTiK6T9+rtjzTwcCJ6qrf3bCDykjgn2FkNiQ6erWJLRFAu00FTUbG
	 DF+ytVjJE8Rv9San9J2PlqioPYA4QdSk8nSBOvk3S8/Rdjf/FgVrHCS/CYJXQqLo1Itd7
	 7TuJHyYYRiXiTDMS0GKk16Uu0x2hhvC3LMwvSfBLaqKQM3GzY7USMtGz3JAvzBTJOmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=brS2eNlT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B545A606A31A;
	Mon, 21 Dec 2026 08:35:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=brS2eNlT
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797842110;
	b=J4wEUb9ycP/hMvEtb1if8zgVJnTFQMusi4oM10p5o9T2A29FOIIFAGljE1FyPRd97NP/
	 feiCRaxK1BNG0njVIZoRcGB17LVA9BtqTRV9+hp3zsgSu4WOInQvziGEC9ioROpJSm3xw
	 4MOafLOBURZmbY3t6OVz3rBePR6ji1k5DkmtOpEqIVhyT+EKU2BUyVYCm8TBmtS/RI8HK
	 ubP6zlJlgdw6dRkIeMN72wc8oTaUk5pYqjQ0Y9ygXDXYpUtGTnpX/kY+SZnynLtK7suwA
	 +GZlTl7ad/3rfZpKbfhTQa73nO+KBhQX34qWC+H6rRYa81HoNMZvfk9yPMfA3LpD8Mw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797842110;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=wuVmm4omfjYlwXsLYa7PlQlEkTve/14bGI5/kiMNy0E=;
	b=27HQUWNwyJL89WNlUsBRIWz9MVmojcR+9X72AoCycTdZHh4la1Rq+aYwDlCe2c2Dz56U
	 J1p5lpcGdiYiTojQhtSd5/Wm5G4gJ9ZX+6PrCeAybMd7aQCGGPUnwplKtYl2jwvUCqaOl
	 wMZe7NXQ3mt5Rp7PpUJA5OXhWedATv2l+VvUuKKjrIG1Awotj48iicbjTMXqaWdMmXycS
	 VbrMJY9p7Av8V/LkPWS/1yM/fpGLv5rBV4WCCGXHaNRJc4l1sqij4Sh+0arMDCs8C1zdF
	 7l246TtIAAuqjvk/GkwSRD1oKWlccnnCUlWBsbwbs4ArD2B1V68HTY0Qb/AvslVAacA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EE46D1F000DB;
	Mon, 21 Dec 2026 08:35:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842110;
	bh=wuVmm4omfjYlwXsLYa7PlQlEkTve/14bGI5/kiMNy0E=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=brS2eNlTd6IT9HLZJAcOzyd3SdQR1antYMk1m78kFx/qM8L2Gz+/5hb0cwAbEmsi8
	 EtGxT/zvM76h3EPLcccA83Xj03abx/IPaZEhwiokPK9uTVPQDZS5T+6hY5Na/Ekm+b
	 IYRXecDwZQxF5JflEUdxGvwOJyK15NoGUkprcjjBQjyCqgSgvTLZAQ/i1kkIbXLuBT
	 EvEDizCmW4YUbUtSZ6G31BL3XXgS7j/BmV8BZrzS/+Wb4RbvNoEYvSfTtOK5z7nA1p
	 5MBXFmTcbM3HqeXsyMds7PIEjPb40p3wR42xrJrE2CdHDTXVlkLu5XfckrT2SLtwjd
	 osqDjPjHmpuVA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 52AD3560E3;
	Mon, 21 Dec 2026 08:35:09 +0000 (UTC)
From: Peng Shun via B4 Relay <devnull+pengshun2007.gmail.com@kernel.org>
Subject: [PATCH v2 0/3] Add CAN support for SpacemiT K3
Date: Mon, 21 Dec 2026 16:34:59 +0800
Message-Id: <20261221-k3-flexcan-v2-0-1fbf9acd43e6@gmail.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22OTQ6CMBCFr0K6dkxbSwFX3sOwKGWAUSimRYIh3
 F2KW5ffy/tbWUBPGNg1WZnHmQKNbgd5SpjtjGsRqN6ZSS61kKKA5wWaHhdrHCiVK1Nokdc6Y3v
 g5bGh5Si7lz8O7+qBdooN0VGZgFB542wXpYhR7ihMo/8cJ2YR43/3ZgEclORNymVqdKZv7WCoP
 9txYOW2bV8qcx//zQAAAA==
X-Change-ID: 20261219-k3-flexcan-4484a9618d67
To: Marc Kleine-Budde <mkl@pengutronix.de>, Yixun Lan <dlan@kernel.org>
Cc: Vincent Mailhol <mailhol@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
 Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
 linux-can@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org, 
 spacemit@lists.linux.dev, Liu Changjie <liucj1228@outlook.com>, 
 Peng Shun <pengshun2007@gmail.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797842107; l=2657;
 i=pengshun2007@gmail.com; h=from:subject:message-id;
 bh=QmjgKKE/X644g5EzE3pEpIxz3OkaroLxt/JYPX5tsUQ=;
 b=fbDAd8Gswao89IjFGCHrr8JN4e/IUKd3Fx84uv73I/2xAVqrsmfsXnBYVybQiCGNpBb7S3kq9
 VCpaJKg/lGfD/oRhb76XoO9criZTOyzIl1qaamg+ajyAGuEk9XFn2wd
X-Developer-Key: i=pengshun2007@gmail.com; a=ed25519;
 pk=PcxB1P611n3ND8UiPiuKGNas9VBq2nchxephyca3YYk=
X-Endpoint-Received: by B4 Relay for pengshun2007@gmail.com/default with
 auth_id=1927
X-Original-From: Peng Shun <pengshun2007@gmail.com>
Reply-To: pengshun2007@gmail.com

Add the five FlexCAN controllers in the application processor domain
of the SpacemiT K3. The separate RCPU controllers are out of scope.

Patches 1 and 2 are based on the K1 series [1] in Marc's
flexcan-spacemit branch (3e4f6134a287). Please take them through
the CAN tree. Patch 3 also applies to SpacemiT for-next
(88a521f887ab) and can go through the SpacemiT tree once the
binding is in place.

I tested the unchanged binding and DTS on a K3 BS01DCMA with a
7.4-rc1 based kernel and the K1 driver. I enabled all five ports
in a test copy of the RV2768 DTB and ran internal loopback on each
in turn. With SocketCAN local echo disabled, each port passed 100
Classical CAN frames, 100 CAN FD frames without BRS and 100 with
BRS (500 kbit/s nominal, 2 Mbit/s data). No RX/TX errors or drops
were reported. I had no external bus.

I also tested CAN0 on the vendor kernel with an instrumented
FlexCAN module. With local echo disabled, the RX mailbox received
100 standard and 100 extended RTR frames in internal loopback.

The K3 interrupt table [2] lists INT0 and INT1 for each port.
Only INT0 fired during CAN0 loopback. I couldn't trigger a warning
or error-passive transition with the pins disconnected, so I left
both interrupt columns as '?' and asked SpacemiT about INT1.

The binding and DTS passed dt_binding_check for fsl,flexcan.yaml
and riscv dtbs_check in v1.

I used OpenAI Codex to compare the BSP with the K1 series, draft the
patches and commit messages, and run tests over SSH and serial.

[1] https://lore.kernel.org/r/CH5PR19MB997156F41FAD95AC9CE2D38588AC4C2@CH5PR19MB997156.namprd19.prod.outlook.com/
[2] https://github.com/spacemit-com/docs-chip/blob/main/en/key_stone/k3/k3_docs/k3_usermanual/07_interrupts.md

---
Changes in v2:
- Add the K3 hardware feature row to flexcan.h at Marc's request.
- Pick up Conor's Acked-by on the binding.
- No changes to the binding or DTS diffs.
- Link to v1: https://patch.msgid.link/20261219-k3-flexcan-v1-0-420f5025a676@gmail.com

---
Peng Shun (3):
      dt-bindings: can: flexcan: Document the SpacemiT K3 controller
      can: flexcan: document SpacemiT K3 hardware features
      riscv: dts: spacemit: k3: Describe the five AP CAN controllers

 .../devicetree/bindings/net/can/fsl,flexcan.yaml   |  3 ++
 arch/riscv/boot/dts/spacemit/k3.dtsi               | 60 ++++++++++++++++++++++
 drivers/net/can/flexcan/flexcan.h                  |  1 +
 3 files changed, 64 insertions(+)
---
base-commit: 3e4f6134a287b47d13b6a67841be2e3b50f2c837
change-id: 20261219-k3-flexcan-4484a9618d67

Best regards,
--  
Peng Shun <pengshun2007@gmail.com>



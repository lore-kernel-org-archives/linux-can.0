Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797615532;
	b=1dZqSx54vRGo/ranpXUfpv2uNJOy0XzGANdaXmF854RqYA4kv43mnUIG439k8oBAogLi
	 I56HcJuxdnACFepXbw5QvFumKhWWlHmzuMgJ4D7bIB8Ev9QSwSrdrIj37grK42AHLh9Ez
	 qLN7evPlOylKeXMTmStdGXux6xLxnV6Kc5NzuZQt2KIzRZqUDjG4a8RMfJMLtIp/GfIvr
	 5FSat1N1ZilA8a+6nSUrs6FXCMvyHmZlMd1uAZBWsFiRFgjGGQCwQdOJMefBvF+38WR7q
	 jheipOJXhWEZNwNexDt7l1l/GDl+Jg29zzuwEmIvnCFGMWqzGtw7qXuP8G4MZKWZCQg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615532;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cwujviXBLN+cpB9j9TCcExlySECFSYUFlf4ggs6DfXk=;
	b=EqhQC/OExtzcd3SIh/CYRDtCqWPNswKxHfFxuAmsVTShgrGsjS4ZH6g5HOlEUbJ/3Z3V
	 vXSM1C6WZTkLaHaqgSBhLzi5UfqYp2YUZrEGBKGpb67C4m0O5f9GXrLd3vc+QUn01IXDB
	 O0vYdy7J6pMozH6P44rRYEHNn9YqJHo27xrclvZoZNllIqwJnRqm70GqN5QskBPhMCkxH
	 Nwt5eHKqeL8ExP7mkNDvOkHHQlvMDcoiLDAffoImiYPqHks1KXrjGtWWdLkSiBlP4gzgX
	 Da60E4PAI2hnpKOYxw4efzHd6gyOWVICfCwbsnW3VHJ8IsqLNgycHG9cbpQORbmpX/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gbqvc19Z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC224606A32D;
	Fri, 18 Dec 2026 17:38:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Gbqvc19Z
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797615532;
	b=sd4de7cxY/goU2pmvPmWk5fHfQlch/8qJcyQEuJQqvHfJabr5iXufH/rOw1AkkGIQLbu
	 GBGwjhmZV8fGABQvYqfo8DHcu2AvY9bmCDdseD98g27NEJzUrN42/SXmA78GamJAHI+zP
	 y9etUsGl1unV6J1A4aIh0K0BJxFRL6iE5cUub5t6OFPCF2IhHfHquAUsppWFCO522GDuY
	 /ZKGfrpANrZdDIpBc6FTcO984sNMI7lVxiDviFNeTgpaVMCJB2mrlGggWVEp6/twH9f9r
	 KW5DfNAd31JnCL+gsLUW0C8ZlQ7K1gvAx0RdCLNyN61uAbr65TLR73iXxtmsDtfelgQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797615532;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=cwujviXBLN+cpB9j9TCcExlySECFSYUFlf4ggs6DfXk=;
	b=ycShzHxLW0dvG5zL7usOXITDuR4K8ku7ovqJhxuybHz8iqTrN1UUZMUOtADSYqIBHvCR
	 F+2guZYoFcnYYGIi/bZm08o/oKMRdg1jvTYXcPC+mZJ/L/pIWeF5xT+EWQQrSREmdoedj
	 pa3jHVv7akKVlZYJkoUi8QF5ocg0Fk8Z+C8chbKvoQSBR2nGZYZOzaq3W5hL0ZzQQw9sk
	 9AFwELPRP9MCPYU/6gMFkcGGOhRhZzA2D052Phrkpz16xdCuO+CY66iSGNoXxAsa1yvE8
	 aN0agcoMd7gT0YbUMuM9mIGpJaDxlKkbJMjE36bHKvsXdXm1Dsc05LPNPE8MBDY5Yjw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3308F1F000DA;
	Fri, 18 Dec 2026 17:38:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797615532;
	bh=cwujviXBLN+cpB9j9TCcExlySECFSYUFlf4ggs6DfXk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Gbqvc19Zu0Filb41HcZs78N/G1tV03xBBitIxV5d87M0boxaasUYxx9XokLS3Dm6q
	 iwaY6RMKcRGezd6Z9Ms0VacaSeOXgGzXR1HLnj7bauQub/aVAZZO+F2lltCOucIFN2
	 7znZpiT0PlowYFoNCA7MM7naLkDozT4YZpramprj+F/za5uPEdMxUzXtpq8hmgttru
	 r2jimg0BGmNDqphUZE/Jt5PKV11/151ql1OXNIIVepbJejCjfSRKp56jhLHZNJ02Eg
	 IZgtqP8EKW4iqwOEaE6oppU+/N7p/Ae3HkoFSC8NsZbZyG8Nli8cRlb0ttUR5TTv5j
	 qiNYX4rfiXPiQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id AFBD955416;
	Fri, 18 Dec 2026 17:38:51 +0000 (UTC)
From: Peng Shun via B4 Relay <devnull+pengshun2007.gmail.com@kernel.org>
Date: Sat, 19 Dec 2026 01:38:47 +0800
Subject: [PATCH 1/2] dt-bindings: can: flexcan: Document the SpacemiT K3
 controller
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
Message-Id: <20261219-k3-flexcan-v1-1-420f5025a676@gmail.com>
References: <20261219-k3-flexcan-v1-0-420f5025a676@gmail.com>
In-Reply-To: <20261219-k3-flexcan-v1-0-420f5025a676@gmail.com>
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
 Peng Shun <pengshun2007@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797615530; l=1026;
 i=pengshun2007@gmail.com; h=from:subject:message-id;
 bh=6CpGTU0FbAMBJSH4HTeAHW3sCyfhql469UVmCJKfqFQ=;
 b=6Tr6h3SnX5xqbRIRTrENKdEneTdJzq6L9ULYHD9rhQjnYv+v+V43QfuqSdqkPJYe8PVb8xbe3
 6nwck45LSf4BJCWTAYTgS0u0mUMCBVYctN6UoBzM11ZDFwDYYwPcS2p
X-Developer-Key: i=pengshun2007@gmail.com; a=ed25519;
 pk=PcxB1P611n3ND8UiPiuKGNas9VBq2nchxephyca3YYk=
X-Endpoint-Received: by B4 Relay for pengshun2007@gmail.com/default with
 auth_id=1927
X-Original-From: Peng Shun <pengshun2007@gmail.com>
Reply-To: pengshun2007@gmail.com
Content-Transfer-Encoding: 7bit

From: Peng Shun <pengshun2007@gmail.com>

The application processor FlexCAN controllers on the SpacemiT K3
use the same register interface, two clocks and reset as the K1
controller. Add a K3 compatible with a K1 fallback so that the
existing K1 driver can bind to these controllers.

Signed-off-by: Peng Shun <pengshun2007@gmail.com>
---
 Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml b/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml
index eeb5272..f28caa5 100644
--- a/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml
+++ b/Documentation/devicetree/bindings/net/can/fsl,flexcan.yaml
@@ -27,6 +27,9 @@ properties:
           - fsl,lx2160ar1-flexcan
           - nxp,s32g2-flexcan
           - spacemit,k1-flexcan
+      - items:
+          - const: spacemit,k3-flexcan
+          - const: spacemit,k1-flexcan
       - items:
           - enum:
               - fsl,imx53-flexcan

-- 
2.56.1



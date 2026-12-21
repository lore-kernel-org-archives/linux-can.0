Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797842111;
	b=Zn+tWA3wiYQ73aUfYpw4XF9Gkzp/Xg35QytCN+qUZ4Ls7Jlt3H/afg+hOklDThroFWH6
	 BnzBhQJMqsrHsgBUVu/h5jcE75p6RiHkTO4mPNlv0e/QyPeM7GTa5Id5O/qqCNEOogxrL
	 bfslzIYRzgUxqkMx4I1VCsnmQoZUUFCqrZGLdUPvp+uiKfVaizLsrHiZCIW0nGtthrMmz
	 3hWTNNtAzohgYTNHbay6hy+bEm5wfTeSMDsUCTzZUynlkwjyTUpUTZYhvLqQBjgEBPWoF
	 vKlzCcRh+qDHyb5f8dyfWwUfw0jXFJNgpVxmBSDNkkVETNW4MDVqRJufU5B7AGpkX/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842111;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sLVuJvK/hYCvrM6nxQKyVSAHhjsKyuaJRolTSDVDZ6U=;
	b=qScFyxiWcvKse1qxfFWnf6Tkcm170Na8m/LhCenYnQ1RcG/icUm1tQ6/1hla8K2+EBS0
	 wFBFDSAcFlb6TlKww0iSDwu7WoxkEtQs07Qu4ue6iI3ttEuT3axD7GdGYIFwadt4xlIsb
	 BZxVCa/IBffCizhp6HRO0ZwutTfX5603viXcI9ayubN5vh62mU8r44pO6d0R7sPQKbyDG
	 IP08o5hHfUWJ18NPESPMm36gdpAb1CAuqUHT5+2iHtLr/8P+xxTgVCoOjVY2O0N504pdo
	 7jU0BcRsR2QvUbR41yEMxF+lB9YoB1zxHoyekgvjYOir47kdu1LjBjZ6WeJNk+paorw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BoDVTXZc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44127606A680;
	Mon, 21 Dec 2026 08:35:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BoDVTXZc
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797842111;
	b=Pnpm29b3sY9AUV+zmnTSo2wlkKTQBPzLnSwv2wshcQMN93JXKp6D4HyhS5kXXBs78L+m
	 tf2dD9wxG3nvHE+IGg+iqL0EcsHZ0EizpiGGJIoc70XhquumwqX9+3tsEhP/9pHY4c8UI
	 u1dd/CJsODUmVKOpuZxUW3nuRJmQ27TktH7guVXD2xZce642ntuOWLkAkZ7EBF6mufKIu
	 iLTwaRQaCiy8JqBGneU9ZyGSiKoXnGupd5N/lgVchmrtbXqwVPR6Qlx5AvubDQeSKcS6i
	 XK7XSGli2ZU0i13qWqmzSdi4oh22KFudIC8CWA+fK938sGOVOwQZCrTixUePrXiHuAw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797842111;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=sLVuJvK/hYCvrM6nxQKyVSAHhjsKyuaJRolTSDVDZ6U=;
	b=Hu3irEA+B5iwHFPUH72ziVZGSzznBmbp6/arZkdtnIVO/dirGzbr3q0vbBdneUDdDYIX
	 RkaUW3vjElKJedupGFsDJRZa5M4ScFD2YMOemVbf1nUNvrOwTJlj+l9MN+WNzpBM9/6vd
	 o3Sj34Zoa2ccCtldzyc3w3uzCMCvBHXunI3gcx2QJC4NQbtCYo8KcEQvULRY9LCmc72rJ
	 wcEZprYT1Y4fPDuLXALZIYaDkKVZgw8A+2NFi3Sh+d0/0ZYTZ8PTiPbW+/ZTE47G7NAhF
	 qYm2gNG5CeV/lzYswlytvCLnI5G9I4yWjfBitP2AYUEb/EYlcOVCVsq9pvbuwkyw6NA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 430251F000DD;
	Mon, 21 Dec 2026 08:35:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797842111;
	bh=sLVuJvK/hYCvrM6nxQKyVSAHhjsKyuaJRolTSDVDZ6U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BoDVTXZcgS3S1cJAPrs9OoJQEEbq8DY1hmMxhBMIWPJ7cg0bXmDtGuJk6fxvol6IN
	 SnNP4g3rpP7ui6D8RGjYVSDboOPRpZbkDJByy6H3dVj0o/cFSwpCLfpuQYhw9vObdr
	 WwOZQH0ER5Y6PEv4B0VQFkkqZKNkkFNgNUJG2pGyhk9hxQ6tc/7h1LLziCv1vMlO9N
	 4WK/gypKvu0YDMRH19hoREQdn8QRIzJgRFRaNVlNUo+wHiNV0baciVIun5e8ykUvgd
	 Kyl7jL7hYW0/br3WYxLBMUqqelMjEZ4cIDM1PKbK8P+nFuDgGLgFgSaSFPflXAfE/h
	 tUwoDaOfyFpVQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C73C1560F3;
	Mon, 21 Dec 2026 08:35:09 +0000 (UTC)
From: Peng Shun via B4 Relay <devnull+pengshun2007.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 16:35:01 +0800
Subject: [PATCH v2 2/3] can: flexcan: document SpacemiT K3 hardware
 features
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
Message-Id: <20261221-k3-flexcan-v2-2-1fbf9acd43e6@gmail.com>
References: <20261221-k3-flexcan-v2-0-1fbf9acd43e6@gmail.com>
In-Reply-To: <20261221-k3-flexcan-v2-0-1fbf9acd43e6@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797842107; l=1422;
 i=pengshun2007@gmail.com; h=from:subject:message-id;
 bh=Vba62CkUghSIWDOV3dJaPlnmBGZgkXcLX2zYqgJJAvA=;
 b=D0AWFw787kXZ0GyqJZdLGR7xnJNqiK9Oy8IdLLOlN3hz57KlqEpHKo9qxT1mMaQwj0Q+Z5oLf
 zKnil60/QxUBdqjKYNjz0SV7XpJ6nNq8fnQBr1JeWd1Hi8iP9+StcOJ
X-Developer-Key: i=pengshun2007@gmail.com; a=ed25519;
 pk=PcxB1P611n3ND8UiPiuKGNas9VBq2nchxephyca3YYk=
X-Endpoint-Received: by B4 Relay for pengshun2007@gmail.com/default with
 auth_id=1927
X-Original-From: Peng Shun <pengshun2007@gmail.com>
Reply-To: pengshun2007@gmail.com
Content-Transfer-Encoding: 7bit

From: Peng Shun <pengshun2007@gmail.com>

The K3 user manual describes 128 message buffers with an 8-byte
payload, memory error detection and correction, and CAN FD support.

On a K3 BS01DCMA, CAN0 received 100 standard and 100 extended RTR
frames in internal loopback using an RX mailbox with SocketCAN
local echo disabled. Leave the warning and error-passive interrupt
fields unknown until the interrupt routing is confirmed.

Link: https://github.com/spacemit-com/docs-chip/blob/ac1d1b2c32f9aa82131684c261f76d834a5ca408/en/key_stone/k3/k3_docs/k3_usermanual/14_connectivity/can_fd.md
Signed-off-by: Peng Shun <pengshun2007@gmail.com>
---
 drivers/net/can/flexcan/flexcan.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/can/flexcan/flexcan.h b/drivers/net/can/flexcan/flexcan.h
index 36cf746f93b1..fa0c230704d6 100644
--- a/drivers/net/can/flexcan/flexcan.h
+++ b/drivers/net/can/flexcan/flexcan.h
@@ -33,6 +33,7 @@
  *  LS1021A FlexCAN2  03.00.04.00     no       yes        no       no       yes           no     64
  *  LX2160A FlexCAN3  03.00.23.00     no       yes        no      yes       yes          yes     64
  *    K1    ?         ?                ?       yes        no      yes       yes          yes    128
+ *    K3    ?         ?                ?         ?         ?      yes       yes          yes    128
  *
  * Some SOCs do not have the RX_WARN & TX_WARN interrupt line connected.
  */

-- 
2.56.1



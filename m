Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796848552;
	b=AYoYXxQJUhjb4sOTkX9dgAD57gB2buEwlhRRdTKKXsn/ScImYCkCCS/WMe/Sg11SwsSp
	 lghzGEwpdE3KpbLSVwIg+CFlP21K8vcu5rri6/m/EDlknpKuIxMUixF7FJbssG5rZJBm7
	 TxOoOqdwL6h3W0VjOgsvWgZ/NIx7Pr9OoevlSyZt+dyWdPOq46pEWuFRbGLU+mBoYRZbB
	 KpdbO9FRrc6ADD8FwcE07nx2H1WfQUBWIA65hCpKw1M38mpu9w8Z50hTah8E3ZFDyctA2
	 qT+NcPesT7V/nmEKvh7AwjbX15mDDcb6LnzRgvg5bYAEPiUHitJr8Bc7d8mkVn3t9Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796848552;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=043KNqkT6iQP32QOK8qyM34x0zwdarDQyszlNZYnHj8=;
	b=i9dt5fZLYuKlwjkQt1QrmJ0TelQOXeL2hzJR9orDxFTaf2LTPy7O7r5SaAk7tQR3mxrq
	 2VmPePbt568okgBpNZsmeEpl72eXqetOkiviMHsyDfpXWPRtsFYE4pF9vzm+kyv2cAWQo
	 UmY26/fsglEvNqMyTTvR+dWw6uFdQGpFEDq8M4gPPv8Pb+c0v5v1XG5Hqyrko6H6rsrTV
	 YTHvplxfqd9fxAuBbtHvHoJ19Ma+ZRgU0NOAnNCVN0vehf+kaWqxiqaDpSnF6twBQzV1i
	 sMV9c4CUmB8ZxwrtOE8vU2dSZASRVhqYT0EieC8VbS4ykIVAmHk6x0j6Sxesw253oGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pmv9wxCE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BE5F606A33E
	for <linux-can@vger.kernel.org>; Wed,  9 Dec 2026 20:35:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pmv9wxCE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7552B1F0092B;
	Wed,  9 Dec 2026 20:35:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796848551;
	bh=043KNqkT6iQP32QOK8qyM34x0zwdarDQyszlNZYnHj8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Pmv9wxCE96lOJmuoLsJybMci7bVAs78PPf8ezh+QAUVzAQp3RYjZ6kFAuSjIcugQO
	 Klzf3H1ulPAfYJGUNDnQIhFm3kbPju83LNyyXpC1v3fSErDlRkU8HPJ7IbiM335t65
	 xxoDYJ/BG2d0UYG2IfuPpHfIH5YENZ8NqWxV6eN+80sbUTU2+uYFlspxjrJT1XG1Oo
	 Rkana6yjQdiSWnN1XRk7bMFL+v3Zip5HOGUxXRAoS5uWPwpVEahvLVCAHJERw5a7Yy
	 Q6p/RMKUeE/uD7pKv7rfhdJ+VBuB0YQitDFLtfHqOj0bue7GSrME0YZgb55NS0fPjO
	 i0yw27FtdOBaw==
Message-ID: <sashiko-outbox-259637@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 21/33] can: isotp: ignore
 CAN_ISOTP_CHK_PAD_DATA without CAN_ISOTP_RX_PADDING
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261208203310.3507667-22-mkl@pengutronix.de>
References: <20261208203310.3507667-1-mkl@pengutronix.de>
 <20261208203310.3507667-22-mkl@pengutronix.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 09 Dec 2026 20:35:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] can: isotp: commit message claims no Fixes tag despite Fixes
  trailer
--

commit bf23880aff2ca313a273648c1cf679d66760a797
Author: Oliver Hartkopp <socketcan@hartkopp.net>

> can: isotp: ignore CAN_ISOTP_CHK_PAD_DATA without CAN_ISOTP_RX_PADDING
>
> CAN_ISOTP_CHK_PAD_DATA checks the padding bytes of received frames
> against the rxpad_content, which is only defined together with
> CAN_ISOTP_RX_PADDING. iso15765-2.rst documents that CAN_ISOTP_CHK_PAD_DATA
> is ignored when CAN_ISOTP_RX_PADDING is not specified.
>
> Together with CAN_ISOTP_CHK_PAD_LEN the flag is ignored as documented and
> only the optimized frame length is checked. But when
> CAN_ISOTP_CHK_PAD_DATA is set without CAN_ISOTP_RX_PADDING and without
> CAN_ISOTP_CHK_PAD_LEN, check_pad() does not ignore the flag but rejects
> every received frame: SFs and the last CF of a PDU are dropped with
> EBADMSG and every FC aborts the transmission with EBADMSG.
>
> Ignore CAN_ISOTP_CHK_PAD_DATA without CAN_ISOTP_RX_PADDING in this case
> as well, as documented. As this flag combination has never been able to
> receive any PDU, no working setup depends on the old behaviour.
> Therefore the patch has no Fixes tag.
>
> Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
> Fixes: e057dd3fc20f ("can: add ISO 15765-2:2016 transport protocol")
> Link: https://patch.msgid.link/20261208-getsockopt-memcg-isotp-v8-12-9048=
c0f3919d@hartkopp.net
> Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>

[Severity: Low]
The commit message states "Therefore the patch has no Fixes tag.", yet the
trailers include Fixes: e057dd3fc20f ("can: add ISO 15765-2:2016 transport
protocol"), which queues the patch for automated -stable backporting.

Should the Fixes: trailer be dropped to match the commit message, or should
that sentence be removed (and Fixes: placed before Signed-off-by:)?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208203310.3507=
667-1-mkl@pengutronix.de?part=3D21

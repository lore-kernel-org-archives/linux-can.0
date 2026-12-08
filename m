Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796756477;
	b=X8eICaDR6pFEfxtG/k5TSD+G+DM+MX/IYhxLt8T+tj/AB595Qkc9A6+zHn2jsm5yXdiM
	 n5/1m2FO8mJ0R2gIZTuLQJPCAJrR9X2J3JBV9PnNSZbq/dFFxPJBOB+Ghx1f56+X1jm9b
	 4030MgCOS67wGTsA3i4lJJyiQWYMS9XSHdVrnAyu4k/Wc7xk8uESS3zqZPgUwJS59SuAi
	 ZnIlzeSpcrKQtWJhwyBiDKgQs1rI/J/mx+Wob2n9x01vX6KsI68UT7IhHfKr/gMg3QOQe
	 KF5/rlEnipx4GDePbuatu2tnORyn9X2jAJ4DGbxPqUGUks/GQAuRLFEfVVUrTfSHC5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796756477;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TyBPDFCVXIi1ebMkmCAkOoctdJD7WXqbcwNEfh1Vf7s=;
	b=e154qTbUiRRv8XXof0i9KDphJRYsDzItioB5yu7xXbBNL27rKzqmi+kGOWyJSPCk0lEO
	 KRTwjT65x5OPD1QBhEBBcyWhkdkaATa7ZLyaX5sti3Nfuhnu0knI+gqL3tpuR2a0cecdK
	 GIkMqTlHQM6FKhkS4UB4azhS/Iabrjx9Y77J1eSlJj5JVmiZcN7nveLdRBi+7ABeM/hgk
	 IVS/0OSP6kXtNLh4RdlPpIOt+34lab69Vh2pU3hJpGpasvezWnLCoMkl0hm89PmBatwQO
	 nK6Tkg78U90/BmQcatWp6SN9AF14DguxFd46BjJ2jw0XE8Ubl8IXFT9OLXOxSMxvzTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e7ZGQFrs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 504B5606A31D
	for <linux-can@vger.kernel.org>; Tue,  8 Dec 2026 19:01:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e7ZGQFrs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B59ED1F00936;
	Tue,  8 Dec 2026 19:01:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796756476;
	bh=TyBPDFCVXIi1ebMkmCAkOoctdJD7WXqbcwNEfh1Vf7s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=e7ZGQFrsKkklgbkkY/9tQhYLljcVRIiS90Kppjt5KC3vkyCazD9R9SfafzUr/1nX+
	 qd7Ou5GBMHRartWQld6twvRnGcV6guIrFIiQCjcA31Ue4hn82NeMNmeDelQy2TU746
	 pTx25/Eg5bA867iN9UcXuUpKMRCJ8zZCSIAjzLQ2+j2o70Bj8Yq37WaYdRQb0ydCyX
	 JBNT2yjPJ3HcC7MZy5Y+2osOyafipS359VnY3megYWy5kKKGmaGv9q0TW3aySyxnfw
	 vnFVJqR/auvblNCn4dwGGTJ0vwTApnBfRfotktw60DfRsuROFtUr8O0NDoe4RPtbQC
	 3D9kFSvczhKaw==
Message-ID: <sashiko-outbox-257287@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 2/9] selftests: can: add J1939 test helper
 header and library
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261207190025.3268261-3-mkl@pengutronix.de>
References: <20261207190025.3268261-1-mkl@pengutronix.de>
 <20261207190025.3268261-3-mkl@pengutronix.de>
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
Date: Tue, 08 Dec 2026 19:01:16 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests: can: j1939_if_index() returns 0 instead of -1 on
  lookup failure
--

commit ff5c9ba2a87f3fb4150f3f95c08e488909535229
Author: Oleksij Rempel <o.rempel@pengutronix.de>

selftests: can: add J1939 test helper header and library

This commit adds the shared C helper library, kselftest harness macros, CAN
gateway setup tool, and shell library for the J1939 selftests.

Link: https://patch.msgid.link/20261130-j1939-selftests-v7-2-2491693ccb8d@p=
engutronix.de

> diff --git a/tools/testing/selftests/net/can/j1939_helpers.c b/tools/test=
ing/selftests/net/can/j1939_helpers.c
> new file mode 100644
> index 0000000000000..5cbeb26d8404e
> --- /dev/null
> +++ b/tools/testing/selftests/net/can/j1939_helpers.c
> @@ -0,0 +1,506 @@

[ ... ]

> +int j1939_if_index(void)
> +{
> +	return if_nametoindex(CANIF);
> +}

[Severity: Low]
Should j1939_if_index() return -1 when if_nametoindex() returns 0?

if_nametoindex() returns 0 on failure rather than -1, breaking the contract
in j1939_helpers.h.  Because J1939_SETUP_IFINDEX() checks
ASSERT_GE((self)->ifindex, 0), a missing CANIF silently passes fixture
setup with self->ifindex =3D=3D 0 instead of aborting with the diagnostic l=
og.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207190025.3268=
261-1-mkl@pengutronix.de?part=3D2

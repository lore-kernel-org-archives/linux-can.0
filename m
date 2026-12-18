Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594258;
	b=hi+iXe6n5M9y62zunKco+k41G2ad224Jn9JOxs0g1klP/AvrccgiVfeVQmlmaAYWXrfc
	 s/8PKuaNC1dWu07wzymtCbgXemhBkuAce7JXtPqmFv6GA9CAk3Eqo3Eiv2K3Nnc+duxz7
	 R7fEkWAh5dBPEySbvbhrauFzlAo6Hjt0natFzOjogdDC12RWNKjT8jZ6OWpzQ3JSjz0wK
	 BkHv5Suh8lV/BJ/AewSlq9F+qU/e2TccCdmFK5bJpBj5IssN+EHMMyDpla6eHwyxvIs/n
	 URwdv9IbnXWWo8BKZsm9Reb66Fs3HC4rWzHoxNDC9xeSnyR60QqIEQ6YFt9/XAFZf9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594258;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0bEvfYs53s7os9IN6QN+B1PxFOkW3yGo4IaIWP4EGW8=;
	b=BNA5KzxpsSUqslXde4+ar5bF0VWnvuc7TfnpTtpO7F8QD65ljwJYVpgJBzQDu6HjolIa
	 /r183MZWEBjJxaMWhoDHapercvl/zZrPBr4Gb5POdmP+JiTlzjDxt/cvtAtkGNr+YFgVr
	 p+Qon9mVB1kXcK8kuU4jPG+2QyCQGnK+CO0OGNCCZksGDgLJXidbpg1+Kb1eLTmtE9J6z
	 MnRwrdB5O9giBcy7CSmypumr6CRLOee544F7Re3OSs5Jbzc6dy76PXoH+55uRz/EiWw6M
	 utoJf20SMiZURchPE7vNiaXpoL7664IGnLBn0EhfrQ4r00Q4avcUvDP9On+Fj9KkluQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NHPAixG/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FBEF606A33E
	for <linux-can@vger.kernel.org>; Fri, 18 Dec 2026 11:44:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NHPAixG/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BA781F008B4;
	Fri, 18 Dec 2026 11:44:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797594258;
	bh=0bEvfYs53s7os9IN6QN+B1PxFOkW3yGo4IaIWP4EGW8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NHPAixG/aRD87JIA0f5XRM+AGo7limKsr7gXyVXpXmlIf9yOWeI8ToDFdnRG9RXl/
	 UFLNW4nPRi0xqQL3sRTLe23J3l2UEfiIdOY3wX1crkQhTt9qvHKF2qd5nNnvte+bqx
	 Fylfhm7VQa4mZfM1LXs24seh1x+O8ONiYoSFC6XNHrJZOi8BSM9TZYoJzXm8d9gKtV
	 12z4AGMytHM+fhZOaPM+O5orGTSA/ltGlY06gQgPfwdf1+ko+QyUTC0YeYzVB2jLg6
	 Nyg/0pj5Ew505OcZc/EJ1R/iwa8fcUr3TeTHM2mwLZnHsI31YfNND+7kKPIvR+kM51
	 6fFc3JwJPr6Qg==
Message-ID: <sashiko-outbox-277490@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 4/8] can: j1939: convert to getsockopt_iter
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261218111320.787409-5-mkl@pengutronix.de>
References: <20261218111320.787409-1-mkl@pengutronix.de>
 <20261218111320.787409-5-mkl@pengutronix.de>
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
Date: Fri, 18 Dec 2026 11:44:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] can: j1939: commit message contradicts goto no_copy in
  j1939_sk_getsockopt()
--

commit 72a56f87afaaedd0a6b6ea733de3c9fddad2916b
Author: Breno Leitao <leitao@debian.org>

can: j1939: convert to getsockopt_iter

This commit converts CAN J1939's getsockopt implementation to use the
getsockopt_iter callback with sockopt_t and copy_to_iter().

Link: https://patch.msgid.link/20261109-getsock_two_can-v2-1-763f87fb49b2@d=
ebian.org

> - Restructure the chained if/else if (which depended on put_user() being
>   an expression) into a nested if/else block now that opt->optlen =3D len
>   is a statement

[Severity: Low]
Does this match what j1939_sk_getsockopt() actually does?  The code uses
an early exit with goto no_copy when len > ulen, followed by
opt->optlen =3D len and a flat if/else for copy_to_iter(), rather than a
nested if/else block.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218111320.7874=
09-1-mkl@pengutronix.de?part=3D4

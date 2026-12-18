Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594259;
	b=s9bdLMy+0KSk0kOhA1Drn+d4rDaUd8usjsy2Y1xe0DIrT2nGhUk1MQe/dus2vh7e67Gb
	 6OAKYm4OZGeuaWoivfkP19Co3nSKtQz8bx21g0IjlAa3EqqnKI/6SHrVKS3TbkfuN8obn
	 nnsBpej+IPkxXKrAIpQAbFVDopdPn3lrd74S9bnSkMH2ZL1ULYVNbpLIkZtg38EcLfKm/
	 LgPfYvwNPwuelno0zU0A+Fa1PObvkfpvlwzm1SzSl+6sNdVv1FbBujWw+nPL82aEtxdA7
	 WD5kceUf8x5hXYBrMdKfPWtXRRXWQ+yL8HXynd8XY8VRtmaQq/gR2X2pgvKr3fqkH2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594259;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kxjzIBK8k3ckjwmPxTBYPQv6uYbWW8FRxtRbSi6q6os=;
	b=a0z0h/PuiQE/sWS/Knx9Jy5nr8KaCF/ArwSr048u0an2kv7lm/yYvTuYlMMgBl37Wkam
	 nUgKSAsGPSeFX7HqhCE/tgp1fH3zJ6M0/4vI+Z6c5y2ecbYHEvxJvUzscUAPeXNS94Tye
	 UHSC87NfALepNflmEmuOT9UEPFRIKhkCw8FohOTNHyfbAh3jUdNO3vbMQ+qOZde31WmAY
	 nG72fOybEGmoQLwOPZFg/heakArAXmQA7IKeZO54LcGBYEnLfSOuNBU7IJxQda/Hz7LYu
	 5tIQYOIpOV/nmiCmlt2WhncUlDW1uqnLYz8aKDSgQDRGxjyB2X0O0xaNpi57nl7rHmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gT8c31oF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20A91606A33E
	for <linux-can@vger.kernel.org>; Fri, 18 Dec 2026 11:44:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gT8c31oF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BFFD81F000DA;
	Fri, 18 Dec 2026 11:44:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797594259;
	bh=kxjzIBK8k3ckjwmPxTBYPQv6uYbWW8FRxtRbSi6q6os=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gT8c31oFl6V7TtxXjZntqHiPn5fuabWUxoXpQqFajwlkzzQP46LpnzRYSfWno/5Nt
	 w9Nscd0iASwYziRtCM7S59IRzRY+c6WuPApNsvIhF8uPlowGMRCZX034tJ15ZhUb7A
	 q80tr63v6Ai0eXUKA15SIhhONZVt4oGQlfv+0F/60Dj3WnVu0hJq+ppfwkKRdprxxi
	 1lcP5RgWoEiVZF7NVfg8/6Dzmcorfyu0WfvPbyTCjrJgin85dbYQqZRnemUXQ7JFxK
	 AlR4d2iwSJZHfZFH/edF/iEdZXauL4uny7z7gzrAP6JSZSUwgW7xNcng0bw49mgZwd
	 8vfEGbN5UYVHg==
Message-ID: <sashiko-outbox-277491@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next 5/8] can: isotp: convert to getsockopt_iter
Reply-To: sashiko-reviews@lists.linux.dev
To: "Marc Kleine-Budde" <mkl@pengutronix.de>
Cc: linux-can@vger.kernel.org, "Oliver Hartkopp" <socketcan@hartkopp.net>, "Vincent
 Mailhol" <mailhol@kernel.org>, "Oleksij Rempel" <o.rempel@pengutronix.de>
In-Reply-To: <20261218111320.787409-6-mkl@pengutronix.de>
References: <20261218111320.787409-1-mkl@pengutronix.de>
 <20261218111320.787409-6-mkl@pengutronix.de>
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
Date: Fri, 18 Dec 2026 11:44:18 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] can: isotp: pass &val instead of val to copy_to_iter() in
  isotp_getsockopt()
--

commit b108ab4494f3a475399f3a1493d63cca099c1023
Author: Breno Leitao <leitao@debian.org>

can: isotp: convert to getsockopt_iter

This commit converts CAN ISO-TP socket's getsockopt() implementation to
use the getsockopt_iter callback with sockopt_t and copy_to_iter().

Link: https://patch.msgid.link/20261109-getsock_two_can-v2-2-763f87fb49b2@d=
ebian.org

> diff --git a/net/can/isotp.c b/net/can/isotp.c
> index 4032f83bf36ad..84c9f0963a3d8 100644
> --- a/net/can/isotp.c
> +++ b/net/can/isotp.c

[ ... ]

> @@ -1988,9 +1987,8 @@ static int isotp_getsockopt(struct socket *sock, in=
t level, int optname,
>  	if (err)
>  		return err;
> =20
> -	if (put_user(len, optlen))
> -		return -EFAULT;
> -	if (copy_to_user(optval, &val, len))
> +	opt->optlen =3D len;
> +	if (copy_to_iter(val, len, &opt->iter_out) !=3D len)
>  		return -EFAULT;
>  	return 0;
>  }

[Severity: High]
Should this pass &val instead of val to copy_to_iter()?  val is a local
union rather than a pointer, so passing it by value to the const void *
parameter breaks compilation when CONFIG_CAN_ISOTP is enabled.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218111320.7874=
09-1-mkl@pengutronix.de?part=3D5

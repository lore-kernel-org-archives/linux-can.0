Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796368379;
	b=I4aJxkM31sEL0FWKOa9YFi0jvGUcMKRgVSjkwOWqhp7+3l1oARuMIfUnmdZjeeL7Z9jf
	 AVNv64qeucFE0JrPbltfen1d4iu8PGmJN6cyD4tnEHezAcwvdTm2o07nOpueTZZDWxuCW
	 NI3fruzDGw83FBONVDyB77LVA5KGNvo5PxPxbV7RVTFhj6xaHi/q3E9NWtRIJts6S6pb7
	 dKYOsikTLsc3bthQT7+aQMOb6Mbr9jTun6wQzrwFv2UGMZgkfikaYpw8J6pwJeNsZgkN1
	 wF4t/CgojickSVhj4pO0hiC/Ef3E+eXT6b6qGMrlPocmGWSc7o5HmOIHq8zT2DlutTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796368379;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	b=2zxQGFjK0XYatU2zENBKIx6jXz74b42QvJof9MtuQnIZMG1ADJldJHwN2bZli+Fmym68
	 r0gFieqBayVN5vVTNE1SDGtSQjZCF1IYqmFQFfPtAb6CmtITQaYM7Qnybm1ovHXUchqYK
	 EYqszXkI9S7AEXOpUNLpnEqqgJEXQUyajf7nvE5Agvo1T9NmaP3SOcPbzrmPDoJZq49Xv
	 z/Ywgo7+24pqF0yw2ss+xA9qgR7FqL/EE6DT1ZENVK6CVl/x0/2LMWXhR5TsI6x8r7rJq
	 4YvpFPOgC80eKQpJe8gtJwUrL5WwZ/qU/EKMUSKQm/3db/6RknrsdIxSwMXyM4F2qLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=elIlUBnB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CCC8606A32D;
	Fri,  4 Dec 2026 07:12:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=elIlUBnB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1517C1F000C2;
	Fri,  4 Dec 2026 07:12:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796368379;
	bh=oj2zs7YpNjut+Fle9NDI2/nVbuq1xcuWOh/20pAlrQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=elIlUBnBm0NcsMEQhxMVj+z96R3bM23Nihm2wzYdBol+4P3X6Y+dtKbPz3as9MDlO
	 2wWFazrKkevn63ePQSyjjq2zM/V+WD6J7QVdasWLLi0PUkuEnFxfbJkt5Y9BA/a+ix
	 GYaV4R5oKbEemyTtIjeBUzbHdHQLpThc0uwS9o7XAu6bJnZLYIBQcPJOvODk2jcLiN
	 Qu6JTi20NtXP9GHu055ssC/S8oGBXsltZMiJWapDqXHrv67fuYWY0KBM8KdSNPZmZ9
	 MRePuE1wpEyoartYIGWz1EuJmwzdAZamos9Qz2vl7DJcrva0ghDBSFJlaaIWpVsq8Y
	 s1cOMQXb4W5ow==
From: netdev-bot+sinfo@kernel.org
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: socketcan@hartkopp.net, mkl@pengutronix.de, linux-can@vger.kernel.org,
 netdev@vger.kernel.org
Subject: 
 Re: [PATCH net-next v2] can: gw: reject frame format changes in UID updates
Date: Fri, 04 Dec 2026 07:12:58 +0000
Message-ID: <179636837858.3305.11425912204965930346@kernel.org>
In-Reply-To: <20261204070726.53955-1-dennylin0707@gmail.com>
References: <20261204070726.53955-1-dennylin0707@gmail.com>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

 - Whether the issue was actually triggered, or is only theoretical
   (e.g. found by LLM and not proven at runtime). If it was triggered
   please include the symptoms, like the stack trace or kernel messages.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.

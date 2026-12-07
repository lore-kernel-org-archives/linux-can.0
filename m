Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796670035;
	b=IHjFsTn7lBcnoo/EYNCMhVGXM+coyMCeK1hyGboPLckcsnib3iiCi070CsHv3xGAt01q
	 5IvScb/IF8lM1z6cZWMF2wRFHUyCHmgVITI2CSfp2KNa8fZNXKKZQmT01gBdiyA0YutLL
	 8N29eExAUcFy76pssHkOiGRsjO0gL7R4Ss/PyQGoEnaLBJP94eFZVM5u8fVFdvTJhD9k/
	 0EIyXJbPc5sn3cIfbPv8GYkUk/CWY354xDWIda7w7lOwjrVXmQwwspqM5mRcCPaivqoNG
	 Vgdm68kUx2dC7hkmOmZChai9cniEoosHjH/7gQJrpyaQ5Zw/yEgfUskz9o3ihwf5jdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796670035;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vR6LfZqA67Vl/UKhwRi9uDp5pTjf/dlRLvNxWBE06kg=;
	b=bF9VL8B6Gf2xncPmO6iiRdNfeDjvCa4UZARE9RHTNy70ti27cOav1opF1xahOoM9dybO
	 dvH5lYeyXGRjWp6mH56zFj4CWYomaXPTK4KtwNnyiyY9Kszof5pPXOcDrVJn8X4RHF8fL
	 gkg1Ktojr5Klm44GW+4MEOPUAqbPeQqDj9uaZdjvNk/z3J8d17ZIDTREwvd7j969fEqT0
	 ldCSwSU3MiCbzZ2JbyosWDAzIs5fECyedFp+J48Ce2U7H3aDyk1UuCapJxSxcNO3iFuPA
	 pWC1nl4GBQvb3fxu78TWA0FnM+pYYtQo/mVcstLfwiSIyEgyvMHEyp3ELmYh5uA1wTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=XzwDphAE;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 419ED606A32D;
	Mon,  7 Dec 2026 19:00:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 419ED606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=XzwDphAE
Received: from pengutronix.de (p20030102af17cb00e451786be06892e0.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:e451:786b:e068:92e0])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id EC51A205AC8;
	Mon, 07 Dec 2026 20:00:27 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796670028;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=vR6LfZqA67Vl/UKhwRi9uDp5pTjf/dlRLvNxWBE06kg=;
	b=XzwDphAEaHX7kD4cwQsVFGPubN7RdOrtAAsAGmYIBDmv1TWzImBKC1jxC9yQR+/2Z5tIFt
	MWSLZAU22p6gPsaMqGDtWs+XNn7QdcIalKLAWLHzhY5Jwd5BfH/29BEtkaZuZjrcvh0cI+
	k57SkeTp2FnrCLWQmNTjkO1pzWxr7dyMWYI13Hw7H5R0YhcxnoFtqR7UhibfxdVwBcj4+E
	7z0k2yoWnEfsIMRIGWNPJHQzNsXQy7nbZVSFfAa/psCUNcZedh1X5KNm0F34Tqjwr+GyM3
	WXvwFjbw+3JFOkSbsj6CGHMiOV4ow54XfseZ9Ao+H5W7uxuaMeLgkYZWGDqkyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1796670028;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=vR6LfZqA67Vl/UKhwRi9uDp5pTjf/dlRLvNxWBE06kg=;
	b=Lizccg9kRKZloom/skm5nPDWVYNtxpPocMV1MVXX1zIS8rz3HPrQmB4ghslt8VeSqWIIzU
	CfM6H4Kr8b2nAivazJZD9KuDsj0LySriJZfn41TItgQswEzcA+wcJbBxzxXCIcdY3pxsKx
	bujEFqYADeVWtaHFITpv6iScwy2zN5PHnCAzoW6yLNK0EX39GZ+7LGugPf4pHlRimMjbNF
	gSjs5781idIHd90u2sVYCt0DToIifBapHfdJs8nGkGAV5QGIGjercW//Gqb/n3bD9AoozL
	Tdho8fNi/PZ29bpeOH7ULxXK2xdHeW97vYJojWCNS7xPHIjUOpUxiXO5qOS0Wg==
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1796670028; a=rsa-sha256;
	cv=none;
	b=ehtYwxP1W7weoOutqILV3Ao9W6oMoiwbXSYypeQGTbh2P01qptqf+v1Eo9aVFPJ+5G+w/y
	ER02NC6hkjZMmiWOc9HkTQ3H0niuQLz7hGxEFuZ+xonOM3tU/BWLm45R+A4a+qCn7qu/+6
	WpIO/AYe+SaYz9neUkJkraZqDCOHgnF21f5CsQqhrz5TSJoUe94gwY9e1siN5p5dhjRELf
	NC7rjQMs0BnC2pK4gXF+TIpYZNxCjubgFDtLA9lfzAK5EHbhGNfczpcmFEbUUGLti2laXJ
	YMj0YhJjU7JuaAitFdfgmXtrJVoIHJVLJJ50FUTM48PY1G7+43KLeZ4wJFmvMA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
From: Marc Kleine-Budde <mkl@pengutronix.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	linux-can@vger.kernel.org,
	mailhol@kernel.org,
	kernel@pengutronix.de,
	linux-kselftest@vger.kernel.orgd,
	fmaurer@redhat.com
Subject: [PATCH net-next 0/n] pull-request: can-next 2026-12-07
Date: Mon,  7 Dec 2026 19:58:44 +0100
Message-ID: <20261207190025.3268261-1-mkl@pengutronix.de>
X-Mailer: git-send-email 2.53.0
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

Hello netdev-team,

this is a pull request of 9 patches for net-next/main.

This pull request consists of 9 patches by Oleksij Rempel that add
self tests for the CAN J1939 protocol.

regards,
Marc

The following changes since commit a16891a6c2f7d76bc491eacfe35e9e6408d7e4b5:

  cxgb4: reject zero-length write to the MPS trace debugfs files (2026-12-06 22:45:29 -0500)

are available in the Git repository at:

  git://git.kernel.org/pub/scm/linux/kernel/git/mkl/linux-can-next.git tags/linux-can-next-for-7.5-20261207

for you to fetch changes up to 84c93910b202c76772e40bb963bceeb347376147:

  Merge patch series "selftests: can: add J1939 socket and transport tests" (2026-12-07 19:50:40 +0100)

----------------------------------------------------------------
linux-can-next-for-7.5-20261207

----------------------------------------------------------------
Marc Kleine-Budde (1):
      Merge patch series "selftests: can: add J1939 socket and transport tests"

Oleksij Rempel (9):
      selftests: can: install net/lib.sh with the CAN tests
      selftests: can: add J1939 test helper header and library
      selftests: can: add J1939 base functional tests
      selftests: can: add J1939 socket option and metadata tests
      selftests: can: add J1939 addressing and concurrency tests
      selftests: can: add J1939 wire-format tests against CAN_RAW
      selftests: can: add J1939 TP/ETP multi-frame tests against CAN_RAW
      selftests: can: cover J1939 transport abort and timeout paths
      selftests: can: check SO_J1939_PROMISC receive effect

 MAINTAINERS                                        |   1 +
 tools/testing/selftests/net/can/.gitignore         |   6 +
 tools/testing/selftests/net/can/Makefile           |  26 +-
 tools/testing/selftests/net/can/config             |   3 +
 tools/testing/selftests/net/can/j1939_gw.c         | 130 +++
 tools/testing/selftests/net/can/j1939_helpers.c    | 583 +++++++++++++
 tools/testing/selftests/net/can/j1939_helpers.h    | 327 +++++++
 tools/testing/selftests/net/can/j1939_lib.sh       | 171 ++++
 tools/testing/selftests/net/can/j1939_tests.h      |  99 +++
 tools/testing/selftests/net/can/test_j1939_addr.c  | 233 +++++
 tools/testing/selftests/net/can/test_j1939_addr.sh |   4 +
 tools/testing/selftests/net/can/test_j1939_base.c  | 241 ++++++
 tools/testing/selftests/net/can/test_j1939_base.sh |   7 +
 tools/testing/selftests/net/can/test_j1939_multi.c | 964 +++++++++++++++++++++
 .../testing/selftests/net/can/test_j1939_multi.sh  |   4 +
 tools/testing/selftests/net/can/test_j1939_opts.c  | 437 ++++++++++
 tools/testing/selftests/net/can/test_j1939_opts.sh |   4 +
 tools/testing/selftests/net/can/test_j1939_wire.c  | 202 +++++
 tools/testing/selftests/net/can/test_j1939_wire.sh |   4 +
 19 files changed, 3443 insertions(+), 3 deletions(-)
 create mode 100644 tools/testing/selftests/net/can/j1939_gw.c
 create mode 100644 tools/testing/selftests/net/can/j1939_helpers.c
 create mode 100644 tools/testing/selftests/net/can/j1939_helpers.h
 create mode 100644 tools/testing/selftests/net/can/j1939_lib.sh
 create mode 100644 tools/testing/selftests/net/can/j1939_tests.h
 create mode 100644 tools/testing/selftests/net/can/test_j1939_addr.c
 create mode 100755 tools/testing/selftests/net/can/test_j1939_addr.sh
 create mode 100644 tools/testing/selftests/net/can/test_j1939_base.c
 create mode 100755 tools/testing/selftests/net/can/test_j1939_base.sh
 create mode 100644 tools/testing/selftests/net/can/test_j1939_multi.c
 create mode 100755 tools/testing/selftests/net/can/test_j1939_multi.sh
 create mode 100644 tools/testing/selftests/net/can/test_j1939_opts.c
 create mode 100755 tools/testing/selftests/net/can/test_j1939_opts.sh
 create mode 100644 tools/testing/selftests/net/can/test_j1939_wire.c
 create mode 100755 tools/testing/selftests/net/can/test_j1939_wire.sh

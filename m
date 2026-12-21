Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873171;
	b=1yG5tUlHqSsUmG6SeWFVi3827fWK1lHKMwSRGs+3bQ+D3QOfldTPiLHKP5pvkrBnibjY
	 c/1fFzwKVW1v5sEgfJDScDkA9OR34xDiRl1905+GNYZz7ZEjRjuEr0GbiHtTjZCStJ4ip
	 VuL1Of9mcSCXSZpWTiIQBglBroJzbdZkO0vSCloDtOmCZyuEUlu/6rzlGTn/WEgo+mVHM
	 gsiU7v6NKKjXKoL9OJ3p3o1QqNd+h5THxuUwjnpvX8SzIqU4iK+DUZJecm/RzzTobRbix
	 qL1Tx7N3UZI9uF04xAH4MSoUCUc/ueQ3IP+8yulHU6vbmc28+oFRFc11bUIbKElFCoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873171;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=tq7kZozMbsFw8abuPz4vNIZYjT4lA4SthxahkjBnVjU=;
	b=lJKYGs11SBToVvRun5XQ+E4EpPWp6pcqjj05tNTFLDw9IIQVkkIGieY1OTealECT31XY
	 FXdQAihoeQ/V5FouWEG21cRSpIXympUzSY/Dd83q4R81/H1Ow0FzmZTlRgwVn+nLPrp6Y
	 H+bN0PwH1VFaUiBGUpYTDS9R5qisN/ZZGcl0HDA4cVkJiU1K2DtV96Fm4IoDx2+qxOpod
	 c59bjqUe3vXvP/1R56WsEXg5BXx0v0gX1GxunpVb+4YOnqzWq3Mhhb9YVuSNP94QUxf7i
	 Zlnjytn9NUvrO05kTONGBx/fJ3te/xq9i8a+h2B5KqlTbSUfE6xC6E8tCqQpre0rdbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cFJOH23t;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=gmifZvXr;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B630606A330
	for <linux-can@vger.kernel.org>; Mon, 21 Dec 2026 17:12:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B630606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cFJOH23t;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=gmifZvXr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797873169;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=tq7kZozMbsFw8abuPz4vNIZYjT4lA4SthxahkjBnVjU=;
	b=cFJOH23tXoTmRMeO+fu3jm0mQu5DaV4w3FJJwA/hBrI1oAPo59nK2BAoRF0XacJt7dcruv
	c6C3Eg5vakDrrmv3CCcdhS/0Gqzha2Vh01Rj3LA8pPcB8r93Fz3WZz7/1DGlmBLGkB23md
	/S/9rw382Jv1BG2kh7OnOzFxymwYLG0=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-530-fmPsKPnnM8ST5tqX7zsG7g-1; Mon, 21 Dec 2026 17:12:47 +0000
X-MC-Unique: fmPsKPnnM8ST5tqX7zsG7g-1
X-Mimecast-MFC-AGG-ID: fmPsKPnnM8ST5tqX7zsG7g_1797873167
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4eb7fe28a7eso2272920f8f.2
        for <linux-can@vger.kernel.org>; Mon, 21 Dec 2026 09:12:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797873166; x=1798477966; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tq7kZozMbsFw8abuPz4vNIZYjT4lA4SthxahkjBnVjU=;
        b=gmifZvXrknbna4XgIH17O8dEQqVhGAFFpXDY9fT6DF9gLSOr0AJ+zWUWhLhvi84rJn
         ciDf6syr1FDAaRlQCGsAZx+7l9t1XAUBSPWHf8qv236vQqo7IejLJL3hd3grL+dTwmFr
         aF+i1N9rZfhJymGmACzRRpJ2v4fqn3LoO8ELLaSE/4u9tBQJYZb8Lm/S47OoxJV/Fplm
         l0x3V8GvuxuKDSiljH1gaa1UcdgQiY/R+BIGsfrJgMNt20WZ8lNP5zzz0Yu2ZUFDJU8/
         okoPs3lbkkXhG6hBwPjs9G+6i3y2+kit0aL6FkD/OwANqvCxZUY3T/ezeGiGyetYW87H
         jL/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797873166; x=1798477966;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tq7kZozMbsFw8abuPz4vNIZYjT4lA4SthxahkjBnVjU=;
        b=DSLRyLkRPF/fi1rvxvZEXePtrnExyVci1O0xdkIm/+DBdSohEKb6N8ciKOunYs0Fkb
         h5q/QBEbZfulWz1KkLR/gmJEGlB0Kvoiv0/+RpCQkMNKwtFjMQS4wpgPqRcXE+BF5TrG
         o5kXFC9Iio3bpHV7Q7UF437IaL1URVkBOYhdTHqTjKhSzaU/XCxtsFx/TmO3uQOyOy7c
         EMf5yHvrjDM0bq+jxUC54tS3aPOLgts3Q3MBWu+sOM169EG+je/7SOnQIG6iuQW/kagY
         K0qwiXbOT66f3LfF1fhL+wgDiXK4RMRpSm9C5SS/kv0tlTk2u9jcP8IKYcvqdHirIGdr
         ufmg==
X-Gm-Message-State: AB4q+uGHWDwBW+B5esejLvVVz/aNuJYDX9ZKslhHhuFi14L9sDjujqE2
	X+QhaxMz5QImd/3e13sBQNdgZexfT77+PIg2OkYyu3WVa9VjnLec/IflSV1eQKblzq7+WAQSMBa
	b0jlwQSC8xUmJ5CzbOjkYWBgfaLjbDvgL7K1GdaZ/30coP9HivFFUdu4qaxanFw==
X-Gm-Gg: AZFdTZc226X3ZWg+YLXz5x8AN9i4b5DyJOegrhkvCeJDUP+Y58kNE7lI44UB2N/85Of
	4jmoV6GqWZEaWy8PUeEQU8IkGgN85pYcCg5KrsPo6Iwmk0Wlya70dq/FfeRAgFL6ZTULiLNlW3V
	qxCzErQF6U5ArK3GTpSH1YpBJOKqQuQN2gSjHaWFzQ4G9ghfJEDNHtu3i4IlHO5whnAmdlrTDrT
	bPC9ZDqmo3Bvn0pmY16m8hqlHPQO4oF7swdIDk6LHu270ymI0ivUuX+3ZT2Pn1Q429yRmf08E6K
	lMU74OCdxMcEDAAUzdRQ6f3o5hud2g8mXrDH5HIFQpjkFLLL99QuHfVAi1ECUHQT8xyePFayRBy
	sqqEfjBX8Gs7L/3eKaRqt7dT9PNilzSX/VHQeCN8eJ73G2VpbGaOkfsk3TCnH8DKlzcC+ymrWl3
	Pf2IJfElkdVUufHHcu9ul8j+BmI+5fLD8ghdLELW968kPYWZqYWPOtA5WSqYWpEGR3K0g=
X-Received: by 2002:a05:6000:40ce:b0:48d:ff71:dd87 with SMTP id ffacd0b85a97d-4eee32f1b04mr13219962f8f.17.1797873166448;
        Mon, 21 Dec 2026 09:12:46 -0800 (PST)
X-Received: by 2002:a05:6000:40ce:b0:48d:ff71:dd87 with SMTP id ffacd0b85a97d-4eee32f1b04mr13219909f8f.17.1797873166033;
        Mon, 21 Dec 2026 09:12:46 -0800 (PST)
Received: from fstornio-thinkpadx1carbongen11.remote.csb (host-82-59-63-236.retail.telecomitalia.it. [82.59.63.236])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff9af26cfsm220019f8f.14.2026.12.21.09.12.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 09:12:45 -0800 (PST)
From: Filippo Storniolo <fstornio@redhat.com>
Subject: [PATCH can-next v5 0/3] Introduce diag support for CAN
Date: Mon, 21 Dec 2026 18:08:37 +0100
Message-Id: <20261221-feat-can-diag-v5-0-b5d268f42cfd@redhat.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2XNQW7DIBAF0KtErEsFAxiTVe5RZQHDELOoHWHLc
 hX57qEsGtVZfv15fx5sppJpZufTgxVa85ynsQbzcWI4+PFGPMeaGQjohAHHE/mFox95zP7Go/U
 YkiEABFbNvVDKW9v7Yr9XI20Lu9ZmyPMylZ/2aJWtb5udFIfNVXLBBUhSSXZKenEpFAe/fOL03
 aZWePFedEcOlfcKjLNEGoN74+rFndBHrioPESkkYYOy6o3rPy6lVEeuK0foew1oNTrzj+/7/gS
 IQ5gNcgEAAA==
X-Change-ID: 20260529-feat-can-diag-d7acbf5e22c2
To: Oliver Hartkopp <socketcan@hartkopp.net>, 
 Marc Kleine-Budde <mkl@pengutronix.de>, 
 Robin van der Gracht <robin@protonic.nl>, 
 Oleksij Rempel <o.rempel@pengutronix.de>, kernel@pengutronix.de, 
 Urs Thuermann <urs.thuermann@volkswagen.de>, 
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>
Cc: linux-can@vger.kernel.org, Davide Caratti <dcaratti@redhat.com>, 
 Filippo Storniolo <fstornio@redhat.com>
X-Mailer: b4 0.14.3

In the current state of the art, it is not possible for userspace to use
tool like ss(8) to query open AF_CAN sockets.

This patch series adds the netlink can_diag interface for AF_CAN. Userspace
is now able to send a netlink request to request information about open
AF_CAN sockets that are retrieved by the can-diag.ko module.

Patch 1 is a fix that is required for the correct behaviour of the diag
module: the field sk_protocol is now assigned during `can_create()` instead
of being assigned only in case the CAN socket belongs to the j1939 transport
protocol. This is needed to the correct filtering of the can diag module.

Patch 2 introduces a list per network namespace containing open CAN sockets.
The list is protected by a mutex.
CAN sockets are added in `can_create()` to the list and removed from it
in the `release()` calls defined for each transport protocol.

Patch 3 is the core patch that introduces the userspace structures to query
and receive netlink messages for CAN sockets and the actual CAN diag module.
The latter will use the userspace structures defined in <linux/can/diag.h>
to filter and retrieve open CAN sockets.

In the current implementation, every CAN socket in the list is
returned to the userspace, however a filtering could be implemented:
Userspace could possibly request only bound CAN sockets or CAN sockets
belonging to a specific transport protocol (raw, iso-tp, j1939, bcm)
and so on.

An example of the output given by ss -cQpe:

Netid       Local Address:Port  Peer Address:Port  Process
CAN_ISOTP           vcan1:1110         vcan1:291   uid:1001 ino:50324 sk:0 users:(("can2",pid=9210,fd=4))
CAN_ISOTP           vcan1:291          vcan1:1110  uid:1001 ino:50323 sk:0 users:(("can2",pid=9210,fd=3))

---
Changes in v5:
- Reworked struct can_diag_req in the UAPI header: sdiag_protocol is
  back to __u8, removed the unused cdiag_ino field
- In struct can_diag_msg, cdiag_protocol changed from __u16 to __u8
- Requests with a non-zero sdiag_protocol or cdiag_states, or without
  NLM_F_DUMP, or with non meaningful cdiag_show values
  are now rejected with -EOPNOTSUPP using a single early
  exit check (Marc Kleine-Budde)
- J1939 NAME is now emitted with nla_put_u64_64bit(), using the new
  CAN_DIAG_PAD attribute as padding
- CAN_DIAG now defaults to n instead of m
- Enabled context analysis also for net/can/j1939
- Added mutex_destroy() for sklist_lock in can_pernet_exit()
- Removed unused <linux/can.h> include from the UAPI header
- Coding style fixes: no space alignment in variable declarations
  (Marc Kleine-Budde)
- Link to v4: https://lore.kernel.org/r/20261113-feat-can-diag-v4-0-c28842c74c95@redhat.com

Changes in v4:
- Rebased to latest net-next
- Implemented context-analysis and tested using clang-23
  (Marc Kleine-Budde)
- Commit messages now always target "can:"
  (Marc Kleine-Budde)
- Removed "depends on CAN" in Kconfig (Marc Kleine-Budde)
- CAN diag now uses `name_t` and `pgn_t` instead of
  `__u64` and `__u32` (Marc Kleine-Budde)
- Added my Signed-off-by on the 1st commit
  (Marc Kleine-Budde)
- Link to v3: https://lore.kernel.org/r/20260904-feat-can-diag-v3-0-bdcebf07b373@redhat.com

Changes in v3:
- Rebased to latest net-next
- Changed no-op functions from #define to static inline
  (Marc Kleine-Budde)
- In struct can_diag_req, sdiag_protocol changed from
  __u8 to __u16. Padding changed accordingly
- Added	CDIAG_SHOW_UID filter in UAPI header and implemented
  filter as netlink attribute in diag module.
- Split sockaddr_can into individual netlink attributes
  for isotp and j1939 respectively, instead of binary-encoding
  it into a single attribute (Sashiko-bot / Marc Kleine-Budde)
- Fixed indentation in /netns/can.h (Marc Kleine-Budde)
- Link to v2: https://lore.kernel.org/r/20260806-feat-can-diag-v2-0-832597ee4cb9@redhat.com

Changes in v2:
- Rebased to latest net-next
- Added a patch, suggested by sashiko-bot, that fixes an attempt
   to lock an uninitialized mutex
- Link to v1: https://lore.kernel.org/r/20260610-feat-can-diag-v1-0-021e3f1631a0@redhat.com

Change w.r.t. RFC:
- header relocation, from linux/can_diag.h to linux/can/diag.h
  (Oliver Hartkopp)
- file renaming, from net/can/can-diag.c to net/can/diag.c
  (Oliver Hartkopp)
- guard renaming, from _UAPI__CAN_DIAG_H__ to _UAPI_CAN_DIAG_H_
  (Oliver Hartkopp)
- handled J1939 addressing in sockaddr_can
  (Oliver Hartkopp)
- Link to RFC: https://lore.kernel.org/linux-can/20260402-feat-can-diag-v1-0-245b56434c1b@redhat.com/

---
Davide Caratti (1):
      can: ensure sk_protocol is always set on socket creation

Filippo Storniolo (2):
      can: store socket pointers in struct netns_can
      can: add can diag interface

 MAINTAINERS                   |   1 +
 include/linux/can/core.h      |  11 +++
 include/net/netns/can.h       |   6 ++
 include/uapi/linux/can/diag.h |  50 ++++++++++
 net/can/Kconfig               |   9 ++
 net/can/Makefile              |   5 +
 net/can/af_can.c              |  55 +++++++++++
 net/can/bcm.c                 |   2 +
 net/can/diag.c                | 206 ++++++++++++++++++++++++++++++++++++++++++
 net/can/isotp.c               |   2 +
 net/can/j1939/Makefile        |   2 +
 net/can/j1939/socket.c        |   3 +-
 net/can/raw.c                 |   2 +
 13 files changed, 353 insertions(+), 1 deletion(-)
---
base-commit: 73726e7bf8e67ff0c71e4034a23d16afb6412304
change-id: 20260529-feat-can-diag-d7acbf5e22c2

Best regards,
-- 
Filippo Storniolo <fstornio@redhat.com>


Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797333478;
	b=W0UqVALzw5bcUmzpPF0K1hWZ8NLvCnLyw3AJnDI/yuu6YXitlAu4q0D0ruKAt1rVd7W7
	 0BzCeHEV5dPqwLAv57uUu6JfjAf5wr4PHqbGSxs1RpYINZ44otNhsSu8zHGzzPpyRTr+w
	 Q1PFFfuNwW75v32SWCbgVrIcArbduyYmY9mZbK8IWZfGES1cKpbGy7J7IrUaWHT3nkoV/
	 T03Iq8zX1c2UzL5OglrlK2WovtVvYc8vtR6c+h44EkDUhQAQKr7mnDCh5YR+EObXEfVwj
	 52jTD/7Hn+otqhnKkUt7/hbXjHfLUcDM1Q/YujrSoTUHrkuWQZjVakpPxRP366DByvQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333478;
	h=DMARC-Filter:Received:DKIM-Signature:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0y7Bpc/KwJjmLQflAXb9TuVi7pvnQcQ2nnCJ6vISkAg=;
	b=v5TaAf7xN6Hu3+pjZ3hlR00u9TWKvGA4UJRhTi7lPM8uwpPWAOpMjMLFK1WeY+ZejkVY
	 u8+sB/fWyfnw0GJIkd14jCEs5SG/KW69nCRT28GgLRKVjATge5pH9rP/A/UPmKSHaUmPV
	 Y3wWiYO+NnvoRyqNhuBWVP4BWXaqfFabsGh1s8EWpZTU3VcpdB/2rJY4vCeXFeV7jhXtY
	 jUa060Xkm7qAutSPMKYuJguh3cuog5rLnpserrBdbvNAJfpeqrtbmUlMtR5TbBHJK1HWB
	 zgIzX6DnVCppA1v7kqsMevVlWA9nG7+zzqkckv0b0p2VFw+o7aXfbwNq7okAyusErMQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=pengutronix.de;
	spf=pass smtp.mailfrom=pengutronix.de;
	dkim=pass header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=bmnNzYKI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.203.200.13
Received: from mx1.white.stw.pengutronix.de (mx1.white.stw.pengutronix.de [185.203.200.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A299606A31D;
	Tue, 15 Dec 2026 11:17:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A299606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pengutronix.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=pengutronix.de header.i=@pengutronix.de header.a=rsa-sha256 header.s=20260414 header.b=bmnNzYKI
Received: from pengutronix.de (p20030102af17cb000aa232f5763dc5d2.dip0.t-ipconnect.de [IPv6:2003:102:af17:cb00:aa2:32f5:763d:c5d2])
	(Authenticated sender: mkl@pengutronix.de)
	by mx1.white.stw.pengutronix.de (Postfix) with ESMTPSA id 8EA70201E6E;
	Tue, 15 Dec 2026 12:17:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797333475;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=0y7Bpc/KwJjmLQflAXb9TuVi7pvnQcQ2nnCJ6vISkAg=;
	b=bmnNzYKI7CnZQy9ebeH1xrbzlU70AgFJ6P6e1KEk+LRhHOHusEHZ7Pqo1ppxLOIPp4iSma
	A9gqhGrtrdiuFp02CMjAmVYpfjIQI3aYYc5hOTvJUF+GFUjBWw8lUPOPn7mTXoezCrltmo
	IhpPtFWQ4gUanV+0LjhS1GJrrSUHvKAO0icE7xqyrHZVrJCnVhTFbKKcaQnhpx2HWMqZu0
	e4ZVBOVRmN0SvmsrJnwta+nGnWJCehRQ3rkEn2YSNeSL2YmAzWwfoQuPWl45ILkel4ATws
	LnjDu15ENSg7gVia8z3PnoGNj2+dX0WB7B53AqvCuMTWZb0PPT+CRORY8Wq7OA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=pengutronix.de;
	s=20260414; t=1797333475;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=0y7Bpc/KwJjmLQflAXb9TuVi7pvnQcQ2nnCJ6vISkAg=;
	b=V8kS3LYapTyu2r+2cWkfkj66ouI3vKRNjtlNWj+0s92TId8ohJBpV/MguIpEDu61VuLOWs
	5ZeELJVT1SyXClyoYWRwiddgr7NG8SgA0uHMOTDsb4Vj8Aq6D74Xv/Tr+fpY10K6MKk6qX
	U1be+4DRubIOXI/xsq08f45rHpdSeyyEv46Pp6BmFNn7SvhA28Nrpl2dMs8DGUffz5chUF
	/C9UqpcTtaF7ENMoFBDAwDxQHJjW8lw53EpxBWeM+W5QKFf8Uq8lOX0MVKx/Os6DZqioPz
	LYedi+SFc0pUJjrTv/AxOmpdm7rRuDZC/PDnD1zxKV5kGjMGSaZZ0U0yFXykJA==
ARC-Authentication-Results: i=1;
	ORIGINATING;
	auth=pass smtp.auth=mkl@pengutronix.de smtp.mailfrom=mkl@pengutronix.de
ARC-Seal: i=1; s=20260414; d=pengutronix.de; t=1797333475; a=rsa-sha256;
	cv=none;
	b=VrWFt3oPJ6jmc00wyMeAkEk4PNQe4oizxFmhhctzL9bvRRWJLtmiUwCh4FLkrXBttTLJGe
	UXZ7PozD/8wug9HSgfgM+QNjzKn4cO1+o929ZzwmCv7n+dpLPj/7izYB2919MvdI0X3rWM
	jDsvcf79y0n0zInwgMBDxD1qrYNMPf/lvXFH7ZoqZElJUFmt7ONBtl8s9A/UTjhKZ2jO4v
	04fhxMxJfp438ngPUnS7VmABcbwFvUhJa7mPEE19mAEQgZPtu/xTeaJG/78HT1ubV160We
	998DvMNJJ+nSw+N3taFCbdj3kTCetuW3abryG6XPn0ZkQiEZNb+Wrv+Argi39w==
From: Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH can-next v3 0/7] can: gs_usb: cleanups
Date: Tue, 15 Dec 2026 12:17:38 +0100
Message-Id: <20261215-gs_usb-cleanups-and-fixes-v3-0-a090c9774d84@pengutronix.de>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32QwW6DMBBEfwX53G1tY0zg1P+oosg2C3FVDLUNo
 ory73VM1FaqlONqd+bN7IUE9BYDaYsL8bjaYCeXhvKpIOas3IBguzQTTrlklJYwhNMSNJgPVG6
 ZAyjXQW83DKBNzVTfMCOlJEk/e8yLJH8jRjlwuEVy3Ddh0e9o4s36dnu2IU7+K8dYWVbcieIBc
 WVAodZCU8mFUHX9OqMblugnZ7fnDjNs5b92nB4e2fFkJwWvepQHyRr9z+66h/f4uaRPxXs3rQK
 CmcbRxrZwGHPRl1FZR/6+sS1yBlZS0D+tdvKsfORQ0a4XVVM21LB2rRLu+g2TD2WHoAEAAA==
X-Change-ID: 20261003-gs_usb-cleanups-and-fixes-bc71af91c666
To: Vincent Mailhol <mailhol@kernel.org>
Cc: kernel@pengutronix.de, linux-can@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Marc Kleine-Budde <mkl@pengutronix.de>
X-Mailer: b4 0.17-dev-f0275
X-Developer-Signature: v=1; a=openpgp-sha256; l=2544; i=mkl@pengutronix.de;
 h=from:subject:message-id; bh=y5TaFm3l5fxoEkw2obtv74FzQTAL1lIThpm/mhfE+yQ=;
 b=owGbwMvMwCV2xirl17qZay8xnlZLYshWVLy11uz7twvTq/1tm6sfOjat2jxNkMs61LdAdLfP+
 dczv4Tt7ChlYRDjYpAVU2RZ+uOEokCgQ2nvy4RJMHNYmUCGMHBxCsBEDt1g+J98YYPJhiXqfy07
 O9l3xazhtNv+4OKzkH8OkoJNSsLGdzYz/M+ZEx/Hc6SVddm2zy+0WTcveZEZdtpj0l6BLZeP/j4
 Xd5kBAA==
X-Developer-Key: i=mkl@pengutronix.de; a=openpgp;
 fpr=C1400BA0B3989E6FBC7D5B5C2B5EE211C58AEA54

This series contains all the cleanups of the "can: gs_usb: implement new
features recently added to candleLight firmware" series [1], as well as
some additional patches.

[1] https://lore.kernel.org/all/20260720-gs_usb-new-features-v1-0-427a8013c380@pengutronix.de/

Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
---
Changes in v3:
- rebase to 20261130-b4-gs_usb-fixes-part2-50df459390c1:v5
  https://patch.msgid.link/20261214-b4-gs_usb-fixes-part2-v4-0-df155ed6db9b@pengutronix.de
- Link to v2: https://patch.msgid.link/20261208-gs_usb-cleanups-and-fixes-v2-0-6425fe68619b@pengutronix.de

Changes in v2:
- patch #3: new
- v1 patch #5...#7, #10: upstreamed with can-next 2026-12-01
- v1 patch #10: moved to change-id: 20261130-b4-gs_usb-fixes-part2-50df459390c1
- rebase ontop of https://patch.msgid.link/20261208-b4-gs_usb-fixes-part2-v2-0-8ea2abd349a5@pengutronix.de
- Link to v1: https://patch.msgid.link/20261004-gs_usb-cleanups-and-fixes-v1-0-7b4b06244a77@pengutronix.de

---
Marc Kleine-Budde (7):
      can: gs_usb: remove unused define GS_CAN_MODE_NORMAL
      can: gs_usb: replace all GS_CAN_MODE_* by GS_CAN_FEATURE_*
      can: gs_usb: gs_usb_probe(): cleanup new CAN channel handling
      can: gs_usb: gs_make_candev(): reduce scope of variable bt_const_extended
      can: gs_usb: gs_make_candev(): sort evaluation of device features
      can: gs_usb: gs_usb_receive_bulk_callback(): reduce scope of several variables
      can: gs_usb: gs_usb_receive_bulk_callback(): no need to assign CAN_ERR_DLC

 drivers/net/can/usb/gs_usb.c | 114 ++++++++++++++++++++-----------------------
 1 file changed, 54 insertions(+), 60 deletions(-)
---
base-commit: 8bfefbc8a65696fc8ce2beb5b981bc3bfb298a7b
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/netdev/net-next.git main
change-id: 20261003-gs_usb-cleanups-and-fixes-bc71af91c666
prerequisite-change-id: 20261130-b4-gs_usb-fixes-part2-50df459390c1:v5
prerequisite-patch-id: 3572d58d64be2e580332c265df33305ba5435e52
prerequisite-patch-id: 7daf6bf6a08fdd529cc48da5d882dc401ee915c6
prerequisite-patch-id: 208706372bb797d663be095174e4eaa62946c264
prerequisite-patch-id: ed8854216691918efacc2e3e9573e15e4b69243a
prerequisite-patch-id: 5fa6db82ecff6300c87b07e7dfa40f16ebb582f6
prerequisite-patch-id: 141596bcae3ad08426b876232aba41ffce9e4022
prerequisite-patch-id: c5637c9399048378c79547dbf6e2ef915ec02002
prerequisite-patch-id: 569442f5bba91d5496780a05210370520c892bc0

Best regards,
--  
Marc Kleine-Budde <mkl@pengutronix.de>


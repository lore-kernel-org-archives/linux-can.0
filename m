Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=81.169.146.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1795888146;
	b=sTkGYff6xKnKrpvH/D3W6R4WKVVnUr9DJvYm0jvSO87JsW37HeiZNpR1XLuh6BWq6q9V
	 hbpq2oxJ+Hnv84CC1uMiRfN0/J2i70uJb2h+tIiuSnRZ4KMx7e7QoNnLLqbZHPEVR1X3w
	 rkKspk1yGEsq6J8H7VKtXLEfQUHI7rlls4ymta8VIQfmyTCYqZXqsEKIEBXHdQzIxtnge
	 vT0f+4e6rCBRWwMmHhqPTDZ59EgzlfrBANA1+7BmT2SXCwjEMKgOt2t/KbIa8ppZ+DQI8
	 26IGIXcOEJHu0mm9QEFMJfkQZ66S0km3K9SujZhGakgBkBBpDRWMhq2JyLGg2MlSaKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795888146;
	h=DMARC-Filter:X-RZG-CLASS-ID:DKIM-Signature:DKIM-Signature:X-RZG-AUTH:
	 Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=CMpdrW+6m9t5LCPQ24YIQe41eyMGJBM8uukjHsdhSRM=;
	b=ygACXPB6pHlW75DG7nzfhpaoEAEbIgKGHmnz5qHACjZy9+0Hcd8CEQpxFWCZR32q+0kE
	 rI/QMCmO5HRerT/ieM6V35IzaXdne7LPAqs96aZDFV8VltXOlp35CofDSXXYG45mPGhUL
	 hmqheK+JznsgAu+g1y6dGUrl5NTFTGz+9YATEWfocC6nd68I2d8AgSlG3kWFAyj5HrxOT
	 JJDTofsBZrFkJBWiLzYIF2G/OM/8F/Jl+Iv9Uo0m5AD51aUCKW9VWnHBreUGDKjFVtZKm
	 mDTnNl2lkbknu8K6QrcCMGB17PVJ82m1iOsJU9Tq5USAUhfmhHDwoDpmsAFEHK0nMPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hartkopp.net;
	spf=fail smtp.mailfrom=hartkopp.net;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=CVMRistC;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=hJCxNeJf;
	arc=fail smtp.remote-ip=81.169.146.169
Received: from mo4-p02-ob.smtp.rzone.de (mo4-p02-ob.smtp.rzone.de [81.169.146.169])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84515606A32E
	for <linux-can@vger.kernel.org>; Sat, 28 Nov 2026 17:49:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84515606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=hartkopp.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hartkopp.net header.i=@hartkopp.net header.a=rsa-sha256 header.s=strato-dkim-0002 header.b=CVMRistC;
	dkim=pass header.d=hartkopp.net header.i=@hartkopp.net header.a=ed25519-sha256 header.s=strato-dkim-0003 header.b=hJCxNeJf
ARC-Seal: i=1; a=rsa-sha256; t=1795888143; cv=none;
    d=strato.com; s=strato-dkim-0002;
    b=QHw6Zl2mMy7Fj6Oq4oUxwqzEfL4wDFBHrGckmoCaAukz2TZStiNCLexbYo/i524aOW
    rbxi4SBdU9DI/JaKWEXmgAF2vsMFkFUMHIXXzVqyEPzwCM9Gmn89+ZaKeueTsflSh5xK
    YtyL53P577yazfJAX0SpSbfozBXz+NDv/Fv1rriHUk/Pc4Q3RFQfLB4kVTzSjJyA0nKa
    fr1iJ95/qQlt20GKHYJk86b/5RnhulfKeKMVNzkYvxMF5ZGzSsTOEV4w/zLpp2RwgqnO
    cbVqz0dTMQFLEYBrynf+38QLALdEtoBFosgpOspDDsAraPdtopM2+RW8ZnjqrVRcwq2Z
    zevQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888143;
    s=strato-dkim-0002; d=strato.com;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=CMpdrW+6m9t5LCPQ24YIQe41eyMGJBM8uukjHsdhSRM=;
    b=UJf/fmDSsUlWvNRaS8oCkJ8fNv+eWJ9PIXamxZXufVtQia5lXbFf/9NfFkFq3iqgNA
    75A/QzHVtCE2cgQ4oEOAI5pGib/HQBAMMFjBqtQsZm+smb6buC8BhSKqDJ8K0nI+btz5
    92TmqnavhnyOSg7oQUKLzuNF6sCQSVQNu/+bx4JMsTDEoCZaputbClev7s1tpsJdpNRD
    fKoHjVnx4nMHXzzoZE9kYgDVSyBax042dctxKnYRLhMua65PQmaK746TJanyY5zcxaA/
    phGxOQo09cBm5fPaKzvdWZATuVKQMTa+JJPk6a4z7gHpMJT/xRM+CMVmq2dgBszLcWvT
    ek7w==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo02
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1795888143;
    s=strato-dkim-0002; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=CMpdrW+6m9t5LCPQ24YIQe41eyMGJBM8uukjHsdhSRM=;
    b=CVMRistCmu8i0BNwA90wF5Z0DFcKNa61vVJlmxVTAshWc6QKUgtRjJhROPngj699Ea
    pPSfH8U2sphfnksvtccIGdJ5CwLO+XnsXFzO9CBtOeZ3gNRBusMJT2OqO/7vYK6UU2F/
    rgm39YbEofdTz9DTa6yInEYweRAzBw0+AkAUvHNrTp2KdWyrbXedZKNpOzMeUJHvaQGI
    mMFm/wNXt2rEpC/kInYutqxyqz8P2htxb+nbjrtkvf9xC/rKc72DwQFYLGoOz1F3Ya0r
    Vwjve2BkqblCXUN3o6uMcYHUKvQrniSsx9DNi8VUMESCt5vvmub2SpNGtvdH4OkeFfVn
    KYPQ==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1795888143;
    s=strato-dkim-0003; d=hartkopp.net;
    h=Cc:To:In-Reply-To:References:Message-Id:Subject:Date:From:Cc:Date:
    From:Subject:Sender;
    bh=CMpdrW+6m9t5LCPQ24YIQe41eyMGJBM8uukjHsdhSRM=;
    b=hJCxNeJfgAD52HeCOuwBSrm02+H6AB6ziEHlJhi0dYwuWw82rIXMFVgT+6pIqNZQMC
    eez7A0DzE0Banu2h5bAA==
X-RZG-AUTH: ":P2MHfkW8eP4Mre39l357AZT/I7AY/7nT2yrDxb8mjH4JKvMdQv2tTUsMrZpkO3Mw3lZ/t54cFxeEQ7s8bDup0Q=="
Received: from [127.0.1.1]
    by smtp.strato.de (RZmta 55.6.3 AUTH)
    with ESMTPSA id Kfdf2a2ASHn31VE
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
	(Client did not present a certificate);
    Sat, 28 Nov 2026 18:49:03 +0100 (CET)
From: Oliver Hartkopp <socketcan@hartkopp.net>
Date: Sat, 28 Nov 2026 18:49:01 +0100
Subject: [PATCH can-next v2 09/22] can: isotp: reject reserved STmin values
 in CAN_ISOTP_RECV_FC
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
Message-Id: <20261128-getsockopt-memcg-isotp-v2-9-034ba95e17a4@hartkopp.net>
References: <20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net>
In-Reply-To: <20261128-getsockopt-memcg-isotp-v2-0-034ba95e17a4@hartkopp.net>
To: linux-can@vger.kernel.org
Cc: Marc Kleine-Budde <mkl@pengutronix.de>, 
 Oliver Hartkopp <socketcan@hartkopp.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795888142; l=1339;
 i=socketcan@hartkopp.net; s=20260128; h=from:subject:message-id;
 bh=M6nWZhsN22TYhwbaT7E49WVWDnbTCQaDPAOq984u5xw=;
 b=sKDb1wvBGAGv0oFcwMU/cfRKJmePpHnLNajWs9DO3X9I8lUqvDI8bpECtt1qOspaLpi7Kq5ne
 Yx8t9F4ZgPXB5j/EQzismoIpy4US/qNnc93faBlwvEGwOfp1jE0sx27
X-Developer-Key: i=socketcan@hartkopp.net; a=ed25519;
 pk=/gU/7/wBqak3kTsTeFbCCqUi9dnh+1i6ITEkfPj/BvU=

The STmin value of struct can_isotp_fc_options is sent in the flow
control frames of the receiver. ISO 15765-2 reserves the values 0x80 -
0xF0 and 0xFA - 0xFF, but CAN_ISOTP_RECV_FC accepted any value and the
reserved values were sent on the bus. The sender side replaces received
reserved values with 0x7F already.

Reject the reserved STmin values with -EINVAL before the options are
applied.

Signed-off-by: Oliver Hartkopp <socketcan@hartkopp.net>
---
 net/can/isotp.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/net/can/isotp.c b/net/can/isotp.c
index ea3790a85582..22bfc1c7b131 100644
--- a/net/can/isotp.c
+++ b/net/can/isotp.c
@@ -1768,13 +1768,21 @@ static int isotp_setsockopt_locked(struct socket *sock, int optname,
 				so->frame_txtime = so->opt.frame_txtime;
 		}
 		break;
 	}
 
-	case CAN_ISOTP_RECV_FC:
-		memcpy(&so->rxfc, val, sizeof(so->rxfc));
+	case CAN_ISOTP_RECV_FC: {
+		const struct can_isotp_fc_options *fc = val;
+
+		/* reject the reserved STmin values 0x80 - 0xF0, 0xFA - 0xFF */
+		if (fc->stmin > 0x7F &&
+		    (fc->stmin < 0xF1 || fc->stmin > 0xF9))
+			return -EINVAL;
+
+		memcpy(&so->rxfc, fc, sizeof(*fc));
 		break;
+	}
 
 	case CAN_ISOTP_TX_STMIN:
 		so->force_tx_stmin = *(const u32 *)val;
 		break;
 

-- 
2.53.0


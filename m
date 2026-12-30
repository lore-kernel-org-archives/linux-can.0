Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.126
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798596639;
	b=aUdwMiPFpHO8LtVPCtU9E/r7J4uw06bzbYF56hjdjxKhyjoiTtuQkjkCvUoNM7tt5UEM
	 eXv1RIRIpN7R6HFvmD49sWDiKLMhF4BgrTRfpe+QtMML51rZzrb6yFeDj1107SpTLl8gf
	 7H2TobfJvGXmYTEc8nco3poVj3QKHZzWQycdAZrOLjO0iZ95dqzbdqVpmLnWH+X19PaId
	 wzT9RQsIdfPIbSyb8xqP/ta7uftPLTxo/voaFZaK8adox6u2nBpP9Tt3iS4QgHIZeOPnH
	 Kwk6IN1h3U4zKTTN9CuQKJGVdsOY0OytF+zWuOMWz67OQH7my77jG/f9+PU9yV46d+w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798596639;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=oDf1R8qYXOdP+p518WCKTFruBVNlxM+7U29cmr/RsCw=;
	b=AhCBNbrSDGxqct5Ay+fi8RkAY3PerrW7RhnVSrFCb8sVefkkGyfi3MOuQ52u8ITkITGg
	 VQz4jEeXDIrSy58j85Aq/JiUPNJLZVwfW7a5yNw5/S8+ILT39ZyBdsp1nAwwss4YQ4sb1
	 mD+cWe1PpHMkk/fe13y3Mf02FESpmoeX42psdju06k2x68cjcd3qlheBzz7OZ4ErOpAFN
	 LFkVr+whTPwoHb4gu09BNm8PR7Y0Jg/gcuuJbaH8rbOllI+Bn44h0TPbHniJdEQHWeJ9N
	 k0j5Kl6rcz58aBR6dNjXevPTpsbsE0IEuCitHqN334Vl6sM7N/IaDhBKguIr08lB2Ww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=starfivetech.com;
	spf=pass smtp.mailfrom=starfivetech.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=139.219.146.126
Received: from CHN02-SH0-obe.outbound.protection.partner.outlook.cn (mail-sh0chn02on2126.outbound.protection.partner.outlook.cn [139.219.146.126])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A130606A68D;
	Wed, 30 Dec 2026 02:10:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A130606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=starfivetech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=starfivetech.com
ARC-Seal: i=1; a=rsa-sha256; s=arcselector9901; d=microsoft.com; cv=none;
 b=fY6WGUuDrVcPKY1UwDktYPnhazBaP4wg8X+vtPem5U1n9k8ybl5OliWgTr6h2/VtR3Z/6x/Phe9r88lcx0D/66kH/KLTf62RpK95RLQEq7GshNAjNSeb0vhGVLa6mhXA5tdSIABI8QfAP+yk7coVljNtnW5vlIG0rMa+veENAHdrmsbP7lYXdUnxlEDhlq3DdosPEtqoOWV4U30W2nIdYvKQALt6Kd28eg3n0khjtzS8jRBrUnLUpXgqm4sYH2ymXHXhQjI+mwuHIxjclJPaEUQl1KBy5B/MGiZr5rtnrguUaLYWEqoQC/mpbYEfg/UVZ0k2QArT0sxby3MMfnJoIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector9901;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oDf1R8qYXOdP+p518WCKTFruBVNlxM+7U29cmr/RsCw=;
 b=DCvy7rCHPSs6RPJ1yY2Y3vpsH9x5RU4g1vEvtqskYQTixxHsJMg5uyeXcdpeq4WCWPHGtW0AHTSnmF/Lr93WiAhdF1+95JXMP66cjo6+/zgw3tXWlAYHI2MDodVJS3ZfxDUXZm4yNQ81f3YmgDYayiUJBQ1Y1XXSu6rJQUO4Bm4xmRboYX3BzOG/7HIxGTOlewtQvEaKALdm3Od+QcsrUxUxqNuCKMDlj+BIyW3uQthiIIK/PU/MUESi1xNFWHbbr4LqImfd+cn59Tw4rFrCz7m+YLkEuDsPUuHprnHmToY3PGe4dLjlFUY8QJDEq2IxhMBtA7QiHJfLWB2kAbbSOg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=starfivetech.com; dmarc=pass action=none
 header.from=starfivetech.com; dkim=pass header.d=starfivetech.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=starfivetech.com;
Received: from ZQ0PR01MB1205.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:1a::13) by ZQ0PR01MB1126.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:1::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Wed, 30 Dec
 2026 02:10:27 +0000
Received: from ZQ0PR01MB1205.CHNPR01.prod.partner.outlook.cn
 ([fe80::ac58:3fa4:e5f:86b]) by ZQ0PR01MB1205.CHNPR01.prod.partner.outlook.cn
 ([fe80::ac58:3fa4:e5f:86b%6]) with mapi id 15.21.0779.004; Wed, 30 Dec 2026
 02:10:27 +0000
From: Changhuang Liang <changhuang.liang@starfivetech.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Bjorn Andersson <andersson@kernel.org>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-can@vger.kernel.org,
	Changhuang Liang <changhuang.liang@starfivetech.com>
Subject: [PATCH v1 2/3] dt-bindings: can: Add Fraunhofer IPMS CAN-CTRL
Date: Tue, 29 Dec 2026 18:10:13 -0800
Message-Id: <20261230021014.449129-3-changhuang.liang@starfivetech.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261230021014.449129-1-changhuang.liang@starfivetech.com>
References: <20261230021014.449129-1-changhuang.liang@starfivetech.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SHXPR01CA0016.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c311:1b::25) To ZQ0PR01MB1205.CHNPR01.prod.partner.outlook.cn
 (2406:e500:c550:1a::13)
X-Mailing-List: linux-can@vger.kernel.org
List-Id: <linux-can.vger.kernel.org>
List-Post: <mailto:linux-can@vger.kernel.org>
List-Help: <mailto:linux-can+help@vger.kernel.org>
List-Subscribe: <mailto:linux-can+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-can+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-can+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: ZQ0PR01MB1205:EE_|ZQ0PR01MB1126:EE_
X-MS-Office365-Filtering-Correlation-Id: c1a4caf7-5c79-40d2-f0f7-08df661a123d
X-MS-Exchange-SenderADCheck: 1
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|1800799024|23010399003|366016|52116014|376014|7416014|261223233116899003|18002099003|22082099003|38350700014|10067099003|261028144727099003|261102123227099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261009223027099003|20046099003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info:
	b5syDeudDQW3DOIVfJOKdZyF3474fymI+fNqDsecYLpWjkKG1fvBsv4GqU9AUu/8rSbQlamUtBc6gq8erz2uLach9BpChaQcW2Z0sK9esmtEC3NglThsKdCp3ZKO5tTabpg7Zp59rh0URuI5QUQjvFvPTjUw05aPjvouNkTTFqnf38L4Qya3Nh/7BIWG1hbVCMQkWl1OiB5CHmb5t3b+eB3I52PxtSknQt5Uc2cX+SPi83l3o5NnfRHEmc2JaECzhRCAgxGRot+kcdjLTaw2dWStSwmDd5GyE1uAJXa92qdHHbZq/RVFTlDSs3KU5ayUu5HOQ8kfEp750aKryHFta/6UMV95s/YVUDRVbh6BFiMBZnUWwNVxFqs8zWlT62xfuwKtdxgDTpPxeBMkhCsV0Xr2iRBXXwamXrkbZ/VWBbKVPcnShV2jRGrvuAXAdFa+++ceVHdgXvpqLyqvLVcl/cKQ5DJwMQCxFtUsr5GSY4GVeCLqzpuptCbPtSs4eHsgMNzWqE5Qw0N/z7UDTynHu0rtJzRRjdwkQ1rOEpZqSuE5AQJLBrl4X7o7OK8oYmuG
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:ZQ0PR01MB1205.CHNPR01.prod.partner.outlook.cn;PTR:;CAT:NONE;SFS:(13230040)(1800799024)(23010399003)(366016)(52116014)(376014)(7416014)(261223233116899003)(18002099003)(22082099003)(38350700014)(10067099003)(261028144727099003)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261009223027099003)(20046099003)(56012099006)(3023799007);DIR:OUT;SFP:1102;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?mkZQUzZZu9zxbKAxXDXJXtPK1WiqkcS24XwrvcRHRlbFBGhFA7fTxxpysz2z?=
 =?us-ascii?Q?OswExFEqvq3/l9dCaK9LSnXzB+FiXriO11mwXxftw/rvmmIAcVaedv6BKD5i?=
 =?us-ascii?Q?K87dOZfRJkKYuEKCpiw3m67TRAn4zGCnU1upW6HS+EukfTSICs7vJ8NhtSqG?=
 =?us-ascii?Q?hS3Dz5lglnGNGifRmj0BNF4ETwXHniNWDfPde8pSlAorPxAwRsmF7kZO8SBF?=
 =?us-ascii?Q?EOntoLTzEpay/Rw5+YPQ85T+3bBWp0RAgJPSx+zSBf0z/q0iclMQiY8sfoNq?=
 =?us-ascii?Q?iwufK48LiyveBkIz1t3HkqJgEFOLxZgWqZdetnaAbZ2tUQjUEJYFpnk+iAve?=
 =?us-ascii?Q?kL+V1Q9FZtR3cArPsI9uInj3nhUEfOURxAzAaNcWuklZjiWcTucIP8avNsmn?=
 =?us-ascii?Q?iyY476xWI7K0GXOiozVpo1teHlTT7RN8YHKi1sT24r2eT+VEauI/Cn6Y0Wcv?=
 =?us-ascii?Q?jRwaNWR2ir6vnVcegbUQkzDdcgMJ+9OkLUl7Y6sm2mBJnqqnyExhPWOW+foZ?=
 =?us-ascii?Q?AaYVa30mqNfWOfcoTx4IWiQISAchzr5/oQHXrF9+b3+vskhxWW28DtIncOYv?=
 =?us-ascii?Q?PoUFOppFVz6MA81TagNxitRZymNpno5Xi/P1D5D9K44nTumDwEHGCvdKunmE?=
 =?us-ascii?Q?IizAN2N/CyKxuxu2W67gYgy5r7s+Cs87dgTA07MVwbRBCJ3hs5CLu7Uq3eUP?=
 =?us-ascii?Q?hmvysW2Vsz02Qt1KUdV79yhT4utqXj3jZ4QvQF9/X7eusuoSB0+iTlbgYodZ?=
 =?us-ascii?Q?XROo1JO1J5JWrBk832WMo6DS/gbeTWmHH6BM/cROvlY7TdEdpsxMwbpcpue4?=
 =?us-ascii?Q?1o1ktP+1EjTuWUB4mXZCQI8nxE0zKcqqBTH3o1swpL9Iv2UOPTXAw5MgJQtu?=
 =?us-ascii?Q?gkBrDTl42hehZry/1ayLkpp8tqQc9p+IIgp+Za8Lk8xFIHC7rJZ5B5gRVYO7?=
 =?us-ascii?Q?tnNXvgdo2Z/Wi454i2yPl/mm/WdWZKWYB1bUJGk4RDt30DFE3h7Xj9hNA/7W?=
 =?us-ascii?Q?A4ABTcj1qXxl55TPe51V+RPDgoYlSfG5kOfGVCqLnh/vqrKJdSD/UzHTd64x?=
 =?us-ascii?Q?J86nPOzMdVJfwQgSvdPL+7WbNhgzvXn6cGKwa9Gj3wQ0xDGeYi4LMTJQKpjR?=
 =?us-ascii?Q?+gqRwqRdAfrwpd68F0x2Mt9V3gJfv8aVu8/ihS0Ekbgy6iWkIETIyJ7KO/fv?=
 =?us-ascii?Q?pLZKXoG6zFgsVrWrQjgEydwm0mLPcQQlxU4TJQnz4uNkx/UFJ6vDYydrsTUE?=
 =?us-ascii?Q?X/6bu0ahvBwraFRv60OfrR2Ml3a1/G1eEQzk7DTDaVlu7DvMmg2u75aRSzNY?=
 =?us-ascii?Q?0Ol9weF6JMhoyWFLhUJz2f4v8zYF0VjT0eGBldol9WxR9AyOXbmsw46ooRtS?=
 =?us-ascii?Q?8vO5xx3bZxteCBVBo+F/ZwRInJSAjXFhtxjcCJ/4wSKN4KEOo7gq3ukcYECI?=
 =?us-ascii?Q?fGCjsrrR8OZ/3RuwpR0JVLluIl4bYCmm2YadXMbsyyDSp3oq0QhqKZ82yRwm?=
 =?us-ascii?Q?84TOU4tGCv0xmqaGYu3G4AAx2+lp1ABdIDcoq63b35c96SEjKSR2E12QbEX0?=
 =?us-ascii?Q?qSqs133LTrVvtC0MCZOvBqNzcMTv4WvzR6nB3p8cQJyLnuPADSBLHLC6wpUh?=
 =?us-ascii?Q?O2fZ6WDxRufF4AhJfQ+BPz45q5HxA7gm8uQaV25QgVqSF341l/rsMTBHbmmQ?=
 =?us-ascii?Q?RiTuuVLbWbXQc7pOgDhwe5WyTKA488kPpHxvUNOt0+h7OW05bqbxcBnyZTC5?=
 =?us-ascii?Q?anEQYweUVi59cKCge6q0RDfEuo8YqzwpeMxOhwKNA/wcb441Pyok?=
X-OriginatorOrg: starfivetech.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c1a4caf7-5c79-40d2-f0f7-08df661a123d
X-MS-Exchange-CrossTenant-AuthSource: ZQ0PR01MB1205.CHNPR01.prod.partner.outlook.cn
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 02:10:27.2441
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 06fe3fa3-1221-43d3-861b-5a4ee687a85c
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tL+7y9F3kwRyjYsGDm4TdGH/v39Yqsv5Eo7FvVoLxOVFE+wIv83xz5wnPfFCvpnxTD6wG4jVooptFFJn1M5mZ+c5djABueC5/mAa66HogN28UMMsoo/Fkwb26v+oQ5Gz
X-MS-Exchange-Transport-CrossTenantHeadersStamped: ZQ0PR01MB1126

Add the device tree binding for the CAN-CTRL IP core of Fraunhofer
IPMS, a CAN controller for classical CAN, CAN FD and CAN XL.

The IP core is used by the StarFive JHB100 SoC, which gets a compatible
of its own without a fallback to the generic one, as its integration
differs from the plain IP core:

- CAN XL is not enabled, so the controller only supports classical CAN
  and CAN FD.

- A register of a system controller selects whether the controller
  accepts CAN FD frames, which is described by the starfive,syscon
  property.

- The RAM size of the receive buffer is smaller than the IP core expects.

Signed-off-by: Changhuang Liang <changhuang.liang@starfivetech.com>
---
 .../devicetree/bindings/net/can/ipms,can.yaml | 84 +++++++++++++++++++
 1 file changed, 84 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/net/can/ipms,can.yaml

diff --git a/Documentation/devicetree/bindings/net/can/ipms,can.yaml b/Documentation/devicetree/bindings/net/can/ipms,can.yaml
new file mode 100644
index 000000000000..b06f187e3efa
--- /dev/null
+++ b/Documentation/devicetree/bindings/net/can/ipms,can.yaml
@@ -0,0 +1,84 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/net/can/ipms,can.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: IPMS CAN controller
+
+maintainers:
+  - Changhuang Liang <changhuang.liang@starfivetech.com>
+
+properties:
+  compatible:
+    enum:
+      - starfive,jhb100-can
+      - ipms,can
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    items:
+      - description: CAN protocol clock
+      - description: host interface clock
+
+  clock-names:
+    items:
+      - const: can
+      - const: host
+
+  resets:
+    maxItems: 1
+
+  starfive,syscon:
+    $ref: /schemas/types.yaml#/definitions/phandle-array
+    items:
+      - items:
+          - description: phandle to the system controller
+          - description: offset of the control register of this CAN controller
+    description:
+      Phandle to the system controller and the offset of the register which
+      drives the can_fd_enable input of the CAN controller. While this input
+      is set, the controller supports CAN FD in addition to classical CAN,
+      otherwise it only supports classical CAN.
+
+required:
+  - compatible
+  - reg
+  - interrupts
+  - clocks
+  - clock-names
+  - resets
+
+allOf:
+  - $ref: can-controller.yaml#
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: starfive,jhb100-can
+    then:
+      required:
+        - starfive,syscon
+    else:
+      properties:
+        starfive,syscon: false
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    can@11bc4000 {
+        compatible = "starfive,jhb100-can";
+        reg = <0x11bc4000 0x2000>;
+        interrupts = <143>;
+        clocks = <&per2crg 4>, <&per2crg 62>;
+        clock-names = "can", "host";
+        resets = <&per2crg 3>;
+        starfive,syscon = <&per2_syscon 0x50>;
+    };
+...
-- 
2.25.1


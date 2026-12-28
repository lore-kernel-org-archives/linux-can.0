Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798443180;
	b=jY0TWOEJz9IVoP+9pXHNIhoejB/bzSqr6086LokqMkG/orqDqLDAU1hPMSX8h3YIS4C6
	 rLrGpE94TS7Flpj7fbVQyLvfm9t7haL55td269jxiZ3GFkKrxYToHn/2bRzp5VTiRqIt0
	 9KO2X10m0MDekjVt4vWSpjlf3Jm7IQe9qBiz0Lli+h5rKOnfia4FfVi001iaidzdInU0N
	 TR9m63mlKOA/GSwetvLY3f2JbMtokKaHEF/22rIFSsWZjGYXZluNTBteb8yr34aU6NVQp
	 q2vg9iRuJIRkEeRUPgEuIfNnewPel5305R3GVkkp1kmhnypN3LyNC1ZNdL4MmNXMtUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443180;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-CM-TRANSID:
	 X-CM-SenderInfo:X-Coremail-Antispam;
	bh=qEKkQwNPR+bt0Scpd6jyR0Cc/tOleXfoBYtly7RVfB8=;
	b=1lQETvyUe1qBQJ7P7qEqLMU3IM9FdeJMsSlu/fC29iyPRoanTPEQ42uSlf4o84JuyEBp
	 5hulBb6pfUhx9wwVJO5sRCAPxDEKYNMxA6eXHSLY3AX7u1e59Pfu0ocI1kLeyQ/ZALj3U
	 3Q14cMRD18zbPpCNgX8U++9hD4Fw5vCfkj0raSjvIM2lnA11dEUfqZLzEn7TT9Yiv8L9g
	 SQQu1nX6swluBoRqJOBlZriULJih70b7271QnAyEDoNG0UfnqxBisL6PnhuDyTko8KiMD
	 vaIIXnVkPisa8Ir/0hGJDvsr1C2K9JBlQZck7y9SjwJNRC7RLVbnCCoquEHor47HF4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id CCAE5606A69A
	for <linux-can@vger.kernel.org>; Mon, 28 Dec 2026 07:32:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCAE5606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [223.64.68.129])
	by gateway (Coremail) with SMTP id _____8AxX9OjEDJrX+MsAA--.54771S3;
	Mon, 28 Dec 2026 15:32:51 +0800 (CST)
Received: from kernelserver (unknown [223.64.68.129])
	by front1 (Coremail) with SMTP id qMiowJCxNs2fEDJrpjFDAA--.55129S2;
	Mon, 28 Dec 2026 15:32:48 +0800 (CST)
From: Binbin Zhou <zhoubinbin@loongson.cn>
To: Binbin Zhou <zhoubb.aaron@gmail.com>,
	Huacai Chen <chenhuacai@loongson.cn>,
	Marc Kleine-Budde <mkl@pengutronix.de>,
	Vincent Mailhol <mailhol@kernel.org>,
	Bingxiong Li <libingxiong@loongson.cn>
Cc: Huacai Chen <chenhuacai@kernel.org>,
	Xuerui Wang <kernel@xen0n.name>,
	loongarch@lists.linux.dev,
	linux-can@vger.kernel.org,
	jeffbai@aosc.io,
	Binbin Zhou <zhoubinbin@loongson.cn>
Subject: [PATCH v10 0/3] Add Loongson CAN-FD controller driver
Date: Mon, 28 Dec 2026 15:32:31 +0800
Message-ID: <cover.1798439360.git.zhoubinbin@loongson.cn>
X-Mailer: git-send-email 2.52.0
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
X-CM-TRANSID:qMiowJCxNs2fEDJrpjFDAA--.55129S2
X-CM-SenderInfo: p2kr3uplqex0o6or00hjvr0hdfq/1tbiAQEPCGsxw4EZ4QAAsn
X-Coremail-Antispam: 1Uk129KBj93XoWfJF4xAryftFyUGryxWrWDZFc_yoWDWr1rpF
	W5Cws8Cr1Dtr1UAws3Jay8CF15Aa1rJr13WFZ3J34IkF90vr1jvrySka1UurWUCrZ8CFy2
	vrWFvay8Ca4DuFXCm3ZEXasCq-sJn29KB7ZKAUJUUUUr529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUU90b4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_JFI_Gr1l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6r4UJVWxJr1ln4kS14v26r1Y6r17M2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI12
	xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y
	6r17McIj6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64
	vIr41l42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1l4IxYO2xFxVAFwI0_
	Jrv_JF1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1V
	AY17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAI
	cVC0I7IYx2IY6xkF7I0E14v26r1j6r4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42
	IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I8E87Iv6xkF7I0E14v26r1j6r4UYxBIdaVFxhVj
	vjDU0xZFpf9x07jepB-UUUUU=

Hi all:

This patchset adds support for the CAN-FD controller found on Loongson
CPUs.

The driver has been tested on Loongson-2K3000 platforms with various
CAN/CAN FD traffic patterns.

Finally, I'd like to thank Bingxiong, the original author of this driver,
for his efforts in working on the patch.

Thanks.
Binbin

=========
V10:
- Fix issues reported by Sashiko AI:
- Split hardware timestamping support into a dedicated patch (Patch 2/3),
  expanding the series from 2 to 3 patches.
Patch (1/3):
 - Extract hardware timestamping into Patch 2/3.
 - Fix REG_BTR_BRP bitmask (GENMASK(22, 19) -> GENMASK(26, 19)) and handle
   prop_seg overflow in loongson_canfd_set_btr().
 - Switch to can_change_state() for uniform fault state/stats reporting, and
   add state recovery checks after successful RX/TX progress.
 - Fix standard ID validation in loongson_canfd_hdr_plausible() (ID_BASE -> ID_EXT)
   and drain the entire FIFO on malformed headers.
 - Defer DOI overrun handling from hard IRQ to NAPI context to prevent IRQ storms.
 - Use can_dev_dropped_skb(), track tx_len[] per buffer for accurate tx_bytes
   accounting on TX completion, and remove redundant stats_lock.
 - Improve regmap configuration (precious_reg for RX_DATA, mark TX_DATA volatile,
   drop REGCACHE_MAPLE).
 - Fix teardown/restart ordering in loongson_canfd_close() and
   loongson_canfd_do_set_mode().

Patch (2/3)
 - New patch split out from v9 Patch 1/2.
 - Replace custom get_ts_info implementation with standard
   can_ethtool_op_get_ts_info_hwts().

Patch (3/3)
 - Handle IS_ERR_OR_NULL() from dmaengine_prep_dma_cyclic() and terminate
   DMA on submit failure.
 - Fix rx_is_empty_dma() to return true immediately when rx_wr_pos == rx_rd_pos.
 - Advance rx_rd_pos by the full frame (d.rwcnt) instead of 1 word on -ENOMEM,
   and drop rx_bad_cnt retry tracking.
 - Remove MODULE_SOFTDEP("pre: loongson2-apb-cmc-dma") and update interrupt comments.

Link to V9:
https://lore.kernel.org/all/cover.1794213427.git.zhoubinbin@loongson.cn/

V9:
Patch (1/2):
 - Add hardware timestamping support;
 - Refactor RX into descriptor parsing/validation/delivery;
 - Improve IRQ handling: add DOI overrun handlinga;
 - Improve TX path: add free TX buffer helper, support CC_LEN8_DLC;
 - Split error reporting into state-change/arb-loss/bus-error helpers;
 - Cancel restart_work before free_irq();
Patch (2/2):
 - Enlarge RX DMA ring to 32K and use 4K cyclic DMA periods.
 - Split DMA init from start/stop; start DMA before chip_start(),
   stop after chip_stop(), and restart DMA on CAN_MODE_START.
 - Add DMA RX empty/overrun/bad-header recovery, partial-header -EAGAIN
   retry with bounded cpu_relax(), and pointer resync.
 - Rename RX callbacks to read_rx_word/rx_is_empty/process_rx;
 - Release DMA on probe/register error and in remove().

Testing & Validation:
----------------------
To validate the robustness and data integrity of this driver patch, extensive stress
tests were conducted across two different speed configurations under high bus load. 

To prove both system stability and data correctness, the test suite introduced
strict data integrity checks at the payload level:

1. Traffic Generation & Load Control:
   - Traffic consists of both periodic business PDUs (20ms, 50ms, 100ms, 200ms)
     and 64-byte fill frames.
   - An accumulator-based algorithm is used to precisely maintain an 80% total bus
     load on both ends without bursting the driver queues.

2. Data Integrity Verification:
   - Each frame payload embeds a 32-bit sequence number (SEQ32), a deterministic data
     fingerprint, and a CRC32 checksum.
   - The receiving ends strictly verify every received frame (including fill frames)
     against these metrics to detect any bit flips, payload corruption, or frame
     duplication.

3. Test Case A: 500 kbps / 2 Mbps (Industry Baseline)
   - Duration: ~66 hours.
   - Throughput: Over 20 million business frames and 160 million fill frames.
   - Results: 0 CRC errors, 0 fingerprint mismatches, and 0 duplicated frames. The overall
     frame loss rate was 0.00%. The driver handled transient bus interference gracefully
     (2 "error-warn" events) without any Bus-Off.

4. Test Case B: 1 Mbps / 4 Mbps (High-Speed Stress)
   - Duration: ~45.5 hours.
   - Throughput: Over 13.9 million business frames and 227 million fill frames.
   - Data Integrity: 0 CRC errors and 0 fingerprint mismatches across all hundreds of millions
     of frames.
   - Driver Recovery: During this high-speed test, minor physical layer interference triggered
     the `ERROR-PASSIVE` state (TEC=128). However, the driver successfully recovered, and no
     Bus-Off was observed.

The complete test suite (C and Python) and raw test logs have been published for reproducibility
and can be found here:

zlg python link: https://gist.github.com/AaronDot/e33f48c6c89d64e6b3564d9125ac2b82
linux C link: https://gist.github.com/AaronDot/6b7bbbc07a378fc263ccbc9f4c42e23a
500k+2M result link: https://gist.github.com/AaronDot/2ec489b1175d52f87bb9ba043168b80c
1M+4M result link: https://gist.github.com/AaronDot/a91fb52ffcec859b0eddc4f89b64eb3c

Link to V8:
https://lore.kernel.org/all/cover.1788945497.git.zhoubinbin@loongson.cn/

V8:
Patch (1/2):
 - Use local copy of can_bittiming in set_btr to avoid corrupting
   persistent structure;
 - Fix endianness and strict aliasing in TX/RX data paths;
 - Fixed spelling errors;
Patch (2/2):
 - Add overflow detection for RXDMA;
 - Simplified callback function names

Link to V7:
https://lore.kernel.org/all/cover.1785898181.git.zhoubinbin@loongson.cn/

V7:
Patch (1/2):
 - Fix can_bittiming_const->tseg1_max;
 - Fix TX buffer id in loongson_canfd_start_xmit();
 - Add rwcnt checking in loongson_canfd_rx()
 - Add netdev stats spinlock;
 - Add net_ratelimit() to control log output in
   loongson_canfd_err_interrupt);
 - Rewrite `loongson_canfd_rx_napi()` to clearly distinguish between the
   two scenarios: "no more data to process" and "quota exhausted".

Patch (2/2):
 - Put dmaengine_terminate_sync() before loongson_canfd_rxdma_free();

Link to V6:
https://lore.kernel.org/all/cover.1784597141.git.zhoubinbin@loongson.cn/

V6:
- Rebase on linux-can/master;
Patch (1/2):
 - Drop CAN_CTRLMODE_3_SAMPLES ctrlmode;
 - Replace kfree_skb() with dev_kfree_skb_any();
 - Drop REG_CMD_ERCRST operation;
 - Rewrite `loongson_canfd_tx_interrupt()` to prevent duplicate handling
   of TX completion';
Patch (2/2):
 - Added a fallback to true when dmaengine_tx_status() returns an error;
 - Replaced all direct regmap_read() from LOONGSON_CANFD_RX_DATA with
   the priv->get_rx_data() callback;
 - Release the DMA channel and clear priv->rx_ch on dma_alloc_coherent()
   failure;

Link to V5:
https://lore.kernel.org/all/cover.1783670733.git.zhoubinbin@loongson.cn/

V5:
Patch (1/2):
 - Fix tseg1_max const value;
 - Empty FIFO when SKB allocate failed.
 - Use REG_FRAME_META1_RWCNT as the playload read count value;
 - Only clean processed interrupt flags in
   loongson_canfd_err_interrupt();
 - Refact loongson_canfd_tx_interrupt();
 - Add LOONGSON_CANFD_TRV_DLY into loongson_canfd_volatile_reg();
Patch (2/2):
 - Fix dma_request_chan() error path;
 - Fix build error;
 - Fix loongson_canfd_rxdma_init() error path;

Link to V4:
https://lore.kernel.org/all/cover.1783391759.git.zhoubinbin@loongson.cn/

V4:
- Fix some issues from sashiko.
Patch (1/2):
 - Update commit message;
 - Use common APIs to calculate DLC;
 - Correct CAN_RTR_FLAG judgement;
 - Add skb check for CAN_STATE_ERROR_ACTIVE case;
 - Use regmap_write() rather than regmap_update_bits() to
   disable all interrupts;
 - Add napi_disable() in error paths;
 - Add `clock-frequency` return value check;
 - More comments for macros.

Link to V3:
https://lore.kernel.org/all/cover.1782787997.git.zhoubinbin@loongson.cn/

V3:
Patch (1/2):
 - Replace the switch-case statement with a calculated mask in
   `loongson_canfd_get_txbuf_sts()`;
 - Change `loongson_canfd_reset()` return type to `void`;
 - Drop old code in `loongson_canfd_set_btr()`;
 - Rename `loongson_canfd_set_mode()` to `loongson_canfd_set_conf_mode()`;
 - Drop `cf->__res*` usage;
 - Drop unnecessary macro definitions;
 - Add `netif_napi_del()` in probe error route path;
 - Replace ternary operator with `if-else`;
 - Drop stats->rx_packets and stats->rx_bytes count in CAN error frames;
 - Add ethtool_ops;
 - Add CAN_CTRLMODE_CC_LEN8_DLC;

Patch (2/2):
 - Fix W=2 warning;
 - Rename get_rx_frc() -> get_rxbuf_empty();
 - Put `loongson_canfd_rxdma_remove()` before free_candev();
 - Adjust the RXDMA probe process.

Link to V2:
https://lore.kernel.org/all/cover.1780908445.git.zhoubinbin@loongson.cn/

V2:
Patch (1/2):
 - Put all code into one file;
 - Add COMPILE_TEST Kconfig option;
 - Rewrite Kconfig description;
 - Use `regmap_test_bits()` to simplify bit field checks;
 - Drop odd FIELD_GET() usage;
 - Don't use FIELD_GET() for a single bit;
 - Use an if/else instead of the ternary operator;
 - Use the CAN TDC framework to get the SSP value;
 - Use guard(spinlock)/scoped_guard(spinlock);
 - Use netdev_debug() to be less verboss;
 - Check for memory allocation failure;
 - Add CAN_ERR_CNT flag;
 - Drop unused REG_DATA_xx_yy_W_DATA_yy definition;
 - Add more function comment;

Link to V1:
https://lore.kernel.org/all/cover.1777273055.git.zhoubinbin@loongson.cn/

Binbin Zhou (3):
  can: Add Loongson CAN-FD controller driver
  can: loongson_canfd: Add hardware timestamping support
  can: loongson_canfd: Add RXDMA support

 MAINTAINERS                      |    7 +
 drivers/net/can/Kconfig          |   15 +
 drivers/net/can/Makefile         |    1 +
 drivers/net/can/loongson_canfd.c | 3010 ++++++++++++++++++++++++++++++
 4 files changed, 3033 insertions(+)
 create mode 100644 drivers/net/can/loongson_canfd.c


base-commit: 8092f60a2062c617212ef365fc78259a89286a02
-- 
2.52.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439618;
	b=T2YgpQANjDQsHhpJ/FmvBbisuHiCWEdSvms8TPCVH7QWlvwtZxQJBGpZFdNgBGpVdGau
	 QSWblgL8eT3BvNBwSSX2ZYOaXGZYE5QmmvNK4INZM+m1Ps/dvGD3Rp0InUwen56dXZMD5
	 dd2mFjradpkV1SuPS6P4b8Ma5ch7yUqlgajrNy19qDABoioZjPKgTMEF2v6QJVcZgWArQ
	 trDERu0dJvy2LDzu6VaF5TTYeNzItsYnIypeDhMsyjGb799ih81ZVvdkkkaHxew/c7qcv
	 ldtRMSGFLJDKNpYoxX8zVTQ+aezgMkP6Wz98X3aZ3nciJh9EKQXgNS+iC3zEyqJ+yHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439618;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bwQ7FsEcVgB0MvBDtS20V7UXiDCvv6asUxMexy7gjko=;
	b=GSBL5fSdSyM1lsVWw+vuOp0+Ba9d5UkOXhCH6ixZRcq2mv+WFNWsqFfcS1of5kfYDHa5
	 GK821kzjW/G20oW9u43sacfuJQHdNE/UQg+YdzzPCmtsNEp/mNyMLD5Wfks3OU9HHLTUy
	 3+ZMk9PNR/AsyHxIYbnS9I33XK5x9t5IPfJQH54nXJIxWIj+gWspzH3yctnaNeT4Apf3V
	 tukPzZFOygFouT56cTkm+Zgg8FVh85isWguik2UBEKfIgGSRmeRi1Aqw8UplwGAGsKhLC
	 LEcrk2V50WUT/ZrR/LTo0W70qbqjysH52RT2t0iCJZchOO+Jrt5YE9b8anDdQoaRhhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EdKZ6nFE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D126606A31D;
	Wed, 16 Dec 2026 16:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=EdKZ6nFE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA8B01F00936;
	Wed, 16 Dec 2026 16:46:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439618;
	bh=bwQ7FsEcVgB0MvBDtS20V7UXiDCvv6asUxMexy7gjko=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EdKZ6nFEejhDreKpy6k8v72gVyl9j23IcZANmmV1+Myl66W3sli01nuv2tsUEliMn
	 1x1vGz3utb6qHV6wsM7etlU7venAa0wSR9IuUPkQQu9Q1qTVWN3kRcxoeAPFIrx/Jr
	 yL8nfwBaAt2Mbj+oIpiVT4pxVshMJbIWxPo/C+Dw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Laurence Oberman <loberman@redhat.com>,
	Sashiko <sashiko-dev@google.com>,
	Nilesh Javali <njavali@marvell.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 723/986] scsi: qla2xxx: Take the port from ISP control/status
Date: Wed, 16 Dec 2026 15:49:42 +0100
Message-ID: <20261216145346.241161599@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Nilesh Javali <njavali@marvell.com>

[ Upstream commit 71aad41ffe4e439baa2be47244f8f1be77e8a048 ]

Hyper-V DDA forces PCI_INTERRUPT_PIN to 0 and every function to 0, so every
port picked port 0 NVRAM; pci-hyperv clears the pin at any width.

Read physical port from passed-through ctrl_status after iospace_config:
27/28/29 use bits 15:12; 25xx and other FWI2 use bit 15. Skip the read when
ctrl_status is ISP_REG_DISCONNECT (0xffffffff). Override port_no from csr
when INTx pin is 0; vfio multi-function and ISP8031 FCoE use csr for NVRAM
while bare metal keeps the valid pin path from
set_isp_flags(). port_no_from_csrx updates port_no only; portnum stays
PCI_FUNC() from probe for QLA83xx IDC. Port csr probe logs use
0x019a/0x019b.

Cc: stable@vger.kernel.org
Fixes: 7268e509b43a ("scsi: qla2xxx: Handle INTx not connected while passing through")
Reported-by: Laurence Oberman <loberman@redhat.com>
Reported-by: Sashiko <sashiko-dev@google.com>
Signed-off-by: Nilesh Javali <njavali@marvell.com>
Tested-by: Laurence Oberman <loberman@redhat.com>
Reviewed-by: Laurence Oberman <loberman@redhat.com>
Link: https://patch.msgid.link/20261204050540.738413-1-njavali@marvell.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
[ loberman: 6.18.y has no ISP29xx support; dropped the IS_QLA29XX() check
  and the 29xx portnum hunk. ]
Signed-off-by: Laurence Oberman <loberman@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/scsi/qla2xxx/qla_dbg.c |  2 +-
 drivers/scsi/qla2xxx/qla_fw.h  |  5 ++-
 drivers/scsi/qla2xxx/qla_os.c  | 74 ++++++++++++++++++++++++++++++++--
 3 files changed, 76 insertions(+), 5 deletions(-)

diff --git a/drivers/scsi/qla2xxx/qla_dbg.c b/drivers/scsi/qla2xxx/qla_dbg.c
index 8f7fbaa1556e8..0dc277f3ffac2 100644
--- a/drivers/scsi/qla2xxx/qla_dbg.c
+++ b/drivers/scsi/qla2xxx/qla_dbg.c
@@ -10,7 +10,7 @@
  * ----------------------------------------------------------------------
  * |             Level            |   Last Value Used  |     Holes	|
  * ----------------------------------------------------------------------
- * | Module Init and Probe        |       0x0199       |                |
+ * | Module Init and Probe        |       0x019b       |                |
  * | Mailbox commands             |       0x1206       | 0x11a5-0x11ff	|
  * | Device Discovery             |       0x2134       | 0x2112-0x2115  |
  * |                              |                    | 0x2127-0x2128  |
diff --git a/drivers/scsi/qla2xxx/qla_fw.h b/drivers/scsi/qla2xxx/qla_fw.h
index e7ded95afb9a8..cb342da9166af 100644
--- a/drivers/scsi/qla2xxx/qla_fw.h
+++ b/drivers/scsi/qla2xxx/qla_fw.h
@@ -1173,7 +1173,10 @@ struct device_reg_24xx {
 #define CSRX_FLASH_ACCESS_ERROR	BIT_18	/* Flash/NVRAM Access Error. */
 #define CSRX_DMA_ACTIVE		BIT_17	/* DMA Active status. */
 #define CSRX_DMA_SHUTDOWN	BIT_16	/* DMA Shutdown control status. */
-#define CSRX_FUNCTION		BIT_15	/* Function number. */
+#define CSRX_FUNCTION		BIT_15	/* 24xx function 0 or 1. */
+/* Physical port 0-3 on 27xx/28xx/29xx. */
+#define CSRX_PORT_MASK		(BIT_15 | BIT_14 | BIT_13 | BIT_12)
+#define CSRX_PORT_SHIFT		12
 					/* PCI-X Bus Mode. */
 #define CSRX_PCIX_BUS_MODE_MASK	(BIT_11|BIT_10|BIT_9|BIT_8)
 #define PBM_PCI_33MHZ		(0 << 8)
diff --git a/drivers/scsi/qla2xxx/qla_os.c b/drivers/scsi/qla2xxx/qla_os.c
index 5b1fb7e5e0980..ee91fae681121 100644
--- a/drivers/scsi/qla2xxx/qla_os.c
+++ b/drivers/scsi/qla2xxx/qla_os.c
@@ -2633,6 +2633,68 @@ static struct isp_operations qla27xx_isp_ops = {
 	.initialize_adapter	= qla2x00_initialize_adapter,
 };
 
+/*
+ * Physical port from the ISP control/status register.
+ *
+ * The register is in the MMIO block mapped by iospace_config (BAR0 on
+ * 27xx/28xx/29xx, BAR1 on 25xx). Hyper-V does not emulate it, so it
+ * still names the port when DDA presents every function as function 0
+ * and forces PCI_INTERRUPT_PIN to 0.
+ *
+ * When PCI_INTERRUPT_PIN reads 0 (vfio, Hyper-V DDA), read the physical
+ * port: 27xx/28xx/29xx use ctrl_status[15:12] for port 0-3; the bit-15
+ * path sets port_no for 25xx and other FWI2; bits 14:12 are not a port
+ * number on 25xx. When the pin is valid, keep port_no from set_isp_flags().
+ * portnum stays PCI_FUNC() from probe for IS_QLA83XX IDC.
+ * Read this after
+ * iospace_config() and before qla24xx_reset_risc() writes
+ * ctrl_status. Do not decrement.
+ */
+static void
+qla2x00_port_no_from_csrx(struct qla_hw_data *ha)
+{
+	struct device_reg_24xx __iomem *reg;
+	u32 csr, port;
+	u8 pin = 0;
+
+	if (!IS_FWI2_CAPABLE(ha) || IS_P3P_TYPE(ha) || !ha->iobase)
+		return;
+
+	pci_read_config_byte(ha->pdev, PCI_INTERRUPT_PIN, &pin);
+	if (pin)
+		return;
+
+	reg = &ha->iobase->isp24;
+	csr = rd_reg_dword(&reg->ctrl_status);
+	if (csr == ISP_REG_DISCONNECT)
+		return;
+
+	if (IS_QLA27XX(ha) || IS_QLA28XX(ha)) {
+		port = (csr & CSRX_PORT_MASK) >> CSRX_PORT_SHIFT;
+		if (port > 3) {
+			ql_log_pci(ql_log_warn, ha->pdev, 0x019a,
+			    "port %u from ctrl_status=0x%x is out of range.\n",
+			    port, csr);
+			return;
+		}
+		ha->port_no = port;
+		ql_log_pci(ql_log_info, ha->pdev, 0x019b,
+		    "port %u ctrl_status=0x%x replaces the INTx pin.\n",
+		    port, csr);
+		return;
+	}
+
+	ha->port_no = (csr & CSRX_FUNCTION) ? 1 : 0;
+	if (IS_QLA25XX(ha))
+		ql_log_pci(ql_log_info, ha->pdev, 0x019b,
+		    "25xx port %u ctrl_status=0x%x replaces the INTx pin.\n",
+		    ha->port_no, csr);
+	else
+		ql_log_pci(ql_log_info, ha->pdev, 0x019b,
+		    "INTx pin is 0; ctrl_status=0x%x port=%u.\n",
+		    csr, ha->port_no);
+}
+
 static inline void
 qla2x00_set_isp_flags(struct qla_hw_data *ha)
 {
@@ -2804,7 +2866,13 @@ qla2x00_set_isp_flags(struct qla_hw_data *ha)
 		/* Get adapter physical port no from interrupt pin register. */
 		pci_read_config_byte(ha->pdev, PCI_INTERRUPT_PIN, &ha->port_no);
 		if (ha->port_no == 0) {
-			/* None of INT[A|B|C|D] may be virtualized by vfio */
+			/*
+			 * vfio and Hyper-V DDA clear or force the pin to 0;
+			 * PCI_FUNC() is not the physical port on quad adapters.
+			 * 25xx/27xx/28xx/29xx replace port_no from
+			 * ctrl_status in qla2x00_port_no_from_csrx() when
+			 * the INTx pin reads 0.
+			 */
 			ha->port_no = PCI_FUNC(ha->pdev->devfn);
 		} else {
 			if (IS_QLA25XX(ha) || IS_QLA2031(ha) ||
@@ -3167,7 +3235,6 @@ qla2x00_probe_one(struct pci_dev *pdev, const struct pci_device_id *id)
 		ha->mr.host_info_resend = false;
 		ha->mr.hinfo_resend_timer_tick = QLAFX00_HINFO_RESEND_INTERVAL;
 	} else if (IS_QLA27XX(ha)) {
-		ha->portnum = PCI_FUNC(ha->pdev->devfn);
 		ha->max_fibre_devices = MAX_FIBRE_DEVICES_2400;
 		ha->mbx_count = MAILBOX_REGISTER_COUNT;
 		req_length = REQUEST_ENTRY_CNT_83XX;
@@ -3184,7 +3251,6 @@ qla2x00_probe_one(struct pci_dev *pdev, const struct pci_device_id *id)
 		ha->nvram_conf_off = ~0;
 		ha->nvram_data_off = ~0;
 	} else if (IS_QLA28XX(ha)) {
-		ha->portnum = PCI_FUNC(ha->pdev->devfn);
 		ha->max_fibre_devices = MAX_FIBRE_DEVICES_2400;
 		ha->mbx_count = MAILBOX_REGISTER_COUNT;
 		req_length = REQUEST_ENTRY_CNT_83XX;
@@ -3221,6 +3287,8 @@ qla2x00_probe_one(struct pci_dev *pdev, const struct pci_device_id *id)
 	if (ret)
 		goto iospace_config_failed;
 
+	qla2x00_port_no_from_csrx(ha);
+
 	ql_log_pci(ql_log_info, pdev, 0x001d,
 	    "Found an ISP%04X irq %d iobase 0x%p.\n",
 	    pdev->device, pdev->irq, ha->iobase);
-- 
2.53.0




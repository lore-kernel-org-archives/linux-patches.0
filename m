Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443862;
	b=Jj6bHO6R1vRauuwwucM4te6ASv/WefuJE34IMTngQb++BiIFg3eIAIhNGRoLb9ms4Mit
	 0yZp9MsicVGrB6hiub9MPT0CvI3vSc7WAWxr9X+PNMh6HmjlE2QaPtr4thvWmssresbLy
	 5XUy9bCSsfq2KnxCpMlbyXXWoBY3HVACLiTLPadjh/kP6MKuK24lkYFGSQTkN/YBDdBgB
	 pUR0IF6muHCoSgsen1P/oq8J3KBa6GHI0fNX1SD9GYoLTA2ZE2B6C4tThFYtM6vdvmJ5G
	 OoUTbUzP3vv2leyISPjHQLFbbdHP7oPlFy4INhkHQBawG5KH4rC3UmfBclg94GjPkyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443862;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3AVxDbX6hRXOIkxcp7h7JPU2k4OXK+uKb6UBt0S4X3s=;
	b=vjFg6xA0jnIWGnnkHOVi/wszeuE3jSMMJoYzhERZgXrrjTT3BG7TT2U7sV8kORqJ0ymr
	 DCMi+ncRPrLfiCu443acOA/IXUzW63ax3xFHPOUmz8NlEaGipyLgRgRrKsCc3RO2NmY0f
	 ATvws5FjuAqZYUUd5VCBQFeAUqQemNyAI/rYBmmEVwIAWF3TY+eGbbbaQ28UIyjWy3xmp
	 1dCKaNwNn7ttmKH1xEXcQ2q6MGvA6Aufzg6s436uBfW4QVjaWNw27hQY1vtOLZaAPM/ZB
	 Miq9WyJbhBHs45YnAwYsi37rUyTZJs8Y103CUSNyQeAzLKSZWC3v5k4i8ekJqTsx7qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ic58z5JO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 401EE606A33C;
	Wed, 16 Dec 2026 17:57:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ic58z5JO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 975B81F00936;
	Wed, 16 Dec 2026 17:57:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443862;
	bh=3AVxDbX6hRXOIkxcp7h7JPU2k4OXK+uKb6UBt0S4X3s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ic58z5JOQFg1GLG2JI9KUR5FSJDe0UjmnbGSWBjBJVkcnRxMGefJoJq5Gv2U75UPk
	 /1BgMkMkaptobY1G75dUisacPDrwQwKIVjr8AvMy9RTAfGxbex1mwlawegHwxjfgEs
	 ORud3fIrnve5V1XUq9+g+/9ylDVUiAhCwd/hvzZk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Laurence Oberman <loberman@redhat.com>,
	Sashiko <sashiko-dev@google.com>,
	Nilesh Javali <njavali@marvell.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 538/631] scsi: qla2xxx: Take the port from ISP control/status
Date: Wed, 16 Dec 2026 15:51:54 +0100
Message-ID: <20261216145308.500930738@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
[ loberman: 6.6.y has no ISP29xx support; dropped the IS_QLA29XX() check
  and the 29xx portnum hunk. ]
Signed-off-by: Laurence Oberman <loberman@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/scsi/qla2xxx/qla_dbg.c |  2 +-
 drivers/scsi/qla2xxx/qla_fw.h  |  5 ++-
 drivers/scsi/qla2xxx/qla_os.c  | 74 ++++++++++++++++++++++++++++++++--
 3 files changed, 76 insertions(+), 5 deletions(-)

diff --git a/drivers/scsi/qla2xxx/qla_dbg.c b/drivers/scsi/qla2xxx/qla_dbg.c
index 37a308c020f9c..a7f415d28b745 100644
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
index d343bda31f827..25d32fcfd2798 100644
--- a/drivers/scsi/qla2xxx/qla_os.c
+++ b/drivers/scsi/qla2xxx/qla_os.c
@@ -2648,6 +2648,68 @@ static struct isp_operations qla27xx_isp_ops = {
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
@@ -2819,7 +2881,13 @@ qla2x00_set_isp_flags(struct qla_hw_data *ha)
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
@@ -3182,7 +3250,6 @@ qla2x00_probe_one(struct pci_dev *pdev, const struct pci_device_id *id)
 		ha->mr.host_info_resend = false;
 		ha->mr.hinfo_resend_timer_tick = QLAFX00_HINFO_RESEND_INTERVAL;
 	} else if (IS_QLA27XX(ha)) {
-		ha->portnum = PCI_FUNC(ha->pdev->devfn);
 		ha->max_fibre_devices = MAX_FIBRE_DEVICES_2400;
 		ha->mbx_count = MAILBOX_REGISTER_COUNT;
 		req_length = REQUEST_ENTRY_CNT_83XX;
@@ -3199,7 +3266,6 @@ qla2x00_probe_one(struct pci_dev *pdev, const struct pci_device_id *id)
 		ha->nvram_conf_off = ~0;
 		ha->nvram_data_off = ~0;
 	} else if (IS_QLA28XX(ha)) {
-		ha->portnum = PCI_FUNC(ha->pdev->devfn);
 		ha->max_fibre_devices = MAX_FIBRE_DEVICES_2400;
 		ha->mbx_count = MAILBOX_REGISTER_COUNT;
 		req_length = REQUEST_ENTRY_CNT_83XX;
@@ -3236,6 +3302,8 @@ qla2x00_probe_one(struct pci_dev *pdev, const struct pci_device_id *id)
 	if (ret)
 		goto iospace_config_failed;
 
+	qla2x00_port_no_from_csrx(ha);
+
 	ql_log_pci(ql_log_info, pdev, 0x001d,
 	    "Found an ISP%04X irq %d iobase 0x%p.\n",
 	    pdev->device, pdev->irq, ha->iobase);
-- 
2.53.0




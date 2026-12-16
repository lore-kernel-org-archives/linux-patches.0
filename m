Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435003;
	b=b4wWeHihE2KrC2Mb9h+z90JXarjK0lSa7UQXN289eFn7KT3Ni/Hh9rUafJBL0I+xJ7IG
	 k8lFweJLQxwc/R8eU4uxpmIpKHkp5B2MZzpJ9r260NZmE9hBGgRXXfxpF3Y+K2YVcU3MV
	 A2ZX7jidrWsah4xgFtSenrhn1kitbGgttW8CWk7noxptI3mzoy+7Q1WwsCVVahAJSkgde
	 VDluSL5N0p5EZ0Oy1u7hcvhzJQeFaPIRZbTq44EApYvEFwnR5UTlGxt1B2mCfZ544wgjy
	 hNM5HUfs0GT1X67gO6mi6CRVgJP5cykIFcpObbRRCToSLuuRzlJeBVi+PhjMse0AiZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435003;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xui9MrmTa7ShcBB/MS+eiL8++Ant53RVJQFLQRNHm6I=;
	b=RfsjRnGwfTkURgbVIDVmTTtAriUB3PiR+tQQVNDKsSQy7UoPA1h4RWKVZGR61+xWjvz2
	 W9ZWe6G6ZUUxi1k+LmU4vzh7cyVzG23RPblW6QBpDzUHneEGbWskz8yQ7Gf6pYanjNcBN
	 aGFX24YcpODj3eMTkQWFLrbT1LH05wayzTCNDliCBN+4dnPj9yrGYAlrFWdiJjGlDkac7
	 N//2HkBQ5Ueas7vHru97KFx2kN7nXQ+tOBZ454zuEjPPXGmNuuefSjL37/qNVdThqfLQ7
	 oXIPK0c/GeOUA8QYhWtA0fAEKVMqDl/Cv25vu+3W9IXJ0/yCTRs/hxwDbhc9AztPFsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=djopElvX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26309606A31D;
	Wed, 16 Dec 2026 15:30:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=djopElvX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C4C41F00936;
	Wed, 16 Dec 2026 15:30:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435003;
	bh=xui9MrmTa7ShcBB/MS+eiL8++Ant53RVJQFLQRNHm6I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=djopElvX939jWsKiJXfKk0paKsRaEdbPCNXS4X4s/t/oa/yqZXOC+UEfiXKa6IXkE
	 ALYBq8V5+do/p4xEreMzXaLwOXid1sDQx1S3Qfwa1FWhi4rfooJk6f5PbK3QCfFb6R
	 3ncrA9mOFpnZSTqzQMxlhPad+tU5mCvhchQDGjUs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guanglei Zhu <zhugl3@xiaopeng.com>,
	Weibin Liu <liuwb@xiaopeng.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 7.3 0546/1124] scsi: mpt3sas: Validate data_out size before SMP link-reset check
Date: Wed, 16 Dec 2026 15:44:47 +0100
Message-ID: <20261216145356.194774746@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Weibin Liu <liuwb@xiaopeng.com>

commit efd68f17acca65f581b9f2fa9ba50c8643ab544d upstream.

_ctl_do_mpt_command() handles MPI2_FUNCTION_SMP_PASSTHROUGH by reading
data[1] and data[10] of the data_out buffer to detect SMP link-reset
requests. The non-IMMEDIATE path sets data = data_out after checking only
for a NULL pointer, so a payload shorter than 11 bytes can read past the
end of the buffer, and out-of-bounds bytes can unexpectedly set
ioc_link_reset_in_progress and ignore_loginfos.

However, a short SMP request is not invalid: SMP_REPORT_GENERAL, for
example, can use an 8-byte payload. Rejecting every data_out smaller than
11 bytes would break valid requests.

Instead, require enough data only when checking for a link reset, and keep
sending the request normally otherwise. The IMMEDIATE path reads from the
request frame rather than data_out, so data_out_sz does not apply to it.

Fixes: f92363d12359 ("[SCSI] mpt3sas: add new driver supporting 12GB SAS")
Cc: stable@vger.kernel.org # 3.8+
Reviewed-by: Guanglei Zhu <zhugl3@xiaopeng.com>
Signed-off-by: Weibin Liu <liuwb@xiaopeng.com>
Link: https://patch.msgid.link/20261029073316.4188569-1-liuwb@xiaopeng.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/scsi/mpt3sas/mpt3sas_ctl.c |   18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

--- a/drivers/scsi/mpt3sas/mpt3sas_ctl.c
+++ b/drivers/scsi/mpt3sas/mpt3sas_ctl.c
@@ -57,9 +57,13 @@
 #include <linux/io.h>
 #include <linux/uaccess.h>
 
+#include <scsi/sas.h>
+
 #include "mpt3sas_base.h"
 #include "mpt3sas_ctl.h"
 
+/* PHY operation byte in an SMP PHY Control request */
+#define SMP_PHY_CONTROL_OP_OFFSET	10
 
 static struct fasync_struct *async_queue;
 static DECLARE_WAIT_QUEUE_HEAD(ctl_poll_wait);
@@ -959,13 +963,17 @@ _ctl_do_mpt_command(struct MPT3SAS_ADAPT
 		Mpi2SmpPassthroughRequest_t *smp_request =
 		    (Mpi2SmpPassthroughRequest_t *)mpi_request;
 		u8 *data;
+		bool immediate;
 
 		if (!ioc->multipath_on_hba) {
 			/* ioc determines which port to use */
 			smp_request->PhysicalPort = 0xFF;
 		}
-		if (smp_request->PassthroughFlags &
-		    MPI2_SMP_PT_REQ_PT_FLAGS_IMMEDIATE)
+
+		immediate = smp_request->PassthroughFlags &
+			    MPI2_SMP_PT_REQ_PT_FLAGS_IMMEDIATE;
+
+		if (immediate)
 			data = (u8 *)&smp_request->SGL;
 		else {
 			if (unlikely(data_out == NULL)) {
@@ -978,7 +986,11 @@ _ctl_do_mpt_command(struct MPT3SAS_ADAPT
 			data = data_out;
 		}
 
-		if (data[1] == 0x91 && (data[10] == 1 || data[10] == 2)) {
+		if ((immediate ||
+		     data_out_sz >= SMP_PHY_CONTROL_OP_OFFSET + 1) &&
+		    data[1] == SMP_PHY_CONTROL &&
+		    (data[10] == PHY_FUNC_LINK_RESET ||
+		     data[10] == PHY_FUNC_HARD_RESET)) {
 			ioc->ioc_link_reset_in_progress = 1;
 			ioc->ignore_loginfos = 1;
 		}



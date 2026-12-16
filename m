Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441421;
	b=BkY2AlVhanncFKqeWyfFMl/YNG53piHyhH07CE2pd++ulo6FESMFOIb+EUflAJ81buqO
	 /sMC3tYk0Eeu4VBnEoEIAPjP6LlwaDiWHlMxPSerB6QANUqyflnuhm3Yn8wDMIJG82mWL
	 80I7gYx/gjFnTSZWsPT2A/IWtqGuVrT2qwSdAAmHdFKbPcm8IiMojGVWhwguScByiPNkL
	 nxAO6lf5Wwa5evvEOGID48+nNlsWiWNxZhNxgAxWqyv7WyHoXf/GR233FOr0SJq3KRAFa
	 +cpELGQsPZmcYlVbKchMIt9KjiaSO2Zi2Qd3i+ouZzzQBGcbD/fJbKRQwr7gk7BtKuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441421;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gdaFmruqOMH75QVFvlh1VO4MwNYiGR9P07igpqi79jw=;
	b=e3pNCNLK8XHZBbttzJ41NeGIc9Fu76Hw9Zd4wTb8oouTzMdtv0BSH2+eBKRFzA2FcqC7
	 JjJh9n05u/TGbmveFiYshsB7HYQmtWUMup/3hBgrgZGU0riYX7VsnLff1rTAOInPey5qk
	 7dNdGOdVF70+AgKBzOrqAwCtWpAY5MIvKdjuHx7B1tbjH12pK7ZHpgS8nNNi/RfL0aUhu
	 avbL85hYQSVENr7kQ9hJm2oC54PiG6nPqAn2LAvsN3NmKRQO5IrC/WgF/ZLlpQTRlTekb
	 gdM+68KyWywmJIF1KRWy9tmg50qFVJHtk2vK82MU/2yWGl/dZEUvi2c3vLX5bmaYaFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=icfYcUDi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67FEA606A320;
	Wed, 16 Dec 2026 17:17:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=icfYcUDi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC8901F00936;
	Wed, 16 Dec 2026 17:17:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441421;
	bh=gdaFmruqOMH75QVFvlh1VO4MwNYiGR9P07igpqi79jw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=icfYcUDiEjQz08pFskNL1JkqjVLBHuh+sF9c5lPf0w9xsJj1Iz9b0J3QCYl+c6a+R
	 jcS0OGf8icdltuFajuHcf3G0J7hZOBzDAvthj+ThQ8grTuFqpAs1d940dbRv4ReiUu
	 kX8VegLixWE21Jc0+Rr6E5Mk/tETmZ4CQgzZnzPk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guanglei Zhu <zhugl3@xiaopeng.com>,
	Weibin Liu <liuwb@xiaopeng.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 6.12 417/747] scsi: mpt3sas: Validate data_out size before SMP link-reset check
Date: Wed, 16 Dec 2026 15:48:07 +0100
Message-ID: <20261216145317.287847722@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
@@ -905,13 +909,17 @@ _ctl_do_mpt_command(struct MPT3SAS_ADAPT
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
@@ -924,7 +932,11 @@ _ctl_do_mpt_command(struct MPT3SAS_ADAPT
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



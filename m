Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386867;
	b=lDB4P/B2PAn65VPRrOyLqgLVv/O/8UZOXG5y9/cTp1T3IwYSk2FqCAg+Ms/Afx00GAed
	 rlZo90w4Pv1BC2NVttMN5KHlPuquDbHFJPDXDtSu1ckC8zr+p5C957P9exurAB9/SOkQ6
	 dUQGW7QYOyNZlQHaodvnyCpuV+BTp0HvrwsNCXYddTCz5aU4gRxB4R8EYH3KXu3T1TT8Z
	 PqYTCkbC+yEeTuMVCHI5cDOXd80Krw6TBbSo3n+cYz/SIQ2mPjCKpz96+tcWKr5atl5yN
	 Y+a74r37xEH1DI5TgVEMXZw6XU9L9km8vSJe9eqVvBglflsCU4JHr0rxycVjpP2uCWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386867;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5XitlzOpxGt2wk//7fyUcFm+Uptm8snyFfsiSU01uq4=;
	b=3sxlJYzk+qyox57jrbSO0pHlSbkj/hnVIUpB+s5S6eGb0JnFQ1+WHhiN5to27yfXmYpM
	 +/TwEkYvKI+eOx4SzqtH0LR9/HHmAZ/vYT3Xo9sn+mQUEHF/jA/Idk9KQ592vEr/I79Tn
	 l1bYALDoHmjrD50BuQOw9kxSh0HlaH4Ow5oSkX38NTWom1qcZcTv93tR1q+iA6AhUyEsN
	 JnXfNLFSGVm1rnjf2CPFLWLUe1NbDt1/YLuHekennpGxcAPCE33I2LOc4P2St5fO5TFZb
	 577ew/Af4hp/Gb3PY9sK51TO6s3u/DmcidEx+bhN5Im+Pmjg3MFw+7hKa6NgfdnnKkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DbZMr7TX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF6FE606A32C;
	Fri,  4 Dec 2026 12:21:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DbZMr7TX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3016D1F000C2;
	Fri,  4 Dec 2026 12:21:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386867;
	bh=5XitlzOpxGt2wk//7fyUcFm+Uptm8snyFfsiSU01uq4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DbZMr7TXTG4WezKwEU6ub312fWfE2pVcanxCB1vFt+1OBXAF6/5xOqQsUMatv2eyw
	 MBLuX78rEfOhwDk79W8seMMtDD7cF2YlIoPlKjYKrPooP2PaTBFcaSdL1jFHHFkOI5
	 6mpOL0SkJr7nI472HRbqlQ11fVW5aj3znP08oKaY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Suyuan Wang <stevewong@hust.edu.cn>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 6.6 1147/1167] ALSA: firewire-lib: Abort the FCP transaction on a bus reset
Date: Fri,  4 Dec 2026 19:09:34 +0900
Message-ID: <20261204100732.063215312@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Suyuan Wang <stevewong@hust.edu.cn>

commit 5e8802bf480da76634a8ac929c29af7b7acde615 upstream.

When fcp_bus_reset() marks a transaction as STATE_BUS_RESET,
fcp_avc_transaction() sleeps and resends the command, but leaves the
state as it is. The response to the resent command is then ignored, and
the next wait returns at once, so the loop keeps resending the command
without a retry limit until sending fails.

The AV/C Digital Interface Command Set General Specification 4.2 says
that a target which detects a bus reset discards any AV/C transaction
in progress without returning a response. So instead of resending, end
the transaction on a bus reset and return -EAGAIN, so that the caller
can start the sequence again. ERROR_DELAY_MS and <linux/delay.h> have no
users left after this, so drop them.

Found with a static analysis tool and checked by hand.

Suggested-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Fixes: 31ef9134eb52 ("ALSA: add LaCie FireWire Speakers/Griffin FireWave Surround driver")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
Reviewed-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Link: https://patch.msgid.link/20261122-firewire-busreset-v2-1-e104d785c8a1@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/firewire/fcp.c |    5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

--- a/sound/firewire/fcp.c
+++ b/sound/firewire/fcp.c
@@ -14,7 +14,6 @@
 #include <linux/sched.h>
 #include <linux/spinlock.h>
 #include <linux/wait.h>
-#include <linux/delay.h>
 #include "fcp.h"
 #include "lib.h"
 #include "amdtp-stream.h"
@@ -22,7 +21,6 @@
 #define CTS_AVC 0x00
 
 #define ERROR_RETRIES	3
-#define ERROR_DELAY_MS	5
 #define FCP_TIMEOUT_MS	125
 
 int avc_general_set_sig_fmt(struct fw_unit *unit, unsigned int rate,
@@ -272,7 +270,8 @@ deferred:
 			ret = t.response_size;
 			break;
 		} else if (t.state == STATE_BUS_RESET) {
-			msleep(ERROR_DELAY_MS);
+			ret = -EAGAIN;
+			break;
 		} else if (++tries >= ERROR_RETRIES) {
 			dev_err(&t.unit->device, "FCP command timed out\n");
 			ret = -EIO;



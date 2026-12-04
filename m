Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389551;
	b=fWtDqr/LhT7ZKIfV+dZFKXu86qOWnINQ5x/lLKRP2e1UcHKyzgBcB5BK8F9D8vnyJEIT
	 8yj12ZvzhTwcClJF7uZ7mn7b5QRXeXBrc0X2YlxmCTx4pABwgmbEnMMyr5TXBgCIQcgbt
	 EzNB7nhi5nWQb1ksO0HqYhts9D1SxxPCkti51lO7nweWogfH7xeLqUjAWjPc1i+e3AJQ3
	 rBpiPxGlW525aL6gE2PNTbEaihSgZYwCsa9QT8mvZpn85VZDqxyaidO086VhvS/VNOUhc
	 y48ZddCbOTSzaAnAscpw8tJ76QNgeEI4Hc/qWJvO7h/B/DvF2awL1ZKBsBHbYyQlnFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389551;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zeLorsFxpdFjAPWsSc6vvNrdkB8oD2dS6a4a0IhQCCg=;
	b=G9JtOZF+x7fYyJTM6FsroweeyqQ6jdnF7GUZle+7u1RQqm9/nthridSF73yHOsTRkzP6
	 i4eoLWQmuafnwibzzsRTZWSJOrgPNbv6cdbSJ62KGDV88DMAY3//3/r15BC3DG5Vk6H50
	 iLGutwYjTrcD5PaokQ90/H7hMsi81xmZEfKUIpMk3yGkUSbeBKA5REFgcMNI5Crn00sTJ
	 nTzz2Gh1MuZHOk6b1EYi/lmvjhmCwbFk3mDWXI8eUEu1p3RXhUDGA2veBT0Oz+Wp6IDlW
	 DkcmgdM6392kdxy0FFV9D/TgNtZ4lNbVD0mnvZDNarjkXdR0q+VAdMHoHzNNzhjW2tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wQG4HPX9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E933606A322;
	Fri,  4 Dec 2026 13:05:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wQG4HPX9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AEA81F000C2;
	Fri,  4 Dec 2026 13:05:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389550;
	bh=zeLorsFxpdFjAPWsSc6vvNrdkB8oD2dS6a4a0IhQCCg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wQG4HPX9xIQwK2y0Yd6XIpJidPLE4YbLYcXkKPsuUXmhzlN/9lSICIsDUdl1/cxEb
	 h1mOZh3gooaQzgzyXQWRi4ek+xqddjH+glKljo6qnsR/En12KvpcZyJZBfPLAfE/x8
	 wHrWcNciURIOGW81ZRPWB1JIIMp7QhIKRRdqZolk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Suyuan Wang <stevewong@hust.edu.cn>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 6.1 1036/1059] ALSA: firewire-lib: Abort the FCP transaction on a bus reset
Date: Fri,  4 Dec 2026 19:09:27 +0900
Message-ID: <20261204100710.799638892@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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



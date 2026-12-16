Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436201;
	b=zXHH097r/h7Xo2OsOIvNO0XL9zwDP5E6Yx8BDSfhtFkXTuuUwjpQPaKTLz995t8BvKVO
	 xdciqu1pxpbiky+QuvBdy1f6YL7IMnMgsXz+pqOIjTq0OzIrwcDqgRjU+WxJC7UZkboB3
	 BGVVovvBVqYis3Lhui1LJlcUTL9jvuN1VS9hA73zmjjQuwaM8m3CnKOr2bkVESmDaajg8
	 KoY4MbwI4Qw5565BCgTeqN7id+fqLdss5pynO163Adc4S4SaCZA22Spwq+BzoMePilfEE
	 8PFAMv+9veAuJdSSM8FOgRscAS7n1BySxCyiNcoJikKb2/37N+e8UcRmHwKStUUd+0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436201;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sTPe4Q0qIniDzkqhlpqTV2EpnvWvxezl0NvpoKpSOSk=;
	b=U6I/fWgDPym/oAJHEPUkdFlpIzsZ/cbojxH6q+p6ypnE5oRgKqh/qO48PElYTSkipuzR
	 HwUSuvjzGS8GVs2BfsaUfGdy7w/w9ym6dCiAMZF0hg6ge0e553w99qJayKLmoMqhFm329
	 GHiF1TmIbyvBByvqdERqYo6woMjGecL7QUZkxrWxfb7hrlOzd+r3vheWJTyxxTfl+eKzG
	 ondJ0XMTg21vN5w1RsDMHjBAJVWXv7txY3R8Pt7nehZAuAnk7/Sms9Y0nRCscNGAl+N0T
	 JszSV1PWc9omafjcsnT8NNDRfaRIC0cNMQLmZBjOeRyk7i3qFR0kuc1LmBpb/JMIBqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LWbaZAAQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0110606A31D;
	Wed, 16 Dec 2026 15:50:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LWbaZAAQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4A0C1F00936;
	Wed, 16 Dec 2026 15:50:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436201;
	bh=sTPe4Q0qIniDzkqhlpqTV2EpnvWvxezl0NvpoKpSOSk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LWbaZAAQjjDtYzqYYF2ku22d6rbSQQV6Tc95eKJ31FwI3mIFxshI7GNGXNMyY+s+L
	 b/f+q2v1Iu6sON1X1qOaUKsc/UG+gHlTwWGF5RZuKwixUn51239I1cqm9SjuD83q42
	 bHWzKVojyPhovUSSEVRWRsJyuhd1Al/4XpMXM2s4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vishal Gupta <vishal.gupta_1@philips.com>,
	Jeff Chen <jeff.chen_1@nxp.com>
Subject: [PATCH 7.3 0970/1124] wifi: nxpwifi: fix race on scan_processing in nxpwifi_scan_networks()
Date: Wed, 16 Dec 2026 15:51:51 +0100
Message-ID: <20261216145407.097688322@linuxfoundation.org>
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

From: Vishal Gupta <vishal.gupta_1@philips.com>

commit 5eae3863d328497d943becbbc26ecac4fe5333e6 upstream.

nxpwifi_scan_networks() tests adapter->scan_processing without holding
any lock and only sets it later under nxpwifi_cmd_lock. The test and the
set are not atomic, so two callers can both observe the flag clear and
both start a scan.

This is reachable because the function has two callers in different
contexts: nxpwifi_cfg80211_scan() runs under the wiphy mutex, while
nxpwifi_active_scan_req_for_passive_chan() runs from the driver's main
work via nxpwifi_check_next_scan_command(), which is not serialized
against cfg80211 ops.

After the last scan command completes, nxpwifi_check_next_scan_command()
clears scan_processing and then starts the follow-up hidden SSID scan;
a scan request from user space arriving in that window passes the unlocked
check as well. Both scans then queue commands on scan_pending_q and share
priv->scan_request, so one can clear scan_processing or call
cfg80211_scan_done() while the other is still running.

Move the scan_processing check under nxpwifi_cmd_lock, in the same
critical section that sets it, so that test and set are atomic.

Fixes: 73b01e57ed3e ("wifi: nxp: add nxpwifi driver for IW61x")
Cc: stable@vger.kernel.org
Signed-off-by: Vishal Gupta <vishal.gupta_1@philips.com>
Signed-off-by: Jeff Chen <jeff.chen_1@nxp.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/wireless/nxp/nxpwifi/scan.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/nxp/nxpwifi/scan.c b/drivers/net/wireless/nxp/nxpwifi/scan.c
index 4eeba6700aa7..8ae55d5e5896 100644
--- a/drivers/net/wireless/nxp/nxpwifi/scan.c
+++ b/drivers/net/wireless/nxp/nxpwifi/scan.c
@@ -1336,12 +1336,6 @@ int nxpwifi_scan_networks(struct nxpwifi_private *priv,
 	u8 scan_current_chan_only;
 	u8 max_chan_per_scan;
 
-	if (adapter->scan_processing) {
-		nxpwifi_dbg(adapter, WARN,
-			    "cmd: Scan already in process...\n");
-		return -EBUSY;
-	}
-
 	if (priv->scan_block) {
 		nxpwifi_dbg(adapter, WARN,
 			    "cmd: Scan is blocked during association...\n");
@@ -1356,6 +1350,12 @@ int nxpwifi_scan_networks(struct nxpwifi_private *priv,
 	}
 
 	spin_lock_bh(&adapter->nxpwifi_cmd_lock);
+	if (adapter->scan_processing) {
+		spin_unlock_bh(&adapter->nxpwifi_cmd_lock);
+		nxpwifi_dbg(adapter, WARN,
+			    "cmd: Scan already in process...\n");
+		return -EBUSY;
+	}
 	adapter->scan_processing = true;
 	spin_unlock_bh(&adapter->nxpwifi_cmd_lock);
 
-- 
2.56.1




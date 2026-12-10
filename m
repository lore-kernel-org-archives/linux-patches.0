Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911714;
	b=KRXNFAIiYdR5ooCvTw2EAd2OrNvSSMkDYZ4lJSTaHjufy7EPyWrkuxufRRtXxy7oIY0q
	 W3XR2DyIw03tAJyM/r9gjF7uu+8uF2aQnWIy5NnM4JY1b8+zqGCcQnKO+A5YuIrrftskj
	 HA+LlVXX5iUyB/126NaTVHnzRFM/N82IBTwNfSYIuQLHMHUxXaYI4zbMH2H6ftJ85N5WN
	 kn0EvHLm7x1miYBVfasXho6axf+YnU0mxXqV0zND6am6BKNd634/zVBU2vDbY/Aocc9yy
	 t3eKhe69tUms5Nw5qVqTjhYFuKEv7tnCzvlAotvBmhFZIHrJg5x1wWrYDhtfBdt94yA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911714;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lBR26t238LRCvasSSMTuLU2kKdvs7kaTRsZ7A5tGhmI=;
	b=BfOJVXjf3mTwotPl1lsjsNQaYXiYmG7ZRMnDjMTcZ+drsYcvlRpHHtzytYmzyWTPW0AE
	 TK0UNMuZNr2k1GnCGFVqrOMef5IV2JD1xs07qXafKdwm9JYigBIlNPAtxxOgKLcBh+aPz
	 Fqe4C9O5pz8xE+Cl5ALNP1JAV9pLeIbOCU8k81dokilfF2rHKPbvYJQuMiR/FbGBC5EVM
	 AZJPaSztdE2geziVYWg4oGcH+artZgEWljsX8uPFFUWI3/yP50Ntd5CGG/A6YCPMne9kx
	 zFU/uArPLcMu3gtQ/8yuKreonmEH3EJu+BzmEHbQDnJmjjw/CQ0lq7zgyzZky+0JFtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Mg8PBqt6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F672606A31D;
	Thu, 10 Dec 2026 14:08:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Mg8PBqt6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 84F801F0092B;
	Thu, 10 Dec 2026 14:08:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911714;
	bh=lBR26t238LRCvasSSMTuLU2kKdvs7kaTRsZ7A5tGhmI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Mg8PBqt6S3R8/8JoQ/T6tlhh6ellSFYcKT7T9rbRmaJD45t3ZJQS5A2JL2b3uLLmB
	 QFJu9ILQsYCfpnXWBCAxdBEndUesSOXrga0zZ9jzPWo2Yzg10V+FA/oYEFq7VImgHn
	 98h99dWqrxFQpG2a0knsH0PFj6vROL9Z7QqgHrG4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Oleksandr Havrylov <goainwo@gmail.com>,
	Ping-Ke Shih <pkshih@realtek.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 055/588] wifi: rtw88: validate RX rate to prevent out-of-bound
Date: Thu, 10 Dec 2026 14:32:07 +0100
Message-ID: <20261210134033.443363971@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Ping-Ke Shih <pkshih@realtek.com>

[ Upstream commit bf14367719fa86f7c6922c64d37a2df347954c66 ]

The reported RX rate might be unexpected, causing kernel warns:

  Rate marked as a VHT rate but data is invalid: MCS: 0, NSS: 0
  WARNING: net/mac80211/rx.c:5491 at ieee80211_rx_list+0x183/0x1020 [mac80211]

As the RX rate can be index of an array under certain conditions, validate
it to prevent accessing array out-of-bound potentially.

Tested on HP Notebook P3S95EA#ACB (kernel 6.19.9-1-cachyos):

  - No WARNING: net/mac80211/rx.c:5491 observed after the v2 patch.
The unexpected `NSS: 0, MCS: 0` VHT rate warnings are successfully
mitigated.
  - The system remains fully stable through prolonged idle periods,
high network load, active Bluetooth A2DP usage, and multiple deep
suspend/resume cycles.
  - Zero h2c timeouts or firmware lps state errors observed in dmesg.

Reported-by: Oleksandr Havrylov <goainwo@gmail.com>
Closes: https://lore.kernel.org/linux-wireless/CALdGYqSMUPnPfW-_q1RgYr0_SjoXUejAaJJr-o+jpwCk1S7ndQ@mail.gmail.com/
Tested-by: Oleksandr Havrylov <goainwo@gmail.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Link: https://patch.msgid.link/20260324011001.5742-1-pkshih@realtek.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/wireless/realtek/rtw88/rx.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw88/rx.c b/drivers/net/wireless/realtek/rtw88/rx.c
index 8b0afaaffaa0e..d9e11343d4988 100644
--- a/drivers/net/wireless/realtek/rtw88/rx.c
+++ b/drivers/net/wireless/realtek/rtw88/rx.c
@@ -295,6 +295,14 @@ void rtw_rx_query_rx_desc(struct rtw_dev *rtwdev, void *rx_desc8,
 
 	pkt_stat->tsf_low = le32_get_bits(rx_desc->w5, RTW_RX_DESC_W5_TSFL);
 
+	if (unlikely(pkt_stat->rate >= DESC_RATE_MAX)) {
+		rtw_dbg(rtwdev, RTW_DBG_UNEXP,
+			"unexpected RX rate=0x%x\n", pkt_stat->rate);
+
+		pkt_stat->rate = DESC_RATE1M;
+		pkt_stat->bw = RTW_CHANNEL_WIDTH_20;
+	}
+
 	/* drv_info_sz is in unit of 8-bytes */
 	pkt_stat->drv_info_sz *= 8;
 
-- 
2.53.0




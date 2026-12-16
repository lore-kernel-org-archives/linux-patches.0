Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432972;
	b=kmq19dxGGP7q62N5CRQc7XHK3R5w9dDvuUv5yn9qPf5yhgODigertFC6cz0/BTZ24OLy
	 +w9mg80u7p7AzSyt/QITdnMSTpS3UGSKAXIPVzjJTgUEh+4TJnjKHIgGn09lP5n2P8MIT
	 NP7Qb0oXLwTCOVFyqgI/IDB+84JNXSz2gyU5aSGZknvzxrc3uzShmZm36VLpsOkxJ8VGV
	 aKYMNbYXkMPpw4onA2g8tWxNTxmK1il3ae3oLCbPIzojwKWtPs75za0vSzTXSM0sFYwb4
	 c4160OJEChb/hzIDJDXDLtS7Bn6i/tLyPxpq4lkIhp8v01NFiugn7HDg46VV5QlVQMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432972;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4h/oO6/LWhzfJQ8d9TJNjNZMvDVlYNvd7vj9mN11iGo=;
	b=Ld1PZdPE759ijvqur5GOoUqtd6vu/lXJLLeqddDrGTTnioa4bbkNYVEO/NW40aQmCf8a
	 93ugLjMELVFQT71WesJ2Q7F5/9ELde6xHffq54WbiaLyhut3AmHoqnWya/KageUgDIh8O
	 KaoExGmq7OfiEPi+aRxze89AYP+fOUZYfLXqEquQYQrXH1SEMNkGNmKV+AhLoZbKd7/1a
	 3O90d6e8+9lU2rBttSy+Uc/EB5qGpZcwVidR/ifaFvcywFFz4KLyYpZPru0X03CMWonli
	 uIJ3WX/jH2NodZ1iWf8NkhSwf+dQCNaJ8bYwhVWJbrKAyihYIh8qPmNVu8528jUoMkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DKrGoFCH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F319E606A32F;
	Wed, 16 Dec 2026 14:56:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DKrGoFCH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 529B11F01566;
	Wed, 16 Dec 2026 14:56:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432971;
	bh=4h/oO6/LWhzfJQ8d9TJNjNZMvDVlYNvd7vj9mN11iGo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DKrGoFCHXmnxKwjZ8QVG6n+2o0/sCiZ1n9XwKvVhM6tnjLGT/mjmmytvlE8q70v5+
	 +Gn7uUCLoKHprOUp+xvUgKBwSr44yFbD2dQRtf3aj4z9ptxlAdvaZZiufKu3h1ib7+
	 DSg3mHQqbX1FtxVEGvktcr2/ocG70Bcss2o/IYjs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Felix Fietkau <nbd@nbd.name>,
	Devin Wittmayer <lucid_duck@justthetip.ca>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0032/1124] wifi: mac80211: remove real monitors from the driver on suspend
Date: Wed, 16 Dec 2026 15:36:13 +0100
Message-ID: <20261216145343.501361163@linuxfoundation.org>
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

From: Felix Fietkau <nbd@nbd.name>

[ Upstream commit cdfd08165b88dc633303c575c088034d5a959381 ]

With NO_VIRTUAL_MONITOR, ieee80211_reconfig() adds running monitors to
the driver on resume, but __ieee80211_suspend() does not remove them.
Each resume without WoWLAN thus adds an interface that the driver
already has.

Remove these monitors on suspend, like all other interfaces that
ieee80211_reconfig() adds.

Fixes: 9d40f7e32774 ("wifi: mac80211: add flag to opt out of virtual monitor support")
Signed-off-by: Felix Fietkau <nbd@nbd.name>
Tested-by: Devin Wittmayer <lucid_duck@justthetip.ca>
Link: https://patch.msgid.link/20261110185436.2015505-3-nbd@nbd.name
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mac80211/pm.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/net/mac80211/pm.c b/net/mac80211/pm.c
index de0d7b093520f..24989ded28308 100644
--- a/net/mac80211/pm.c
+++ b/net/mac80211/pm.c
@@ -154,7 +154,9 @@ int __ieee80211_suspend(struct ieee80211_hw *hw, struct cfg80211_wowlan *wowlan,
 			continue;
 		case NL80211_IFTYPE_MONITOR:
 			ieee80211_link_release_channel(&sdata->deflink);
-			continue;
+			if (!ieee80211_hw_check(hw, NO_VIRTUAL_MONITOR))
+				continue;
+			break;
 		case NL80211_IFTYPE_STATION:
 			ieee80211_mgd_quiesce(sdata);
 			break;
-- 
2.53.0




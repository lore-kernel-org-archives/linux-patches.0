Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436811;
	b=tooqS2OaIrmquPgBYhrKQlfr7KlKX3wEne+GUzFu1ImG/LxbVS52OcnGJGzQirQrn8Oi
	 pA8BDHiv5Qh2sk7LjvuA2DOR8whyLHRVYhLelXKAuffO00Oxg8GQTs/xzegAoMGLbX7EP
	 fnJVIPYgP1sXVWG7fZgtMPAVM+kS/HJuSdm3TFTAOCHwCU8OAGAwTYaMVQrKo8ihUDBRL
	 iWJkCRH+bCXKSdzglIuBRcqZamUE7jsuzz/i572KOypGDxIVvPL4sPBVlPmtjXGGCahR8
	 5Qh++xD/dcDKRzagR5j2hm1AhsK39B3NJafpRmMHKDBcAVrFemdzG6QmGyRAqBWBP6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436811;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=I/j4r3cEbnzs1YKy2BpB3LcqCAKumDf6jRuZUzxW5Ys=;
	b=i5SN2vjlsVDOqQG5kFFwfLEPoZgzpmJfE3hNunIDhRX30shtqcjwz0FU8djJxcUIZsqp
	 VMjmc/PzTUVS6uJdfTZrKG/y8t5MjosvOe3c4o1nFNBEv4miYatE27QBeNqvByVAcBcgS
	 sBZG57vVnZt9fX+bKqBHcb65fAEHLUvTkSN/iRXAqT1qmLQWIt/QmDY75/8wZNJereL+j
	 HrWjoc0TRUr8Q4/LLaV1B9K3mArbAda5gb3m0sLXQjokYlCcQIAhGeulRf4Fv/g2HdovZ
	 5QJoMtbnFZPv/9VU3S4cONGLlJfoZ84YI7Q8snB5ytpu83Q30WIfNwTToXfK7yYFO1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y0Hx5vyM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBD35606A32E;
	Wed, 16 Dec 2026 16:00:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y0Hx5vyM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC1871F00936;
	Wed, 16 Dec 2026 16:00:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436811;
	bh=I/j4r3cEbnzs1YKy2BpB3LcqCAKumDf6jRuZUzxW5Ys=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y0Hx5vyMLMW/cbakhBxQaLp3udksxbg3tcNAtE+aFeMwdhAAZ+FptP6mQpbzlr2Sf
	 BgOb0/I65YDMIM/HzQdypX1BNNGhXfZvdavpnMSP6+iFJ2RVUUEl4HLI4K5lgNGRYT
	 /NTKQyvJNmP/1w8NFtMbNCUy6PlQcZUI2NK4aFQw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 059/986] wifi: mac80211: Return NEG_TTLM_RES_REJECT when sdata is not in driver
Date: Wed, 16 Dec 2026 15:38:38 +0100
Message-ID: <20261216145331.016457150@linuxfoundation.org>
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

From: Ian Rogers <irogers@google.com>

[ Upstream commit ee30f6a4f316f3b5950bb5243c59f807f3d633ad ]

drv_can_neg_ttlm() returns enum ieee80211_neg_ttlm_res and initializes
res to NEG_TTLM_RES_REJECT, but returns -EIO if
!check_sdata_in_driver(sdata).

In ieee80211_process_neg_ttlm_req(), any return value other than
NEG_TTLM_RES_ACCEPT is passed to ieee80211_send_neg_ttlm_res(), where
an out-of-range -EIO value hits 'default: WARN_ON(1); return;'.

Return NEG_TTLM_RES_REJECT instead of -EIO when sdata is not in the
driver.

Found via Clang -Wimplicit-int-enum-cast on an x86_64 allyesconfig
build. Verified by building net/mac80211/mlme.o with LLVM=1 W=1
(-Werror) and -Wimplicit-int-enum-cast; not runtime-tested on MLO
hardware.

Fixes: 8f500fbc6c65 ("wifi: mac80211: process and save negotiated TID to Link mapping request")
Signed-off-by: Ian Rogers <irogers@google.com>
Link: https://patch.msgid.link/ae02ab481b5ce8259a22135255de5864777e37d9.1795106967.git.irogers@google.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mac80211/driver-ops.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mac80211/driver-ops.h b/net/mac80211/driver-ops.h
index 55105d238d6bc..bdf52c4722ac3 100644
--- a/net/mac80211/driver-ops.h
+++ b/net/mac80211/driver-ops.h
@@ -1750,7 +1750,7 @@ drv_can_neg_ttlm(struct ieee80211_local *local,
 
 	might_sleep();
 	if (!check_sdata_in_driver(sdata))
-		return -EIO;
+		return NEG_TTLM_RES_REJECT;
 
 	trace_drv_can_neg_ttlm(local, sdata, neg_ttlm);
 	if (local->ops->can_neg_ttlm)
-- 
2.53.0




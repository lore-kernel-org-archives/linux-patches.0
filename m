Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433074;
	b=3xlrGAzW1yjgsi6pvV2Ix8UG7XoNmtBNXFExc3fsfVv5wa+W5l50j0bx6wuKFYMPFmRZ
	 uL6FqInvRh7SLWZP/oLKlMhR45aVMGv/gfJdsUpdkTl4x93QBBNv04Ooeiujoz63yb+Ej
	 eh3kv3XiQRfoy5h8QUlINMTMY7sZK1lXPfAVYwTUYSEm69d11Cl1TIpu3/QcrV6ihInIM
	 nmieRkO13y5gArY11bZb2vZ1EaCtmZ1jksADv1kGCztP377TQ7zCkKcUABd/4n/XUiiK/
	 5DO3JHhxhq1fmWbKXT+fmteipKUm0pIGzcn6gJ8Uw1XLqQmZt9MJTGyO95F73X4UrBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433074;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5RHKoY0APJ0G+XzGVFqBgtdNTA8qBo7LY8qUWu85LwA=;
	b=mok51UJI93MgPrKoI6eJl8Q3O5AZgrQBsexyDLezbLOkfwPEEPdAoQ4j4hIdyiUVAL87
	 8Zp7fpFi/JWOyTNZh+tA8DU5N1QQ9oJNEkH+nDA+OOHuf5jYuHhUVwiFDLqhoYGFkiq6d
	 W5AbI+j+6/oT1agvfdjlmYqMDVrjusrRcv1/EZFoU3FLC9tcaV5KyFKVeb/Jzy16cnNoU
	 PpcCMgx2vhncmWUDvFAEvI/Abbsm3PNImfnes5E6Ndt1sNRwbJvtFdMvmXJkKsZzpsR8C
	 jCA3aOKJanT9237GNI7iI/8hRbgNeRP3ef789xGlqIqSSRpMhTR0RbcQRwkwTpx6JMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jxLZ+Vsw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B169606A31D;
	Wed, 16 Dec 2026 14:57:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jxLZ+Vsw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72A1F1F00936;
	Wed, 16 Dec 2026 14:57:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433074;
	bh=5RHKoY0APJ0G+XzGVFqBgtdNTA8qBo7LY8qUWu85LwA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jxLZ+VswLH/uDn949k/FnhAfShWv6DZWcjDF+JdhGKsVKtiiYghpof+qW/09XERuZ
	 liPM9tXxugebz6VmutBbmkfJEue2EtlE4cJPR3SK3/sZysRbFmtMx7f8795kqCWkJP
	 4P826dlUtIeJUDULA2V5H10XUEp5cVivptLXSVjg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0036/1124] wifi: mac80211: Return NEG_TTLM_RES_REJECT when sdata is not in driver
Date: Wed, 16 Dec 2026 15:36:17 +0100
Message-ID: <20261216145343.599859149@linuxfoundation.org>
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
index f1c0b87fddd5f..3b1b3d368a0dd 100644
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




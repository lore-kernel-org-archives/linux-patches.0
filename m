Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440652;
	b=Qn+KPgnf83QyCCFHg1fImmiOBOiPE+0yBrqqdA2++IlwsIKZ4Mkl7UbQ4eJRJTkoAJx/
	 FjDrgRGyZw+VT/cv5fezNkkDxTyp2Hfr88HdADqXB2qFwQGRnYZfyfP16/fUqB2lw2+lT
	 eiaHqPe04/Dnmdvc1rPVJoeJhR9S6E0WxesEJtJKwsp3KMy4cQQ3eGrnrm7L8Bf32YZJ5
	 KuIZInLf1d/Gvrauep3oGCmPHlxlCT6nNGtMot6hMsqrQHGee4Sv5I9k3x9e3vwKCRit3
	 20F4q4TQU8F0+mxHzKh8fKnDk23nOyJNHJk9zKM1YvQuyWlCX05hmYHHxkbh/7S2cug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440652;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ntPnw97fK4tcsQAGxP+rkqXPOhtxkk3x5SHs+ebiROg=;
	b=dtNUwi0FVVezzPuqD9ouXDqOg3erDAh1sgs2yRy29D33YzOuQCMD/5Na/O+5h42Ba8wO
	 9kWRK2qrrluxVlVaJwd65vqKa5rBUHwQgK3O17TIIDvIZ2D7tkILrWWMO4o+pQKZ3u6Xt
	 iJGVLC+RX0s0j6h4m5NdY5D+8TgkaacIDzfoQe5ZYqlGxxLiuUcRivXx1HUO2loktTXbu
	 s7psr2PN5yKKsqG53sI/fdVFIDI+PUOafR3NEDh6uM6sTQUhmmHIO1cvwiQt2ORaEfNa7
	 fu5Awm1SXTpMjDrYvwO8LI7Z+2HwCZ9xb/euVg8R1hr4Z4aa7E4+mC7SEWP5TPGV8TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="jV/pgtIg";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69AFB606A320;
	Wed, 16 Dec 2026 17:04:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jV/pgtIg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB5F21F01566;
	Wed, 16 Dec 2026 17:04:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440652;
	bh=ntPnw97fK4tcsQAGxP+rkqXPOhtxkk3x5SHs+ebiROg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jV/pgtIg6tMMZGz/0r0AfNehbKDiumAbNWTkrKmrl8JlipItKYkFe0gpM0OczUOqw
	 rbWZ+v8Szox+C2GQUeleorFM25T6lYZ753OwU105efhigzDugeyDYnui9ACdwLYn6J
	 eIjwHBTElSx4XOex/aNdpj68JfIN0ibSfIwXQilo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 095/747] wifi: mac80211: Return NEG_TTLM_RES_REJECT when sdata is not in driver
Date: Wed, 16 Dec 2026 15:42:45 +0100
Message-ID: <20261216145308.240440778@linuxfoundation.org>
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
index 69de9fdd779f2..03f23a0e38ed0 100644
--- a/net/mac80211/driver-ops.h
+++ b/net/mac80211/driver-ops.h
@@ -1722,7 +1722,7 @@ drv_can_neg_ttlm(struct ieee80211_local *local,
 
 	might_sleep();
 	if (!check_sdata_in_driver(sdata))
-		return -EIO;
+		return NEG_TTLM_RES_REJECT;
 
 	trace_drv_can_neg_ttlm(local, sdata, neg_ttlm);
 	if (local->ops->can_neg_ttlm)
-- 
2.53.0




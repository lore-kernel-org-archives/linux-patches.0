Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444361;
	b=KwqWYISIm6ZqHoi1FKp7lzuqce4fYZSC+cUgMPIQ2hJP7izGy0f/kxj8V+kdhzl+WCAt
	 gPIq85f1dhxqE1tqRengugdDut5bLU/zrGA3xCT7+2O3tdRap38Np7kf3zpPKfpRwdA3U
	 5z0A4/IKWYjxocxGcCiXeN4+D74iSog7pwFEttaOBoKJCDvtg+7ciwxlniwjlrA6fcqYf
	 irectiFcBimzv3d+qK45L+z1wDlptOeVp7/mz8aT0IjRMAX4tSpUNNG6G2m9yUjiALiDa
	 +58lVihfhEDUZRSm5+1teT6awGwOTohj9L1POgdRltacvmp14W2KlTXJsyGlDOsa5sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444361;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G/hmcxD/UyTe3KbPkzJwtV/mSikKWukrU/8xQXgyBsk=;
	b=k1RjmUyZc/46pPklnVwsPRedotmOR5NUDGJilMDw/ryzhNGC0h2tGvKOzmeboNqKehhK
	 DYHLTdLwPRSOBOWgsE4pYRx5SXHpmx73w/F0E2X9rRXFHMYoOMxSqiTYDJYeDZF7RlKBm
	 zxtn0xElxmBKU0Z2/d0CYY+pOVV62KNinfvidRZ5pqOl0hl/5cav6C1BSiu1Bed2+LyEN
	 VjcUb+/PsInTtbXVLGalq5sWCbwpmJX7PShHTZT7nxn237RxDQ1G9PdodNV9+xPjBCrsA
	 pa88w/D+T091EKNzjsgz5ZmeKoQTZd5Exrfrm6m8bxvWsVmHINccnboDmy/q5/aL4IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CIRt4lLd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C79E9606A33D;
	Wed, 16 Dec 2026 18:06:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CIRt4lLd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F9D21F01567;
	Wed, 16 Dec 2026 18:06:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444361;
	bh=G/hmcxD/UyTe3KbPkzJwtV/mSikKWukrU/8xQXgyBsk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CIRt4lLdOoJ8eUJvUfHGAiLtJJWXtUiD9ZJQEGyUbJUTQgcz30xxGHQNx7MuG/mtf
	 yt7a7M3LrFKJpfXoN7IX2KsWHtP9ma0xO8wP+uarbSxHuwcnDWy9tOgENOwkRiiNrv
	 dQbCvDQqQdZmpkA8O1Z/u7SefXtfNbs+mQUs0NfM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	David Laight <david.laight.linux@gmail.com>,
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Jakub Kicinski <kuba@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 036/540] tipc: Dont send random pad bytes in RESET/ACTIVATE messages
Date: Wed, 16 Dec 2026 15:44:53 +0100
Message-ID: <20261216145247.204682627@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: David Laight <david.laight.linux@gmail.com>

commit 81c600c26302a27852ed8b19c5f2f647ea3555c9 upstream.

The interface name is passed in a fixed length (TIPC_MAX_IF_NAME) buffer.
Replace the strcpy(data, l->if_name) with memcpy() so that the
pad bytes are actually written (l->if_name[] is zero padded)
rather than sending random bytes from the skb to the remote system.

Replace two other strcpy() with strscpy().

Fixes: e74a386d70c7 ("tipc: remove pre-allocated message header in link struct")
Signed-off-by: David Laight <david.laight.linux@gmail.com>
Reviewed-by: Tung Nguyen <tung.quang.nguyen@est.tech>
Link: https://patch.msgid.link/20260829115813.188600-1-david.laight.linux@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ adapted to 6.1.y: strscpy() requires an explicit size ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/tipc/link.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/net/tipc/link.c b/net/tipc/link.c
index 4a0efdaf767fa..12facdc7ed18a 100644
--- a/net/tipc/link.c
+++ b/net/tipc/link.c
@@ -528,7 +528,7 @@ bool tipc_link_create(struct net *net, char *if_name, int bearer_id,
 	snprintf(l->name, sizeof(l->name), "%s:%s-%s:unknown",
 		 self_str, if_name, peer_str);
 
-	strcpy(l->if_name, if_name);
+	strscpy(l->if_name, if_name, sizeof(l->if_name));
 	l->addr = peer;
 	l->peer_caps = peer_caps;
 	l->net = net;
@@ -599,7 +599,7 @@ bool tipc_link_bc_create(struct net *net, u32 ownnode, u32 peer, u8 *peer_id,
 		snprintf(l->name, sizeof(l->name), "%s:%s", tipc_bclink_name,
 			 peer_str);
 	} else {
-		strcpy(l->name, tipc_bclink_name);
+		strscpy(l->name, tipc_bclink_name, sizeof(l->name));
 	}
 	trace_tipc_link_reset(l, TIPC_DUMP_ALL, "bclink created!");
 	tipc_link_reset(l);
@@ -1923,7 +1923,7 @@ static void tipc_link_build_proto_msg(struct tipc_link *l, int mtyp, bool probe,
 			msg_set_dest_session(hdr, l->peer_session);
 		}
 		msg_set_max_pkt(hdr, l->advertised_mtu);
-		strcpy(data, l->if_name);
+		memcpy(data, l->if_name, TIPC_MAX_IF_NAME);
 		msg_set_size(hdr, INT_H_SIZE + TIPC_MAX_IF_NAME);
 		skb_trim(skb, INT_H_SIZE + TIPC_MAX_IF_NAME);
 	}
-- 
2.53.0




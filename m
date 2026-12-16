Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441894;
	b=wAn+iGIneaaa4VpVMpa6xqrW7ipMx0y+JERBiiDDCwyFfl7c96Fw6yh6AezeXe3WbQFU
	 lqdk7OPuFNXywNNmMrAvwMgRZFDuIJUsQQ3CwOOtj94LeIDzmxy+Wlq7wiNe5X6sId9lN
	 In5AYtAgUhm3nXzQ19MswV7FGaoC0Bg7oFEPLGiIGNY/ddr6wy56KdzybEFv+wClKDujU
	 7ghmkUfeipvwehNYQp9OauVCyEDTg1lyosa7rgHym9EeKCg0Y/dfqQV3efyu3AfFrLy9v
	 8/l0Pj70LztHcEjpZ2JDygAGMhFRrDb+WGkk1NiGL5lo5ehA5pNraImIUqLY+YjlHqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441894;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bakA7U5lmxe3LLF6FMoBxDUEfInoBuSj6KeWhiMvwEw=;
	b=3cDWTS8ajXuY9JrfNqJ+mrIc5oZdm4tYMioKRItQLABlrtv8OZxnZPj3emzQshBmujTh
	 Qgjrwed77Kfm5bcNQovnKWGSlNcnMMR7a1+1T+9WgCkDUleusdirZ7UIdCK8iQOR3GGBR
	 +mFpvMNSURyvbxrrU3iUbTpTMBNOl+wv7BqyXfNd4wV+CdVsfsC/1DUo83L+FYl4uw2YA
	 +8UuasPNDjAAhsLkEX7IPHSABUlLVSILW1RoRawFHclQCbSCDwKm5JotpnISeSohoouUJ
	 HuPP3fEeV1gonmdzVwOX9Wsj2byPdyN5gApNbVhc7Y/k5C/6OVLLqv0mmi5FKFyT2Eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zdOKDirN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AD39606A32C;
	Wed, 16 Dec 2026 17:24:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zdOKDirN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F4CA1F01565;
	Wed, 16 Dec 2026 17:24:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441894;
	bh=bakA7U5lmxe3LLF6FMoBxDUEfInoBuSj6KeWhiMvwEw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zdOKDirN5mmaUDKACbNqRPUr7n97kYwQQIl/9SDLTRSagGvlUzX5WxfS71WnneBx1
	 hny8s56a7fH0rarBDhsAHWI8RUL/13mp/VHc34GaLPwpAd+SylEk2zp1mdJOJVNdO7
	 uEUZRnh7jyYMkkw+bueDRff/8HRMluQxfxVARcjk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Nikolay Aleksandrov <razor@blackwall.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.12 586/747] bridge: mcast: Fix source list rollback on failure
Date: Wed, 16 Dec 2026 15:50:56 +0100
Message-ID: <20261216145321.456815272@linuxfoundation.org>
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

From: Ido Schimmel <idosch@nvidia.com>

commit da4a53461d46577545bfc6533a2f039e3f525b14 upstream.

When the bridge fails to add or replace an MDB entry with a source list,
br_mdb_add_group_srcs() rolls back the operation by looking up and
deleting the source entries of all the sources that were already
processed. This is wrong for two reasons.

First, with NLM_F_REPLACE, a source can appear more than once in the
source list. Its source entry is deleted when rolling back one
occurrence and the lookup fails for the other, triggering a
WARN_ON_ONCE() [1].

Second, when replacing an existing entry fails, sources from the new
source list that already existed before the replace are deleted together
with their (S, G) entries instead of being kept.

Fix by marking source entries that were created by the current operation
and only deleting them on failure.

[1]
WARNING: net/bridge/br_mdb.c:901 at br_mdb_add_group_srcs+0x310/0x440, CPU#10: repro/304
[...]
RIP: 0010:br_mdb_add_group_srcs (net/bridge/br_mdb.c:901 (discriminator 2) net/bridge/br_mdb.c:924 (discriminator 2))
[...]
Call Trace:
 <TASK>
 br_mdb_add_group_star_g (net/bridge/br_mdb.c:1021)
 br_mdb_add_group (net/bridge/br_mdb.c:1082)
 br_mdb_add (net/bridge/br_mdb.c:1097 net/bridge/br_mdb.c:1360)
 rtnl_mdb_add (net/core/rtnetlink.c:6925)
 rtnetlink_rcv_msg (net/core/rtnetlink.c:7178)
 [...]

Fixes: 61f2183512a7 ("bridge: mcast: Support replacement of MDB port group entries")
Cc: stable@vger.kernel.org
Reported-by: Kyuwon Cho <kyuwoncho18@gmail.com>
Closes: https://lore.kernel.org/netdev/179489219555.3099318.10297266282803881244@gmail.com/
Signed-off-by: Ido Schimmel <idosch@nvidia.com>
Acked-by: Nikolay Aleksandrov <razor@blackwall.org>
Link: https://patch.msgid.link/20261122072504.2623702-1-idosch@nvidia.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/bridge/br_mdb.c     |   29 ++++++++++++++---------------
 net/bridge/br_private.h |    1 +
 2 files changed, 15 insertions(+), 15 deletions(-)

--- a/net/bridge/br_mdb.c
+++ b/net/bridge/br_mdb.c
@@ -849,6 +849,7 @@ static int br_mdb_add_group_src(const st
 			NL_SET_ERR_MSG_MOD(extack, "Failed to add new source entry");
 			return -ENOSPC;
 		}
+		ent->flags |= BR_SGRP_F_NEW;
 	} else if (!(cfg->nlflags & NLM_F_REPLACE)) {
 		NL_SET_ERR_MSG_MOD(extack, "Source entry already exists");
 		return -EEXIST;
@@ -865,31 +866,24 @@ static int br_mdb_add_group_src(const st
 	if (err)
 		goto err_del_sg;
 
-	ent->flags = BR_SGRP_F_INSTALLED | BR_SGRP_F_USER_ADDED;
+	ent->flags = BR_SGRP_F_INSTALLED | BR_SGRP_F_USER_ADDED |
+		     (ent->flags & BR_SGRP_F_NEW);
 
 	return 0;
 
 err_del_sg:
-	__br_multicast_del_group_src(ent);
+	if (ent->flags & BR_SGRP_F_NEW)
+		__br_multicast_del_group_src(ent);
 	return err;
 }
 
-static void br_mdb_del_group_src(struct net_bridge_port_group *pg,
-				 struct br_mdb_src_entry *src)
-{
-	struct net_bridge_group_src *ent;
-
-	ent = br_multicast_find_group_src(pg, &src->addr);
-	if (WARN_ON_ONCE(!ent))
-		return;
-	br_multicast_del_group_src(ent, false);
-}
-
 static int br_mdb_add_group_srcs(const struct br_mdb_config *cfg,
 				 struct net_bridge_port_group *pg,
 				 struct net_bridge_mcast *brmctx,
 				 struct netlink_ext_ack *extack)
 {
+	struct net_bridge_group_src *ent;
+	struct hlist_node *tmp;
 	int i, err;
 
 	for (i = 0; i < cfg->num_src_entries; i++) {
@@ -899,11 +893,16 @@ static int br_mdb_add_group_srcs(const s
 			goto err_del_group_srcs;
 	}
 
+	hlist_for_each_entry(ent, &pg->src_list, node)
+		ent->flags &= ~BR_SGRP_F_NEW;
+
 	return 0;
 
 err_del_group_srcs:
-	for (i--; i >= 0; i--)
-		br_mdb_del_group_src(pg, &cfg->src_entries[i]);
+	hlist_for_each_entry_safe(ent, tmp, &pg->src_list, node) {
+		if (ent->flags & BR_SGRP_F_NEW)
+			br_multicast_del_group_src(ent, false);
+	}
 	return err;
 }
 
--- a/net/bridge/br_private.h
+++ b/net/bridge/br_private.h
@@ -323,6 +323,7 @@ struct net_bridge_fdb_flush_desc {
 #define BR_SGRP_F_SEND		BIT(1)
 #define BR_SGRP_F_INSTALLED	BIT(2)
 #define BR_SGRP_F_USER_ADDED	BIT(3)
+#define BR_SGRP_F_NEW		BIT(4)
 
 struct net_bridge_mcast_gc {
 	struct hlist_node		gc_node;



Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917631;
	b=FWywj7zAJi+eQaqoDngJnx10VjCYsW/f2c7lf/rcarLJdwghawwFZgIgqSpQObhEup1r
	 tfM0NueTy4pviEpZzxTOGjo6BlHMdr3b3d1dWmah+znbUCZfXsGRUMVa5N2mfNczYWcBF
	 EuwwhBuXmaEh09zlRH2xaEdCXVc5Po14D4TMDQFVs29R7dFGYzT6eP6vzBZZwAfF+aJk4
	 jAKO4oEcufGa5xOrc9ftFx/UnTfQmnT+jEiLEVCpMQUZwF6+2O5ealQv3cuf6FAg+1GKN
	 xqb5sjLBnuX6jt2uB2ZzuzedwX6d2IrrBI68vvaGfZLib7057n+tg+4tBU7I8BJnwAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917631;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zT6e8/1EKu7hAQwu9kDdZIk4wIk546k4WeawbEv/5mQ=;
	b=4/mII4KUWyIn/O85uv7scBnoKOjqHJSiq2nYeT+67m/t11jvWx4+EfwyZYcEZdsTQ3It
	 WvCAcU5UM+bWQoj6EYW5P//QYqTlvYAvWhhfEcG9BQjAhu9t3p6Vw/+qM/HA1LV3EXDV2
	 Odp/2QANDzTeZBq0bm2mF2CgWOAuuzBFOKGeF+M1m32FzQWBcpTEkITWZBzQr6IL+GTgN
	 bysziMaH4nPP53KlodOSGxCnhY2IRL6Y1RR0pkDaE9Rf9hLfWkSsfOyBsgJvr7qjZnIBb
	 8zqeWRWzbakEnsREgdx4yF6iAI2ATzOn55/8C22ilYLA8Ba+NWds3PPI9EnfFfXaRwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XFqlbvVc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32D23606A31A;
	Thu, 10 Dec 2026 15:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XFqlbvVc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 807631F00A07;
	Thu, 10 Dec 2026 15:47:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917631;
	bh=zT6e8/1EKu7hAQwu9kDdZIk4wIk546k4WeawbEv/5mQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XFqlbvVcPlF2IlpK8+3t16bdymaY+5DUNcw+JyV77/q6Es72saf57XZlNYwH06Hf2
	 YcTjgobIBBLt0i6B+vyiL0EkS3qlXpIvSFg/uzsUa26sT96QPaF0gWIiakAwoWXPAM
	 cYLe+t+h0ZCRh9vIOFWJexsBc+77+Xo2VbdePd7Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Gregory Price (Meta)" <gourry@gourry.net>,
	"Vlastimil Babka (SUSE)" <vbabka@kernel.org>,
	Zi Yan <ziy@nvidia.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 271/443] mm/mmzone: read each zoneref slot once when filtering by nodemask
Date: Thu, 10 Dec 2026 14:37:54 +0100
Message-ID: <20261210134027.318195989@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Gregory Price (Meta) <gourry@gourry.net>

[ Upstream commit e55119ab611a0e47595db7e1d2ac1e69f7a73ff0 ]

__next_zones_zonelist() tests a slot's zone for NULL, then reads the
slot again to look up the zone's node. Offlining a zone's last block
rebuilds the zonelists in place, so the second read can return the
terminator:

  CPU 0                             CPU 1
  __next_zones_zonelist(nodemask)
    zonelist_zone(slot 1) = NORMAL
                                    offline_pages()
                                      build_all_zonelists()
                                        [MOVABLE, NORMAL, NULL]
                                        -> [NORMAL, NULL]
    zref_in_nodemask(slot 1)
      zone_to_nid(NULL)

Current GCC and clang merge the two reads, but nothing requires it.
With mm/mmzone.o built with -fno-inline -fno-ipa-sra, holding a
nodemask allocation between the reads while the node's last movable
block goes offline oopses every time:

  BUG: kernel NULL pointer dereference, address: 0000000000000060
  RIP: 0010:zone_to_nid+0x0/0x10
  Call Trace:
   zref_in_nodemask+0x9/0x20
   __next_zones_zonelist+0x23/0x70
   prepare_alloc_pages.constprop.0+0x16c/0x190
   __alloc_frozen_pages_noprof+0xaf/0x330

Read the slot once and test that zone. A NULL zone still ends the walk.
To achieve that, rename zref_in_nodemask() to zone_in_nodemask() and
pass a zone instead of zoneref pointer.

Fixes: 11cd8638c37f ("mm, page_alloc: remove stop_machine from build_all_zonelists")
Cc: stable@vger.kernel.org
Signed-off-by: Gregory Price (Meta) <gourry@gourry.net>
Reviewed-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
Link: https://patch.msgid.link/20261101021340.2251928-8-gourry@gourry.net
Reviewed-by: Zi Yan <ziy@nvidia.com>
Signed-off-by: Vlastimil Babka (SUSE) <vbabka@kernel.org>
[ sashal: Dropped const from the zone and nodes parameters of the renamed zone_in_nodemask() helper, because this tree's zone_to_nid() and __next_zones_zonelist() take non-const pointers. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/mmzone.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/mm/mmzone.c b/mm/mmzone.c
index 9e268ee0a34db..34a1d89486752 100644
--- a/mm/mmzone.c
+++ b/mm/mmzone.c
@@ -43,12 +43,13 @@ struct zone *next_zone(struct zone *zone)
 	return zone;
 }
 
-static inline int zref_in_nodemask(struct zoneref *zref, nodemask_t *nodes)
+/* A NULL zone terminates the zonelist, so it ends the search. */
+static inline bool zone_in_nodemask(struct zone *zone, nodemask_t *nodes)
 {
 #ifdef CONFIG_NUMA
-	return node_isset(zonelist_node_idx(zref), *nodes);
+	return !zone || node_isset(zone_to_nid(zone), *nodes);
 #else
-	return 1;
+	return true;
 #endif /* CONFIG_NUMA */
 }
 
@@ -66,7 +67,7 @@ struct zoneref *__next_zones_zonelist(struct zoneref *z,
 			z++;
 	else
 		while (zonelist_zone_idx(z) > highest_zoneidx ||
-				(zonelist_zone(z) && !zref_in_nodemask(z, nodes)))
+		       !zone_in_nodemask(zonelist_zone(z), nodes))
 			z++;
 
 	return z;
-- 
2.53.0




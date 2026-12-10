Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916938;
	b=30+OOGotOpfj/pGbRNoFEXsxNrgqP36PuveIdg5qxgcfMia7y6AmSgElZhfmRAg2TlH2
	 8U5ZsD9iU6RE/ZyJjkjYNwkPGL+OAPHDRUlR7T4WnKnubtjLAbyzzNpEaRKFd0CQyRtOU
	 kU7GWGpYa13/Oxvr61/tfXORmEpvhoSWu/x6bwkt0ERoUJz0LM8nvdUdtbr4hZQz7zWpu
	 RCOKuh8KbKL6xYGxSaW4l6Uhg0WUjQ6e1U6Lr5F+Qy5PAcWRTq9uS7RhmvL0P8cOlMkc1
	 8gdj+AKNx7N2grPBIIx2HztdnXqY7KqjOgBeIzZLfYdK+HQufpbIrYLzRmEF2tztzWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916938;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TpAdlZJDAVTRv4Lriy88K4eNttxUhFmIQdDpLqFRHEU=;
	b=Gcf1+YK1MQ384VaGBagNZ7Kbv2aZCdCZmFbwV4TvgVq6qP3H9HGwJH9tSsXjOPm88vHP
	 ATH5W6O9fXinRT3sPfB7ENBxOQIYHIO5j5Ym725/BCk0GlC0u4M4JVa1dWyjt5vQ6IGEP
	 y8+2pzsNNZirFUidTgxlbhOmRvt5//NVznSwWnYEakc5vvaJZuMnY/WK31vuJty4xovfQ
	 WQidcC2U45IhfLD8q0WYEg9qjDLzaqPcjWUxWpPxNWJzT4iLbtQGzwaq8Hb4Ig0jSKOnv
	 u8V4n37Ok6MIYozkDf4mduBKlRH4EJcz+p7PcDxIAIidsuMFPvM2olYoMmI85R8ZiIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SpU0JMJi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACA32606A327;
	Thu, 10 Dec 2026 15:35:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SpU0JMJi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0EDE41F0092B;
	Thu, 10 Dec 2026 15:35:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916938;
	bh=TpAdlZJDAVTRv4Lriy88K4eNttxUhFmIQdDpLqFRHEU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SpU0JMJinESaPDm4pVzLd6IiOFYRmhQcE1usj+rshOMydDDrew3Rwcvqg86sEpbH7
	 Rue0BQkQ0PjD9S0tV8dD35wdiG3Er22YhP2pUz2gjpRa9dC1pzagslfzgkTr3LZ/+W
	 umk55Wa05fA7ZQujYnXP7ilxy0K41qiPpejV1S5c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jan Glauber <jglauber@digitalocean.com>,
	Baolin Wang <baolin.wang@linux.alibaba.com>,
	"Huang, Ying" <ying.huang@intel.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 052/443] mm: fix shmem THP counters on migration
Date: Thu, 10 Dec 2026 14:34:15 +0100
Message-ID: <20261210134021.276940607@linuxfoundation.org>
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

From: Jan Glauber <jglauber@digitalocean.com>

[ Upstream commit 0b52c420350e8f9873ba62768cd8246827184408 ]

The per node numa_stat values for shmem don't change on page migration for
THP:

  grep shmem /sys/fs/cgroup/machine.slice/.../memory.numa_stat:

    shmem N0=1092616192 N1=10485760
    shmem_thp N0=1092616192 N1=10485760

  migratepages 9181 0 1:

    shmem N0=0 N1=1103101952
    shmem_thp N0=1092616192 N1=10485760

Fix that by updating shmem_thp counters likewise to shmem counters on page
migration.

[jglauber@digitalocean.com: use folio_test_pmd_mappable instead of folio_test_transhuge]
  Link: https://lkml.kernel.org/r/20230622094720.510540-1-jglauber@digitalocean.com
Link: https://lkml.kernel.org/r/20230619103351.234837-1-jglauber@digitalocean.com
Signed-off-by: Jan Glauber <jglauber@digitalocean.com>
Reviewed-by: Baolin Wang <baolin.wang@linux.alibaba.com>
Cc: "Huang, Ying" <ying.huang@intel.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Stable-dep-of: a2108a958143 ("mm/migrate: move NR_FILE_THPS on cross-node migration")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/migrate.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/mm/migrate.c b/mm/migrate.c
index 0f3af8eb6356c..2ba17adb14134 100644
--- a/mm/migrate.c
+++ b/mm/migrate.c
@@ -480,6 +480,11 @@ int folio_migrate_mapping(struct address_space *mapping,
 		if (folio_test_swapbacked(folio) && !folio_test_swapcache(folio)) {
 			__mod_lruvec_state(old_lruvec, NR_SHMEM, -nr);
 			__mod_lruvec_state(new_lruvec, NR_SHMEM, nr);
+
+			if (folio_test_pmd_mappable(folio)) {
+				__mod_lruvec_state(old_lruvec, NR_SHMEM_THPS, -nr);
+				__mod_lruvec_state(new_lruvec, NR_SHMEM_THPS, nr);
+			}
 		}
 #ifdef CONFIG_SWAP
 		if (folio_test_swapcache(folio)) {
-- 
2.53.0




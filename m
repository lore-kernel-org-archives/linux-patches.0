Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433493;
	b=a07F4rBDpaBUVQOcgIxUSVCSWE6vYBn9OFHoBjDXQiX7+4+/AMaWATHmtZE0jHQ0KX3u
	 uT7tKd4FdZQy9xKcGDYpMmKCwh8hyhprgpj6qTu87pXl4PGjEoY3JSvwfCBbFP1Ss/FAk
	 tSubSaaqNkDP8qgbI1wqx41r4Xz+Mn3dJsuClY257EcrQARRnzefA3MHAjO+5FFjUV2ea
	 TfSX7o+UQXDABv7+wleTLwEGArniRPvC/BtpB9qyFO7fMbVtL/wW42jZiKgPXrOydnuUr
	 BYM44kXnlFm0+lBLdSQe2u44jecpOz6QZWkUeckinxzqqYks0jDBXerS6C1pTTIkxCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433493;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0SIWciqZ/qElofhuU7hB36KukghirTYG2pq8GOba5fk=;
	b=Zs/7MVgjtE0oL+Hpfw08AOYlT4cQ1fhAz+skbnLJzJEJI7DouIN9LE5qeT0kGpuECxtp
	 aPl5PIVa1lOQIQb07AUSF0UL+voDYtymYqg5uhQg5shhrw8zxmxubKZg0jAN0q++uu2YZ
	 JY80sHNmE84WEoc3dJ1nnPFO+nEzXmg1BjRuBpzRLjZwqFRjMJrAgLedPivd6HzpXOJIW
	 SrWkj1PHNJEYw2jha9vNoQ8Fj6xbmKV8iPgJfEppZiYTpAomMLN0SguLW3oAPKi57ZfZf
	 G73EH7sNayKuBlBKamKkTubm+lIBplnA8UPDxYctI4V/7gkXtYoRR5RS91xcmFi/Xig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=molYyW5c;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8876606A31D;
	Wed, 16 Dec 2026 15:04:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=molYyW5c
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 174181F00936;
	Wed, 16 Dec 2026 15:04:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433493;
	bh=0SIWciqZ/qElofhuU7hB36KukghirTYG2pq8GOba5fk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=molYyW5cOBQA5k967prUPsMgRQ/F2Be6uHDrfhSs/1XeQQyeq/FzuT3uMycWh5mlD
	 wp4nx74IQt1711zCJC7iaMkugDzImWbyk1DT09R8NEu6hULdxV3fpP8bpbnZ6/6E9g
	 X9HpvPSr824sHB5OsXJxuoD2QhzEt89OmXYEG+1E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrew Stellman <astellman@stellman-greene.com>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0224/1124] nvmet: accept ANA group ID NVMET_MAX_ANAGRPS in configfs
Date: Wed, 16 Dec 2026 15:39:25 +0100
Message-ID: <20261216145348.116731078@linuxfoundation.org>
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

From: Andrew Stellman <astellman@stellman-greene.com>

[ Upstream commit f3c20e42ff5628b93ed0084154cf62082a2157b2 ]

nvmet_ns_ana_grpid_store() accepts an ANA group ID in the range
1..NVMET_MAX_ANAGRPS, and nvmet_ana_groups_make_group() accepts
2..NVMET_MAX_ANAGRPS (group 1 is the default group).  Both then pass the
ID through array_index_nospec() with NVMET_MAX_ANAGRPS as the size.
That helper treats the size as an exclusive upper bound, so the maximum
valid ID, 128, is rewritten to 0.

nvmet_ana_group_enabled[] is NVMET_MAX_ANAGRPS + 1 entries wide, so
index 128 is a valid slot, and the controller advertises ANAGRPMAX =
NVMET_MAX_ANAGRPS.  NVMe Base Specification 2.4, section 8.1.1
(Asymmetric Namespace Access Reporting), "ANA Groups", defines a valid
ANA Group Identifier as "a non-zero value that is less than or equal to
ANAGRPMAX".

There are two visible effects.  Writing 128 to a namespace's ana_grpid
succeeds but the namespace lands in the reserved group 0, which Identify
Namespace then reports.  Creating and removing ports/N/ana_groups/128
increments slot 0 on create but decrements slot 128 on release, leaving
nvmet_ana_group_enabled[128] at 0xffffffff, so every subsequent ANA log
page reports a group 128 with no namespaces in the Inaccessible state.

Use NVMET_MAX_ANAGRPS + 1 as the array_index_nospec() bound at both
sites, matching the array's actual size.  A namespace assigned to group
128 now follows the same path as any other group: its ANA state is
Inaccessible until ports/N/ana_groups/128 is created and configured,
where before it was placed in group 0, whose ana_state entry is never
set.  That entry stays 0, which isn't a valid ANA state, so
nvmet_check_ana_state() let I/O through.

Fixes: 20dc66f2d76b ("nvme: prevent potential spectre v1 gadget")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/nvme/target/configfs.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/nvme/target/configfs.c b/drivers/nvme/target/configfs.c
index 8c94f675cb00a..bed1531a10d36 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -710,7 +710,7 @@ static ssize_t nvmet_ns_ana_grpid_store(struct config_item *item,
 
 	down_write(&nvmet_ana_sem);
 	oldgrpid = ns->anagrpid;
-	newgrpid = array_index_nospec(newgrpid, NVMET_MAX_ANAGRPS);
+	newgrpid = array_index_nospec(newgrpid, NVMET_MAX_ANAGRPS + 1);
 	nvmet_ana_group_enabled[newgrpid]++;
 	ns->anagrpid = newgrpid;
 	nvmet_ana_group_enabled[oldgrpid]--;
@@ -2056,7 +2056,7 @@ static struct config_group *nvmet_ana_groups_make_group(
 	grp->grpid = grpid;
 
 	down_write(&nvmet_ana_sem);
-	grpid = array_index_nospec(grpid, NVMET_MAX_ANAGRPS);
+	grpid = array_index_nospec(grpid, NVMET_MAX_ANAGRPS + 1);
 	nvmet_ana_group_enabled[grpid]++;
 	up_write(&nvmet_ana_sem);
 
-- 
2.53.0




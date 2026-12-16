Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444606;
	b=rf10X4XZiGDpbpK/BcnGvhm1f5ar2xcn6GsumCGFzdqt0tpq6H7/CQjziqobuRjuBJBa
	 MTAIX51TlCQJBwziUe/s02TYjDY4IKfx7oUA8ZQ8nj62Mse4egalvEUkTChQmX70VeENC
	 hkGVh2XeP9mi5nQAPglJRXQp2sbqnI2BUw4cNBC0FkpErKpPoiu0SP93HqcYSydt2hqfD
	 t8zq61l+HID+qnfQAruCDUYrVsODBVJuQWrSm3eNiqeaw6Y1nlM+qAAuWlM4zobBpoAun
	 ZrVFj6+0V9V15fNYfVXf/GmUYeFmZPrjk0lCTOkhrvDcSWhS3L1KMZznHvemgEBy9Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444606;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zTaG6ZKDzQi1iePqFfefaFZYtQ419nMNlScZdVPBfg0=;
	b=osWQ0UyHj8YeVZlM3fiKqStS+Six88pZ9sWGyLWJ/EZvAPFR0bJtvl2I6fENQJscm5lx
	 Tl4RTo30m0fCX5srF0Q3CBX1JOJy/7YDhCSbHgc5Uk2Y8F6tGBNOOBz0Gdryh15T39GQn
	 Je9rbcZfBMDJZ1lGXTU1pTz7s6LzvnqZQyv3WxKLT1POSsvUQYWQKEUUBcLr6zmYWnOWc
	 SwXxVeSWptqHmjjMmCzxWL5PWrTFM8EqvEyicLP4Iz85ZR6/PNYhFBxDMbdVGSOc8/2NJ
	 aRtsQV0rz+muW991j889Y4lF+VTHEQKi1crptFqZ6+o0WTZ/Dy5T8xmsAQibTPkplEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="IQZ4i/00";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFBF8606A32F;
	Wed, 16 Dec 2026 18:10:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IQZ4i/00
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3063E1F01562;
	Wed, 16 Dec 2026 18:10:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444606;
	bh=zTaG6ZKDzQi1iePqFfefaFZYtQ419nMNlScZdVPBfg0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IQZ4i/00LOQfbbvVSkReOGayVeOxIhClsOtGc3PR8tZPhQIjep2ChWXq5k2CFsMd3
	 VGEV3Axhl2dnri3m30dqv2ZJTQf+mMKt7HW9lqIkpF5l267w2QDioa2IjNOEm5D4ok
	 y+Mwn1s/xq9Qwq2t1tLTQzAGpx3taOsJ4jQ/Kz3Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrew Stellman <astellman@stellman-greene.com>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 169/540] nvmet: accept ANA group ID NVMET_MAX_ANAGRPS in configfs
Date: Wed, 16 Dec 2026 15:47:06 +0100
Message-ID: <20261216145250.815556595@linuxfoundation.org>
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
index 22d7192321a8f..d314e636eb78d 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -593,7 +593,7 @@ static ssize_t nvmet_ns_ana_grpid_store(struct config_item *item,
 
 	down_write(&nvmet_ana_sem);
 	oldgrpid = ns->anagrpid;
-	newgrpid = array_index_nospec(newgrpid, NVMET_MAX_ANAGRPS);
+	newgrpid = array_index_nospec(newgrpid, NVMET_MAX_ANAGRPS + 1);
 	nvmet_ana_group_enabled[newgrpid]++;
 	ns->anagrpid = newgrpid;
 	nvmet_ana_group_enabled[oldgrpid]--;
@@ -1695,7 +1695,7 @@ static struct config_group *nvmet_ana_groups_make_group(
 	grp->grpid = grpid;
 
 	down_write(&nvmet_ana_sem);
-	grpid = array_index_nospec(grpid, NVMET_MAX_ANAGRPS);
+	grpid = array_index_nospec(grpid, NVMET_MAX_ANAGRPS + 1);
 	nvmet_ana_group_enabled[grpid]++;
 	up_write(&nvmet_ana_sem);
 
-- 
2.53.0




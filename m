Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442849;
	b=o4j3l+T29ypg3F240aT+EydbBuS6BscqRU+F6xFA4zXL1CGmShdCVhSMmQuVRVpYQPGp
	 zjnQ46hAmvIu5bSer82GvCZoK0Xs3M6p+0kUfE4+Y49JOXO/RZXrCzclM9mKGbL6Kl/FI
	 f3gy6QWh+wkbEqsT9TM3XlIlN/jWJ+godDBicTA486ZJdcqmaOXifAT+s7CeVB6AQt2m6
	 ULJ28YSLhM2nkbsT2puJ/7F3K7EgheFeVLow4nDCZau6ZT3ExqSq1NUnP7jpmmwqrJCI9
	 v6VoTRnqneVrHpMDY923A3nOzcdZdyBt8c3JA4x0DVW172nAXuQlB5EiCaQdwKSa8tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442849;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kslGToqRGqcfnPf3RCZcN1xj8WRul2+EbtrWIt/L2Zg=;
	b=5IDrmnunE8i9EMJqjyACwikUflfeGFFpT6NEIYmKwhPMiYN2Hdz45BAywAuQKdV82qdh
	 HzfwrDpXTQ4m6pjpdj8VebT3WCCpo619nsp+Ei81q3KLY29OvQ9igY1yBIiBOI9qF/mXO
	 sSHog4MDDRbSiVeDg4wZNFqrrM3/xVKBe4dqPbWYPuAFOc+uzbSlwSr2GInmo8wTpTf0J
	 +aUm5Gw+q0MfGBdyTDgjBI1+66KPw9ANaAH6u5m3LUPJxXB8/oSvZUg6joHDvGyCg9rLs
	 aqr8Vn8wtyYTd36mMCouOSe5luhz6I3atcDiT+fPJWtCUCbX9hLU2Ijc2lo6pAkX4hQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fTGAUJjR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16188606A32F;
	Wed, 16 Dec 2026 17:40:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fTGAUJjR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A7171F0156E;
	Wed, 16 Dec 2026 17:40:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442848;
	bh=kslGToqRGqcfnPf3RCZcN1xj8WRul2+EbtrWIt/L2Zg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fTGAUJjR9mCItMWyWm3P3nHsB16hiV3Plc4W+WI5C+WIpxOc54w0YaXnu+CvJWsKX
	 /9YkXKXWSA3dd1mnel1AkponRJzK8mJQIsI2+0dqkzuNXsL01Xir5tIBLL0u+rC6vd
	 9JSt82LVuf1gw9V7Qh/0N0+Gb/oXIXRaUhNZ0S/Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrew Stellman <astellman@stellman-greene.com>,
	Keith Busch <kbusch@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 182/631] nvmet: accept ANA group ID NVMET_MAX_ANAGRPS in configfs
Date: Wed, 16 Dec 2026 15:45:58 +0100
Message-ID: <20261216145258.987653226@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index cf7f788f27f46..ddf28f260b801 100644
--- a/drivers/nvme/target/configfs.c
+++ b/drivers/nvme/target/configfs.c
@@ -594,7 +594,7 @@ static ssize_t nvmet_ns_ana_grpid_store(struct config_item *item,
 
 	down_write(&nvmet_ana_sem);
 	oldgrpid = ns->anagrpid;
-	newgrpid = array_index_nospec(newgrpid, NVMET_MAX_ANAGRPS);
+	newgrpid = array_index_nospec(newgrpid, NVMET_MAX_ANAGRPS + 1);
 	nvmet_ana_group_enabled[newgrpid]++;
 	ns->anagrpid = newgrpid;
 	nvmet_ana_group_enabled[oldgrpid]--;
@@ -1808,7 +1808,7 @@ static struct config_group *nvmet_ana_groups_make_group(
 	grp->grpid = grpid;
 
 	down_write(&nvmet_ana_sem);
-	grpid = array_index_nospec(grpid, NVMET_MAX_ANAGRPS);
+	grpid = array_index_nospec(grpid, NVMET_MAX_ANAGRPS + 1);
 	nvmet_ana_group_enabled[grpid]++;
 	up_write(&nvmet_ana_sem);
 
-- 
2.53.0




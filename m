Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912370;
	b=1j0Jysvs2I3wJkzPQPqNXSPQ713VYvfTQfbKcgcJJPDXBVF1cAgPMIL0D8EoJVOO3JLx
	 0rpWP6KV3VtkQ5JNqNzwnlLsVFPg63gv1tqIkMgiGOPaptnvkGHOWIAXyzYppKZq76qpz
	 KtHy5ZNHjR+kFWGk8s0KSrvLxklcl6CFM8eKJHfO407VLqb/vAGCN8Mbj7vxe6SNU6BWW
	 yvGg4DvSNwKDcrZxa16c+kAeN9CXhRCq4FDMSwVDEXHFgtb1EX5iqJCMYpsJ5JX12YNvQ
	 7isCzhgauwkwLhh9beCBgChhNUv4THFk0+ODQGTtqqCaDMR2DZPpfSRTpEBQTiMuI3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912370;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E89zBiE87Fu3wTK3fK/E3AuRQtdgaGQHnJA9IU5b5Wg=;
	b=NszX3HBNt7PprWDGkwaXlJpnLs3kk+7oZeH3ZESdtZfSzY1qjVaIvbehr3nhKcUdHBw4
	 vQ3Wu4BECPmHUTmAFHrzSoO/f71u9snw3PEQGh7qjS8A7kL+mg8ZVNfhuiRRSenmnpWbH
	 Jq/Uww1lZveQQ6qzqqiqgUgSCPhnPeKOhmQerrv3U+hrXelFhkSqAMTWlxRDXh40r/imv
	 sfjQW3Jrb0wd9eU8SLijIXtCPDvn8fw1xqnwexCm35K/BtkO0jm4j3xCTP0w2jmZGW4Tb
	 o0GI0DORFKkfBUYSgoX4zsCkMQQnLL5IqHqkYIEe3i+oVXq61kqWMVZbzNl2UaRNqwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pz6GXNT7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8AF3D606A31D;
	Thu, 10 Dec 2026 14:19:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pz6GXNT7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D22DA1F00A04;
	Thu, 10 Dec 2026 14:19:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912370;
	bh=E89zBiE87Fu3wTK3fK/E3AuRQtdgaGQHnJA9IU5b5Wg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pz6GXNT7sw53U8BqE5/a8Mh8RkAVLYe/WQwo60k9TEsn9ms/r3pIB1zP4QUJPB+XH
	 EUZ3vuSDxxb3Ks7CjcxU5SRWdsTURkB8nlW2VPSg8bTGOdHpWjzNwfNT7Yi1A/cIIU
	 luJf76296TkXkyvpP/3xVgzjG3Xn8QeVhbnxUZVQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Martin Hodo <martin.hodo@intel.com>,
	Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>,
	Jesus Narvaez <jesus.narvaez@intel.com>,
	Matthew Brost <matthew.brost@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 290/588] drm/xe/guc: Reject a duplicate deregister-done G2H
Date: Thu, 10 Dec 2026 14:36:02 +0100
Message-ID: <20261210134039.512533142@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>

[ Upstream commit a8b342430e3529cb1773be45115a708213430517 ]

The registered bit is cleared by the first deregister-done, but the
guc_id is only freed once the deferred destroy work has run, so there is
a small window of time where a duplicate deregister can go through
before the guc id is freed. Add an additional check to block a duplicate
deregister.

Discovered using AI-assisted static analysis confirmed by Intel Product
Security.

Reported-by: Martin Hodo <martin.hodo@intel.com>
Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
Signed-off-by: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
Reviewed-by: Jesus Narvaez <jesus.narvaez@intel.com>
Link: https://patch.msgid.link/20260908231854.1218934-5-umesh.nerlige.ramappa@intel.com
(cherry picked from commit aa3a67aa98495200ef8ad5e765907954c7673f77)
Signed-off-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/xe/xe_guc_submit.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
index cd0e160ac5b07..2072d77ad75e5 100644
--- a/drivers/gpu/drm/xe/xe_guc_submit.c
+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
@@ -2280,8 +2280,15 @@ int xe_guc_deregister_done_handler(struct xe_guc *guc, u32 *msg, u32 len)
 	if (unlikely(!q))
 		return -EPROTO;
 
-	if (!exec_queue_destroyed(q) || exec_queue_pending_disable(q) ||
-	    exec_queue_pending_enable(q) || exec_queue_enabled(q)) {
+	/*
+	 * The registered bit is cleared by the first deregister-done, but the
+	 * guc_id is only freed once the deferred destroy work has run, so the
+	 * lookup above still resolves in between. Checking it here makes a
+	 * duplicate notification an error rather than a second destroy.
+	 */
+	if (!exec_queue_registered(q) || !exec_queue_destroyed(q) ||
+	    exec_queue_pending_disable(q) || exec_queue_pending_enable(q) ||
+	    exec_queue_enabled(q)) {
 		xe_gt_err(guc_to_gt(guc),
 			  "DEREGISTER_DONE: Unexpected engine state 0x%04x, guc_id=%d",
 			  atomic_read(&q->guc->state), q->guc->id);
-- 
2.53.0




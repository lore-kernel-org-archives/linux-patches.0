Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435287;
	b=u9LgypDymbc/OOJvRz4Yg93t7EEkemXAe4EpMaqlnrZTecew/23igZBaNv3cuzwKv0p2
	 1XrOL9CAO5RtPlLw+4GZ35fOs4+fDO1ZzxxATfY6xjggVQUxwnLnmJlkimNWmjYzd+lAQ
	 AAH/hJqPLTAH8qYKNE97agfmhuFUTJEU5GH99bAnG0esEEZAte9dwYB/2kx4iInNZf1wh
	 8HrRI2VBv1foH5yejJWTwEyBCOg19Pqm3mYgBNIPqexbI0ys0ikfTTkdSpiIkaIvkE48B
	 0kQjVryJEDRGRYNCmHbl1ehcfYwWjqkv29mOoVqdaxdsHsyQKQL34BuibJv7l46Yzdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435287;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9mZY55N/DXX165FXIkna3JZs4HygnPWUqiQA7S62OpU=;
	b=q7NbrEZ2b4IeiOSndY9CwFdRymlDr8ShuMQnV+K8Hx26SiAfOYOuO3+W59HzCGEqzNd0
	 iWSuhE9rVjaI+BUjsM/iTd2rcg0wu6yLKwQXpYMxTpTfAPFoymN6wKRbhzvFC9yXTf5Nk
	 sEA46vYxx9BaX4fihbngdHFT/YPImtmr0/mOQ2rJ3ROxMpvObYjrZHm54ohoOJDflFVTu
	 lO79tTaeljBZqwE+zo89q9GNiUR/zaEU2EmLLQ3VoKxUIvUJO8xZfmx8T3vYRxLhHytzh
	 nR8Teb4ZDbtsT9labVYeESvIcqwEw8lHnmuoXkAKGiHHqYwscGIj4lVARSF7em6LwSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WJt35QWb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEDA6606A31D;
	Wed, 16 Dec 2026 15:34:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WJt35QWb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 275591F01562;
	Wed, 16 Dec 2026 15:34:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435287;
	bh=9mZY55N/DXX165FXIkna3JZs4HygnPWUqiQA7S62OpU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WJt35QWbwPILZPWYSPIUUJq9sAvzrb6xPw9bnOAVaFA4jaP6puE1odRhpjEZIeP1Q
	 olU+0AtsAJIroTWcxGnG2CxP1JQGsiyUvTkUDHTKlOSesPaGNZOpwWcmau0X8odTkp
	 ftE+4McFSTHuKkURDpl9NHXauuNGWQdO/RoxCQTg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Felix Kuehling <felix.kuehling@amd.com>,
	Zhu Lingshan <lingshan.zhu@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 0645/1124] drm/amdkfd: Fix context ID cleanup after failures
Date: Wed, 16 Dec 2026 15:46:26 +0100
Message-ID: <20261216145358.807005068@linuxfoundation.org>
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

From: Felix Kuehling <felix.kuehling@amd.com>

commit 85071c568b1630dc1fe78e35a051c587c45eca4d upstream.

If secondary context ID allocation fails, the context ID remains 0. Make
that distinguishable from a valid context ID to avoid double-freeing
context IDs.

Fixes: fac682a1d1af ("amdkfd: identify a secondary kfd process by its id")
Signed-off-by: Felix Kuehling <felix.kuehling@amd.com>
Reviewed-by: Zhu Lingshan <lingshan.zhu@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 36df098242e1350fd342b9066a78bd70971a3f4d)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdkfd/kfd_priv.h    |    2 +-
 drivers/gpu/drm/amd/amdkfd/kfd_process.c |    4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

--- a/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_priv.h
@@ -1079,7 +1079,7 @@ struct kfd_process {
 
 #define KFD_PROCESS_TABLE_SIZE 8 /* bits: 256 entries */
 #define KFD_CONTEXT_ID_PRIMARY	0xFFFF
-#define KFD_CONTEXT_ID_MIN 0
+#define KFD_CONTEXT_ID_MIN 1
 
 extern DECLARE_HASHTABLE(kfd_processes_table, KFD_PROCESS_TABLE_SIZE);
 extern struct srcu_struct kfd_processes_srcu;
--- a/drivers/gpu/drm/amd/amdkfd/kfd_process.c
+++ b/drivers/gpu/drm/amd/amdkfd/kfd_process.c
@@ -948,7 +948,8 @@ static void kfd_process_free_id(struct k
 {
 	struct kfd_process *primary_process;
 
-	if (process->context_id == KFD_CONTEXT_ID_PRIMARY)
+	if (process->context_id == KFD_CONTEXT_ID_PRIMARY ||
+	    process->context_id < KFD_CONTEXT_ID_MIN)
 		return;
 
 	primary_process = kfd_lookup_process_by_mm(process->lead_thread->mm);
@@ -1745,7 +1746,6 @@ struct kfd_process *create_process(const
 	return process;
 
 err_alloc_id:
-	kfd_process_free_id(process);
 err_register_notifier:
 	hash_del_rcu(&process->kfd_processes);
 	svm_range_list_fini(process);



Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438433;
	b=D0+/5KAP2Vtr4kE8HTmuSN2SKWEccxpUNHSKAfU/RLNFlOL5QR5Jz9jVUqu7atmwGUSH
	 1XrCQbewrgK1uEnIAYAlXrB3O6zhXyb1bzv+mG1aPraP7+ZiyxENmQaGFDMzUwOuyzWDu
	 4TMIMuhnQjwZb74fEWDyYRaMl0GCsEeygLD5SO9HQ9G36xB/X40J0SoQ7Z62VWuUda25L
	 QEfnNlSiQgqCrNyVENZjJrBR9D++l24eBSVZEQBvEIxg+3JgErEqS+GWqBhMwjTSdbyCA
	 uYzfWhqm0K2gn5X10yAY+XuqVx3UiuPfBOms9Ig2h5+n4xM6vjvGSLjGBMj0RAyZeqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438433;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nAz+C8nf49YiJUZ6P4OE/OP6e1duuaNBTJpk43Cm9Z4=;
	b=2JMYlCxrUxrs/ELCu7xmQcuP7YWQ1FugIun07oZUNHJHtSPbj2/f36B9V3xezSsSiQjC
	 n6KmGwcuq72x0ysXgzrW2aXdviMiMrfQF8pzPgajY56+FpVmWPJ0HaNBq0o2RiwZfyiIQ
	 WK/O1i1oFgS6MkFAOTIbev3T85Vcbws9uHBpp3qhNqt8YsBVJFCOKXvTgOAkKRmf+rfK8
	 VplxuLdZpZkH1DPUDeM/I4TkQaoawrY8eUVpiwkcL7ixwvREJorpchQM3FAo50hcWkHe7
	 hNL2cLuiayf17IXgk7pXN+So/ZNlZhSXocagIr5mCL4MoYSxXk9HZnPKckuHwprPLaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="ow/yAjqK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57FBA606A32F;
	Wed, 16 Dec 2026 16:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ow/yAjqK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9741C1F00936;
	Wed, 16 Dec 2026 16:27:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438433;
	bh=nAz+C8nf49YiJUZ6P4OE/OP6e1duuaNBTJpk43Cm9Z4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ow/yAjqKtapy6Ha/lhhZGB2jY07SNuUUUX2YIe2lg/7tm60QopJGZ3Zc+I0mpiHoT
	 kqOF/z+QjPFRKSKInxdjnMLAIqEqIyjz4YSfB+qBETi3LQ2y9mTeo1rxRu0lCV0hT4
	 qEGpb7dVOQimjscWzYsvMP5KL3NjvsuIaxJiSVvY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Mike Rapoport (Microsoft)" <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Jiri Kosina <jikos@kernel.org>,
	Luis Chamberalin <mcgrof@kernel.org>,
	"Uladzislau Rezki (Sony)" <urezki@gmail.com>,
	Gyokhan Kochmarla <gyokhan@amazon.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 340/986] mm/execmem: handle potential allocation errors in the maple tree
Date: Wed, 16 Dec 2026 15:43:19 +0100
Message-ID: <20261216145337.444583615@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Mike Rapoport (Microsoft) <rppt@kernel.org>

commit d80773cedde2eb66e5702d383b5eff0190e7693d upstream.

execmem_cache_clean() and execmem_cache_alloc_locked() ignore potential
allocation failures in mas_store_gfp().

While in practice they are unlikely to happen, it's better to handle those
errors and ensure the integrity of the ROX cache.

Preallocate the maple tree nodes for the stores that must not fail and
order the maple tree updates so that there won't be any failures once a
tree has been modified.

Link: https://lore.kernel.org/20260903-execmem-rox-cache-pmd-v1-v1-2-11beb2a3d249@kernel.org
Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Assisted-by: copilot:claude-opus-5
Cc: Benjamin Tissoires <bentiss@kernel.org>
Cc: Jiri Kosina <jikos@kernel.org>
Cc: Luis Chamberalin <mcgrof@kernel.org>
Cc: "Uladzislau Rezki (Sony)" <urezki@gmail.com>
[ 6.18: 6.18.y still restores the direct map with execmem_set_direct_map_valid()
  in execmem_cache_clean() because 4c4b2ed5b783 ("mm/execmem: use
  VM_FLUSH_RESET_PERMS for ROX cache allocations") is absent. Keep that call
  and move it after the new mas_preallocate() check, so a preallocation
  failure leaves the chunk in the cache unchanged. ]
Signed-off-by: Gyokhan Kochmarla <gyokhan@amazon.de>
Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/execmem.c | 32 ++++++++++++++++++++++----------
 1 file changed, 22 insertions(+), 10 deletions(-)

diff --git a/mm/execmem.c b/mm/execmem.c
index 9560441e57ab1..cce6a2ac66b46 100644
--- a/mm/execmem.c
+++ b/mm/execmem.c
@@ -172,8 +172,16 @@ static void execmem_cache_clean(struct work_struct *work)
 		    IS_ALIGNED(mas.index, PMD_SIZE)) {
 			struct vm_struct *vm = find_vm_area(area);
 
+			/*
+			 * Preallocate to ensure mas_store does not fail
+			 * If there is no memory for the tree update, bail out,
+			 * next execmem_free() might be more lucky
+			 */
+			if (mas_preallocate(&mas, NULL, GFP_KERNEL))
+				break;
+
 			execmem_set_direct_map_valid(vm, true);
-			mas_store_gfp(&mas, NULL, GFP_KERNEL);
+			mas_store_prealloc(&mas, NULL);
 			vfree(area);
 		}
 	}
@@ -243,30 +251,34 @@ static void *execmem_cache_alloc_locked(struct execmem_range *range, size_t size
 	addr = mas_free.index;
 	last = mas_free.last;
 
+	mas_set_range(&mas_free, addr, addr + size - 1);
+	if (mas_preallocate(&mas_free, NULL, GFP_KERNEL))
+		return NULL;
+
 	/* insert allocated size to busy_areas at range [addr, addr + size) */
 	mas_set_range(&mas_busy, addr, addr + size - 1);
 	err = mas_store_gfp(&mas_busy, (void *)addr, GFP_KERNEL);
 	if (err)
-		return NULL;
+		goto err_destroy_mas_free;
 
-	mas_store_gfp(&mas_free, NULL, GFP_KERNEL);
+	mas_store_prealloc(&mas_free, NULL);
 	if (area_size > size) {
-		void *ptr = (void *)(addr + size);
-
 		/*
 		 * re-insert remaining free size to free_areas at range
 		 * [addr + size, last]
+		 * the range matches an existing entry, so this cannot allocate
 		 */
+		ptr = (void *)(addr + size);
 		mas_set_range(&mas_free, addr + size, last);
-		err = mas_store_gfp(&mas_free, ptr, GFP_KERNEL);
-		if (err) {
-			mas_store_gfp(&mas_busy, NULL, GFP_KERNEL);
-			return NULL;
-		}
+		mas_store_gfp(&mas_free, ptr, GFP_KERNEL);
 	}
 	ptr = (void *)addr;
 
 	return ptr;
+
+err_destroy_mas_free:
+	mas_destroy(&mas_free);
+	return NULL;
 }
 
 static void *__execmem_cache_alloc(struct execmem_range *range, size_t size)
-- 
2.53.0




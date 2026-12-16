Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433917;
	b=HXY73MxYfd5SB7H/ZqxPrp81IjNhmZ1avRQ/wrXMbn9jOrjfvLr5OGjmS+CUTvHRfeba
	 Us0VCj5GGG3NGA54F2AoTDFpHeDQPn8qpzLse9X5+Uu0Q84GpcKdUT9XCdO/P0l88WdMm
	 inklV/MidGArWn3xZoQMvu/FCUS29kX5zQpp912r6GmGcG6VzwNiSj8HMFY2OU2qOhi+X
	 /F7/UkeBmrx+utOdiULecLbuUv4lYEWaRFEEtqm7lrfdx8NJwJ3mxWPYXmVAcnvIZtU4p
	 vQRQ108BGLR78/h3SEo3Rm6uE12yQJJ4VtxIpf/6qxBkg0cWzJCkOLC/eA4teYTstrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433917;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pNUhLro2IgLFGzS2WnU8327H+alyiZFSfJhSxZstr4w=;
	b=SGtAanLrcnlU22f5vHXu9aDUr9aJXQRXxBCR7r8jsBosIENKWwfL/sgKBqtQZcGMzL79
	 nJ27rBl1HRik+nTAjdKZYxhl1S9DXN0FzSaXZ7AHbIbIy1APbPT3Gsug1rmtnJXvOWsQZ
	 YelVnvPEbgh+DGCWVoCiwZio/r6FM3GrgefNVbCzJXhrXPoOfxXmY90HlKh/hrw1zc4i9
	 FYwe3vw2ZNDtobgjVKsDCXq1Jr9lZp5eqV+bGeejh41iQ4G7AysGTNr4mxXCQMaxw4mMc
	 zLBDK9hKZSTTqZ9w0YnrdqeE94Rw5naZbqnGbcJzcte/QG1dgsDNfJYLS/g4l8cfm3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="bF/YPV5S";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D533E606A31D;
	Wed, 16 Dec 2026 15:11:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bF/YPV5S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31DCD1F00936;
	Wed, 16 Dec 2026 15:11:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433917;
	bh=pNUhLro2IgLFGzS2WnU8327H+alyiZFSfJhSxZstr4w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bF/YPV5S7XbCtVfR1xYNJSbBivaFXAXoIn7veMsCj5lbucMIRhOtWbStrNqQMxYlL
	 1X/3vYjzagi9bZC9lzgcF/ey5Eh9WXvSLcqXthaUH7IgQUW6RcTDlquAXEXGdI4XAT
	 /5Snn+2+Bi5612jAVqHpNzROpdWwnCc6CK0NEU5E=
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
Subject: [PATCH 7.3 0376/1124] mm/execmem: handle potential allocation errors in the maple tree
Date: Wed, 16 Dec 2026 15:41:57 +0100
Message-ID: <20261216145351.828736386@linuxfoundation.org>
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
[ 7.3: 4c4b2ed5b783 ("mm/execmem: use VM_FLUSH_RESET_PERMS for ROX cache
  allocations") is not in 7.3.y, so execmem_cache_clean() still calls
  execmem_set_direct_map_valid(). Keep the call and move it after the new
  mas_preallocate() check, so a failed preallocation leaves the chunk
  unchanged. ]
Signed-off-by: Gyokhan Kochmarla <gyokhan@amazon.de>
Acked-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/execmem.c | 32 ++++++++++++++++++++++----------
 1 file changed, 22 insertions(+), 10 deletions(-)

diff --git a/mm/execmem.c b/mm/execmem.c
index 33e4e68f655f0..3857955e701b6 100644
--- a/mm/execmem.c
+++ b/mm/execmem.c
@@ -173,8 +173,16 @@ static void execmem_cache_clean(struct work_struct *work)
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
@@ -244,30 +252,34 @@ static void *execmem_cache_alloc_locked(struct execmem_range *range, size_t size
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




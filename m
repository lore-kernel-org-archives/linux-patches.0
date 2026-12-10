Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913738;
	b=2D7e0iq5DnKsmX1Ov3P32hmjCNlNaZh/uRQZdSbqUPOy/97+MNkwWC3AvQZd5nbIkrBC
	 J1qMHKT552pNC782f/bbTq3ONdndkLNftWIOSVf8W5D4C/XQ6NcpsRJLtW7aU7bYZ7UfH
	 vyNVKTKCBd1vA+BjdbjvF/5jZZeUWPsCgyscaRS9AyZOPT/8dOqK+M5d0HFGnzNcF6Nlu
	 rZku218ZBjqh9kj5BtaD3m31Yxbm28QZm1t/tJ5oXcGb1mQnRgiri8wIRVeOmVr0QAz5n
	 0g+2yC5S/ws7DFlDQYee4sYIj9DPHHzVlnmqEzV0RqOeZWqbAE/sfbERAr8Cp5VI0XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913738;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gjZi8YyIUE8hoD314X3Lojcn5QXzfa39gt3NMxyRM44=;
	b=JtDY468TTHI4MjZ96EIBWAQboeVuH5ZT/PAIfwW1SWaODEAjxnsnGklD+/kUvgz3iba4
	 osIqbpHM3gwH9/EtxaKW+KviEo/WUTDRYwC6rxnC06KhYBp8OrFVoual7nByAYNKPuRiu
	 2dMkzPDsan4KJn+JJ5665wG0Pz8w8KWz6D8pzo/ycpeYP/QGHnT1hBVC0RP52dU96zfG8
	 3xLlkcudtMO80/c216Z8yZBJDJaTzVb/rf4luPLIjY0uBYM+0+SWdkGLrR6LS8RFJj6VN
	 mUdHuhNtqJtOZcdW8ziqAIcHoDGSGSEq0HI/oBMfNl0lWgEF28GlDP+elbOuNHMwGeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mg0xSqdn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53090606A31D;
	Thu, 10 Dec 2026 14:42:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mg0xSqdn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A48571F0092B;
	Thu, 10 Dec 2026 14:42:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913738;
	bh=gjZi8YyIUE8hoD314X3Lojcn5QXzfa39gt3NMxyRM44=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mg0xSqdnKbd36g4F/oqJicyCgVtX51mvKqHLWxoAq4dyC9UWmKuUsvza0UBjdPgvB
	 5ZTDcdsEd03HnN8dKdXCuiheKBppNoOj44AVxb1G6XyX9QP0kD5g6+ddWaJOBZEWz3
	 DSm0OWy/0jc4k+mrvBZ0WnRxG+ZCNUAT26Uywo9s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 011/592] Revert "mm/page_owner: use memcg_data snapshot to avoid TOCTOU in print_page_owner_memcg()"
Date: Thu, 10 Dec 2026 14:31:22 +0100
Message-ID: <20261210134032.574413668@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

This reverts commit a4c940ab3f794f221a338c9431ad1ce0d73a2bea.

Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 mm/page_owner.c | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/mm/page_owner.c b/mm/page_owner.c
index d2783b7c06619..2d6360eaccbb6 100644
--- a/mm/page_owner.c
+++ b/mm/page_owner.c
@@ -501,7 +501,6 @@ static inline int print_page_owner_memcg(char *kbuf, size_t count, int ret,
 {
 #ifdef CONFIG_MEMCG
 	unsigned long memcg_data;
-	struct obj_cgroup *objcg;
 	struct mem_cgroup *memcg;
 	bool online;
 	char name[80];
@@ -511,14 +510,11 @@ static inline int print_page_owner_memcg(char *kbuf, size_t count, int ret,
 	if (!memcg_data)
 		goto out_unlock;
 
-	if (memcg_data & MEMCG_DATA_OBJEXTS) {
+	if (memcg_data & MEMCG_DATA_OBJEXTS)
 		ret += scnprintf(kbuf + ret, count - ret,
 				"Slab cache page\n");
-		goto out_unlock;
-	}
 
-	objcg = (void *)(memcg_data & ~OBJEXTS_FLAGS_MASK);
-	memcg = objcg ? obj_cgroup_memcg(objcg) : NULL;
+	memcg = page_memcg_check(page);
 	if (!memcg)
 		goto out_unlock;
 
@@ -526,7 +522,7 @@ static inline int print_page_owner_memcg(char *kbuf, size_t count, int ret,
 	cgroup_name(memcg->css.cgroup, name, sizeof(name));
 	ret += scnprintf(kbuf + ret, count - ret,
 			"Charged %sto %smemcg %s\n",
-			(memcg_data & MEMCG_DATA_KMEM) ? "(via objcg) " : "",
+			PageMemcgKmem(page) ? "(via objcg) " : "",
 			online ? "" : "offline ",
 			name);
 out_unlock:
-- 
2.53.0




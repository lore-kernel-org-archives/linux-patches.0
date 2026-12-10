Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910254;
	b=QZeY5kEhVn54KIW97VMfNJ2+qtIyi+quryEyokAhVZC3USSwAEZV64gfnJABtr8wFttP
	 IGNe+SptP/InKCX7aCBYJmyz3EFynbyHXegD6Pf3BRbca79nnb8St5OXTiqnTgccZSQV3
	 fMt/CArwq6Kv7zIy0HBrkBmtU2YuMN4v0sMpyVHmmjzdJYsNEBUPloJPdRe4LQlzerspj
	 0N2UzS7Id1Ku2uQ/Bt2BTnmfDyLdfdqZzkwrNg7IVIt0i8aMRkHEKgTwztE3vpMiKXZDb
	 3x/7ArATInGaHXyQRBgCBJZ9PctHY5c7mlHVjc1UDqAu8zG6Tjqn/jlGcZ3btmo2HdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910254;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NXF5vUU681snOcaBouqW/heos3OszZXIdFz5M13Q3R0=;
	b=Df8iOSPmrklFNE+zbG+fhp1aO1/iXmPAf2QPnWts21TgveIw2VNsRytF7PxyRaLBu5n+
	 8ub4mPnS8eIVefnky1o2D7gnKbIYZYWujTUtN1HbG8Tjx0NkKw31muri6NpB3WQN6cjY+
	 PQmDedThnQstiOq8F9bm8nZFxuMdZvoG13xL6CKzHftrR0UZeGJuO2N/uwWQjPaPkq7Ru
	 0EcWGUkFp9qWVt36zBvJLuKuQ0JXXqjB+9mUCStGblMXaJQmUJb55l0CIsR5VA+fnJUaz
	 JgEaz/PIQTsjvvcfJa1FESMwkPQyfjj5ZxrCU2qnapqqL9ynm4hxCraqr8T4X5bETDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=io3bWs1H;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4700F606A31A;
	Thu, 10 Dec 2026 13:44:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=io3bWs1H
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9748E1F00A07;
	Thu, 10 Dec 2026 13:44:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910254;
	bh=NXF5vUU681snOcaBouqW/heos3OszZXIdFz5M13Q3R0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=io3bWs1H2DxYfC6AwGVas5fGOXV4PBfgeLIHYTOM8RGt+BP2lZ6HbLQ9MkShfoGkD
	 Kt/ckl67ShCyG98pgmhw9IGPibKbybJ8Y86KL2OWiELZ6/mU83+6IqQg//Mmqb/QZr
	 eqgEn9HQRQGoxQ83BcoZIyxTumm+UFWSQIyOV1+Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Breno Leitao <leitao@debian.org>
Subject: [PATCH 7.3 048/509] bootconfig: Free the initrd memory used by bootconfig
Date: Thu, 10 Dec 2026 14:33:15 +0100
Message-ID: <20261210134024.563156897@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Masami Hiramatsu (Google) <mhiramat@kernel.org>

commit 9ae84f30d74763bcee0dd8c2155c7dfeb135f5fa upstream.

get_boot_config_from_initrd() removes the bootconfig from the initrd by
decrementing initrd_end in place. However, the whole initrd including
the bootconfig is reserved, e.g. reserve_initrd_mem() reserves
[initrd_start, PAGE_ALIGN(original initrd_end)), and do_populate_rootfs()
frees it with free_initrd_mem(initrd_start, initrd_end). Thus the full
pages in [PAGE_ALIGN(new initrd_end), PAGE_ALIGN(original initrd_end))
are never freed. This leaks up to 8 pages for a 32KB bootconfig.

Save the original initrd_end in initrd_mem_end when trimming the
bootconfig, and restore initrd_end before freeing the initrd memory.
The bootconfig data has already been copied by xbc_init() at that point.
The trimmed initrd_end is kept when the initrd is retained, so that
/sys/firmware/initrd does not expose the bootconfig.

Link: https://lore.kernel.org/all/179495926058.237695.12800083196053168375.stgit@devnote2/

Fixes: de462e5f1071 ("bootconfig: Fix to remove bootconfig data from initrd while boot")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Reviewed-by: Breno Leitao <leitao@debian.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 include/linux/initrd.h |    2 ++
 init/initramfs.c       |   10 ++++++++++
 init/main.c            |    8 +++++++-
 3 files changed, 19 insertions(+), 1 deletion(-)

--- a/include/linux/initrd.h
+++ b/include/linux/initrd.h
@@ -17,6 +17,8 @@ extern unsigned long initrd_start, initr
 extern void free_initrd_mem(unsigned long, unsigned long);
 
 #ifdef CONFIG_BLK_DEV_INITRD
+/* initrd_end before trailing data (e.g. bootconfig) was trimmed off */
+extern unsigned long initrd_mem_end;
 extern void __init reserve_initrd_mem(void);
 extern void wait_for_initramfs(void);
 #else
--- a/init/initramfs.c
+++ b/init/initramfs.c
@@ -581,6 +581,7 @@ char * __init unpack_to_rootfs(char *buf
 }
 
 static int __initdata do_retain_initrd;
+unsigned long initrd_mem_end __initdata;
 
 static int __init retain_initrd_param(char *str)
 {
@@ -750,6 +751,15 @@ static void __init do_populate_rootfs(vo
 	}
 
 	/*
+	 * The bootconfig loader trims the bootconfig off initrd_end. Restore
+	 * it to free the memory used by the bootconfig too, unless the initrd
+	 * is retained (which must not expose the bootconfig).
+	 */
+	if (!do_retain_initrd && initrd_start && initrd_end < initrd_mem_end)
+		initrd_end = initrd_mem_end;
+	initrd_mem_end = 0;
+
+	/*
 	 * If the initrd region is overlapped with crashkernel reserved region,
 	 * free only memory that is not part of crashkernel region.
 	 */
--- a/init/main.c
+++ b/init/main.c
@@ -320,7 +320,13 @@ found:
 		return NULL;
 	}
 
-	/* Remove bootconfig from initramfs/initrd */
+	/*
+	 * Remove bootconfig from initramfs/initrd. Since the initrd memory
+	 * (including the bootconfig) is freed with initrd_end, save the
+	 * original end to free the whole region later.
+	 */
+	if (!initrd_mem_end)
+		initrd_mem_end = initrd_end;
 	initrd_end = (unsigned long)data;
 	if (_size)
 		*_size = size;



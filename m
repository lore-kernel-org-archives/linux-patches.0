Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915648;
	b=fsGvHbQVok53F6hbcM+U6uPdzh3XG7aVAUfyurM2upLfAqdvi+b1ogBP8KhY9Dur0Vx5
	 7wsC8jlBulN8eDUqczMZ4yt8zM4TvjFg24q77IUz4xsWqHx3gCyalast1kwc5USCRNIuy
	 JQjoXiBd7tg5M4Q5oxBz4mubBhqpZ6OfHIsnEKdSF4f6G0WweMmm7ateACTemcwO1BBnl
	 ESoQtDsZwt6452OI7XJS8MwqJ5tRKTca8Un32LH7gXrA5j3493HYBxArkPTiGZ/sKVhJw
	 GTUu4YPtudxmsnRREA010TpSWMrB42WVAipIHYH+Ve0Tm0VtUx5kyecOqRhMr5MiKOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915648;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=joY3mQntzZ8E6UCR6xkDZaOjuw/z63O4F/U3e0TzwXA=;
	b=e+f2ZLO4kR7TGEtJWepv5U5PnIqazDuke+VEVKiHD+k9bfKzOBH6gemU5wKdYmWNsFmU
	 QKKOmWjgZN0LNPlVLn4Uadhb4D0M96+se/4hxNkU0pnghJZrY5tuzw++2emevpQBm452f
	 GIFPMcBQLJLHiHeVolag558TJsDBApkVdk2vnvwxHc7/eG5nXUDo7m7lcD0tXIx+kpmG+
	 6AcQ4Et6naLYERbWcJzbxXaf4jGcRQFF/gpENh9oGyP+tgxuw4U0PYl2dMt2i1c52HKhg
	 Tz23KoWF+NV03GSGNslGR5p8d9CHTxdHvfhUiypgWa72slGDZBDyS4O8/2cb2hL9wWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IaSc2z5O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63C91606A31D;
	Thu, 10 Dec 2026 15:14:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IaSc2z5O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 736C51F00936;
	Thu, 10 Dec 2026 15:14:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915648;
	bh=joY3mQntzZ8E6UCR6xkDZaOjuw/z63O4F/U3e0TzwXA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IaSc2z5O+mWDJ+rlT6lDZeGz/v49lUKdPs8hFQ56WavfYzb+uU/K5usWKki74CxsU
	 pHnX+H3SzFappUYWLjIW4CnM2CWYzlJf/IOQPsil5TaGPtNY6uRlw2miSAc4sFUOi8
	 DwdR6mps9I6mgrHJduVoigRG3VL/K8igHVc7xDgA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Breno Leitao <leitao@debian.org>
Subject: [PATCH 6.6 109/502] bootconfig: Free the initrd memory used by bootconfig
Date: Thu, 10 Dec 2026 14:34:17 +0100
Message-ID: <20261210134026.101319430@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
@@ -19,6 +19,8 @@ extern unsigned long initrd_start, initr
 extern void free_initrd_mem(unsigned long, unsigned long);
 
 #ifdef CONFIG_BLK_DEV_INITRD
+/* initrd_end before trailing data (e.g. bootconfig) was trimmed off */
+extern unsigned long initrd_mem_end;
 extern void __init reserve_initrd_mem(void);
 extern void wait_for_initramfs(void);
 #else
--- a/init/initramfs.c
+++ b/init/initramfs.c
@@ -559,6 +559,7 @@ static char * __init unpack_to_rootfs(ch
 }
 
 static int __initdata do_retain_initrd;
+unsigned long initrd_mem_end __initdata;
 
 static int __init retain_initrd_param(char *str)
 {
@@ -662,6 +663,15 @@ static bool __init kexec_free_initrd(voi
 		return false;
 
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
 	 * Initialize initrd memory region since the kexec boot does not do.
 	 */
 	memset((void *)initrd_start, 0, initrd_end - initrd_start);
--- a/init/main.c
+++ b/init/main.c
@@ -311,7 +311,13 @@ found:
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



Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911847;
	b=pv5+49ga20KxF9HDwgv+TeoQ1/KHSsIWLLIsRloIYNcpesriH3VPBgqfkufJ24t46sxN
	 PVi5EaDDg8DOhOzmmMMIaDzV3e42UREfejCb8OSzciEIMt+RgpOFuQ2GgA21ap0ayeMWM
	 +ec6Emtn1dmQMVRRoPbYDxr0S4hc+qAmhc5ZMIKrqtX1u23HAQm/oP47enj1ZAGO3HtJP
	 vjP+mq56J27/BVf8H1Qah3bUOQXP8VhxWw249Q41xeNqSbG6nrpqr9YDjIXtzroobMP/6
	 VkuF2miygbwSfEeFXZZdHnNZO68zlHndQr+8MaW81Gv8q77u+CZnt9F4PebLUp85aPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911847;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6NqHi65vGULJ8lZo1lggjTzk+g2xFzarGFVaBVyCXEI=;
	b=B50fcn6cvwKYvh19YMSsJfsK+5BQXlVMnUsZcTegBuSf8mG6nu8chZXU5doED4XgTIXw
	 UnZx7pmAfQs40aaYArGAeZRk+z+I+2y3EJSi+zhdeHS5GM3rUDxAgQD3rESmZW1j68tKP
	 bGau6lcwF4ccoBcnCdjC376dq8QCTb4hXUJngOjrxmEV2hbSvB2pzpejjZfAEcg1N6QP+
	 MOtUCzk1eyb6kfoAkD+I4VhmFhiZ5JKibGHuWx1zbI8sI8LSv8eNImc3xdTWqRBHdyVI7
	 Ace8aZ3XCu5rD0jFl2jhFTGpAn4pb3SyItJcZqNWGqkZ/82YmsbNW3eWlcf76QbbWOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="1+8Q/ctt";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F3D0606A31D;
	Thu, 10 Dec 2026 14:10:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1+8Q/ctt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 77F1A1F00A14;
	Thu, 10 Dec 2026 14:10:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911847;
	bh=6NqHi65vGULJ8lZo1lggjTzk+g2xFzarGFVaBVyCXEI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1+8Q/ctt6Wp0LZnLOhLANbTCT/qRH/KlDdEuwGtkth6ROJcgoMbIIzUy8GtjnDqMn
	 ocpisiWyW/j92fgBzp1vhiXA5Wnw7FMazgnNT1xsbTtib3kg7PUCldqh+qaPfbO7ww
	 iRbNSqFkRZIUQsIarfL8B1hk2MdNDl5XJyndc3Z8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Breno Leitao <leitao@debian.org>
Subject: [PATCH 6.18 066/588] bootconfig: Free the initrd memory used by bootconfig
Date: Thu, 10 Dec 2026 14:32:18 +0100
Message-ID: <20261210134033.740856042@linuxfoundation.org>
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
@@ -572,6 +572,7 @@ char * __init unpack_to_rootfs(char *buf
 }
 
 static int __initdata do_retain_initrd;
+unsigned long initrd_mem_end __initdata;
 
 static int __init retain_initrd_param(char *str)
 {
@@ -743,6 +744,15 @@ done:
 	security_initramfs_populated();
 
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
@@ -316,7 +316,13 @@ found:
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



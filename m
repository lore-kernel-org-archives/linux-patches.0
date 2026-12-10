Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914048;
	b=mw2Isf7uFr8UH928SA+WK4AeFeymwpBia5Pu0MvdyRrTuntbK2h0CQvwqaWskRbQsDBQ
	 8s4darK7cg4P5rytXOqL60gcIrMd6O3rvtNAuot75672dAS/oj7lUs4JndKGkwXeqHVyf
	 lwtXQwz7oetxZGZj9A2a+q9R0fxuIkXQm3Dq4krakHQnfwQQ4trUkaddNACPRbhKEWC7m
	 dHN0rk26i/nZmtiq6ewP7kNBsyikRaGmeCRFi7czfKHXEIUE2rPR3PDcv3kPixjl5AZzq
	 1tyD+pQbQYDPfTh5OEAm/GEHqZYZTENr4MazKP8blosw8wuSGeFMbASVaEplNrfqIlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914048;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7bzXw+j0axVtib6aIxoo1ghnOE7S8GM2UK4Bse49w1c=;
	b=jPwoBDp2dQyLd/hIv8mojhDQc6/TOWWqmc+uKMI/xHR1WvUYq376GXEPPIoM7h8F1sUd
	 r99ZGFXroSrWAbZUidpm0ji251G3zCc6VnlI0XH/mU2QnkTKoB2PkoJ8PQwhzetgPEuuB
	 nIhUUdawEK2IdsKcs9Z88ixBh5kHg/LsiIL9f4HWhsS5nPVTgiPnSDDXsexaf0yISRnlb
	 gonSDyN1qJ+cXfExCccjjNqjARhYfmtjTppJ1rUH1Lrj1MoG62vbENaaAewp1PiSjE1hU
	 IH/FpDVtg1Xat6wKKHB4kWedH/Lj2vEDGk23GWASm1tFH+r7O3zaQhyqNecNLTBYeXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y78YAYFc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D53C7606A31A;
	Thu, 10 Dec 2026 14:47:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y78YAYFc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3633F1F0092B;
	Thu, 10 Dec 2026 14:47:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914048;
	bh=7bzXw+j0axVtib6aIxoo1ghnOE7S8GM2UK4Bse49w1c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=y78YAYFc7Sh5Xxj7kvtzbK8F440u/nvqaon92A+oo9d1AhrRj4faJwzPOscCLgZTB
	 PhFjonLiFviRoFzzVl2c2c9hmv/jSpbtWDvtgSYs8XY6nTh1BBq2J+O2U+xXqH4sb8
	 VWEJQBUEtiOSfOYHWvWL7TJji7Yi0LvHvNWdTPV8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Breno Leitao <leitao@debian.org>
Subject: [PATCH 6.12 128/592] bootconfig: Free the initrd memory used by bootconfig
Date: Thu, 10 Dec 2026 14:33:19 +0100
Message-ID: <20261210134035.686156180@linuxfoundation.org>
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
@@ -560,6 +560,7 @@ static char * __init unpack_to_rootfs(ch
 }
 
 static int __initdata do_retain_initrd;
+unsigned long initrd_mem_end __initdata;
 
 static int __init retain_initrd_param(char *str)
 {
@@ -731,6 +732,15 @@ done:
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
@@ -313,7 +313,13 @@ found:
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



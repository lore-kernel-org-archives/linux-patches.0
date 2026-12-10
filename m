Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917024;
	b=DXAWwOHx0te16fpWEj/J8frFfiZLrA2gAzGqrk5rDs088xyEPuS35z+P3oPfD4YhAulC
	 6sHLasPZX//TzKaWWhftK4Tl+N45+KH6MOdThO8/YtpgyuFFy5kyMUh8b8/Pz0ZTsiAl3
	 JfXnFNbT0YAswLxR+xEQvOWrhABxnSFkQM5G+7mGQUDPFhRIt4OKqaywgRWzl6jGvKLD5
	 shAmgmitF+Qt+8nl8cbcpj9MauBe51BQXyaHjBMWB6O6sicByPRQPwQ/iS5TqDBXjKOLw
	 uy53D2vFt0Yn/8kl3bMyFkQI6Jvp/7bPvtYn2bjw/YrYDwP3p8n0Bek1upi1ugkVsqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917024;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QTBWNk7KSx1q8jSYtryDRQpmxQX+tMnNH/mVOk6gnZ0=;
	b=zmDTR+UZB6fYDwLxE8Q93g5ml3SVu1o9RE68TlQMaQ1gtuhz3Y/4JYAZu0Q9CQhvLZZo
	 lKqEF+w7/atiNu4fKPL0nJYcneir3evBdbEIPfROeXVoKBRaZY8J+MYT0VecCMn8dPyg4
	 9pdOrehFApaWCwMplmvanr8pifNb4NHr/2Zx8qWvYaS8rDVoRqWkFFxn3twaxKhlAKsAt
	 ykB2yUNdhNLQbIxhdpJyHCmpt19au4lnBiDcejpCP9EkJdVvYbQtD2Pd33ajdmmRUzwro
	 +rQoC+T6M1Hu/op7EMKWHMukBVFqU1zaKEesM4UFJ6ZnowdwR4S8Cj8JZ+9npfiAX9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Yix4QgQf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A583606A325;
	Thu, 10 Dec 2026 15:37:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Yix4QgQf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D24A81F00936;
	Thu, 10 Dec 2026 15:37:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917024;
	bh=QTBWNk7KSx1q8jSYtryDRQpmxQX+tMnNH/mVOk6gnZ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Yix4QgQfnGESaTIjirtI5UGnIzIlxl6wBf/W2f2WXVae+8FFOWAvABdbRjxC6rP93
	 7bcUeLLc292eyYtB3IAfWPgeIUcvXhj9bxZPw5DLEOoShaXDMs9rufTEuzi2CRQSdi
	 NpDfmgaNO3yKqrSXta+76yJN+3Uui01SH9kLjTuk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Breno Leitao <leitao@debian.org>
Subject: [PATCH 6.1 083/443] bootconfig: Free the initrd memory used by bootconfig
Date: Thu, 10 Dec 2026 14:34:46 +0100
Message-ID: <20261210134022.184192561@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
@@ -564,6 +564,7 @@ static char * __init unpack_to_rootfs(ch
 }
 
 static int __initdata do_retain_initrd;
+unsigned long initrd_mem_end __initdata;
 
 static int __init retain_initrd_param(char *str)
 {
@@ -668,6 +669,15 @@ static bool __init kexec_free_initrd(voi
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
@@ -318,7 +318,13 @@ found:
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



Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442385;
	b=OZPBR3+O+cBPAV4Od8FfEye7uiGeW6h9UTELVTkJlbnDe4nLejrzDkWFFoCaWg6P5Nnv
	 /dgOeWd93RcG3ak05N2LbAaBRxjERKZcmce86a4hBeOzURmbuN80XhgtpBmCFu8gKIv9B
	 rrsBi/SdJaaacMDkuUkI9METFxsbG2IHvYezjayNdspk3dFU8fzyVrcQtdyV1yL8uIAct
	 AjTvjJXUzu94YOINHKnBa9BwqmyhUHutmUHMfwQG33yB79vJA/dScF62PuKWyEfr2vLmo
	 iLtv97KuwBhfskRlPvgvbH/Tbu1f4C4LbZRyFnfYmuYRSPZ4WtBMl9n8EKealiOGnJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442385;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HDTB0cyTDJEvdeE2rMFEUt1Qy3v1ec/LtT8OY5x1tGE=;
	b=nG0+yDQ4dWhT9vy6zSETqQRO+oDo0uPv9LFTtndOWRB77yA7xOxBVkb5WM1NsoKxQ7//
	 hCrV1XdyXi0KtLvdNHQ6waLGgkaQRiRrX5sfwiOnoOTY9nSR4Yky3QhmeuIB3sF2oJrLs
	 tK1OfUVOiLJtd4hku98QVCW8FjxuMexnkDvR3d3qwgF1jgVHoK6SK17idlqkZfQH+1CtJ
	 lt1zufeh11mupvONf7dSQhRGQUC+7TH+sfquH+JqyfstWM8c09XWskok4uOj7ziZMnZOO
	 fAcOOxziISFi+42FUi2QALi9TXdiX2TI7mVF0x47SKaOXDHpN4QebOD5+0EJUpTdk2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=np+kUNNj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C74C3606A31D;
	Wed, 16 Dec 2026 17:33:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=np+kUNNj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DABBC1F00936;
	Wed, 16 Dec 2026 17:33:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442385;
	bh=HDTB0cyTDJEvdeE2rMFEUt1Qy3v1ec/LtT8OY5x1tGE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=np+kUNNjt84giN5UIkpcmqj2iCNasUBYPHngCFIfmbSblMv6nd15u1xlZdjhqHyrA
	 eEQgSzgRSCiiyjB8Z2MOhhAMdrFgD53K56eFsRs028TgRRjPqvQhpb/+zE8N+9iZUB
	 QhH7KvNWULW9B1A3L1ph9dDiPCPaPq+WGa+QDpGg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Breno Leitao <leitao@debian.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 018/631] bootconfig: Exclude alignment padding from bootconfig max size
Date: Wed, 16 Dec 2026 15:43:14 +0100
Message-ID: <20261216145254.353504278@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

[ Upstream commit a89ca0d6e5c03f1b9fcd076fa0cef2c2505b6aab ]

When attaching a bootconfig to an initrd image, apply_xbc() appends 0-3
null padding bytes to align the total image size to 4 bytes and includes
those padding bytes in the footer size field. As documented in
Documentation/admin-guide/bootconfig.rst, the maximum bootconfig size
(XBC_DATA_MAX, 32767 bytes including the terminal null) is not supposed
to include these padding null characters.

However, both load_xbc_from_initrd() in tools/bootconfig and
get_boot_config_from_initrd() / xbc_init() in the kernel check the raw
footer size directly against XBC_DATA_MAX. As a result, a valid
32766-byte config (size = 32767 with the terminal null) gets a footer
size of 32768..32770 when alignment padding is added, and is rejected
with "bootconfig size is too big" depending on the initrd size.

Define XBC_DATA_MAX_PADDED (XBC_DATA_MAX + BOOTCONFIG_ALIGN - 1) for the
raw trailer size check, and add xbc_exclude_padding() to strip up to
BOOTCONFIG_ALIGN - 1 trailing null padding bytes (keeping the terminal
null byte) before checking the unpadded bootconfig size against
XBC_DATA_MAX and passing it to xbc_init(). Keep using the raw footer
size when truncating or trimming the initrd so that both the bootconfig
and its alignment padding are removed.

Also expand test-bootconfig.sh to verify applying, reading back, and
deleting a maximum-size bootconfig across all 4 alignment paddings.

Link: https://lore.kernel.org/all/179495925054.237695.2777053796977822521.stgit@devnote2/

Fixes: e1cef2d4c379 ("tools/bootconfig: Align the bootconfig applied initrd image size to 4")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Reviewed-by: Breno Leitao <leitao@debian.org>
[ sashal: Adapted bootconfig to use le32_to_cpu() on indexed header words and call xbc_init() directly, with tests using truncate and echo. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/bootconfig.h          | 24 ++++++++++++++++++++++++
 init/main.c                         | 23 +++++++++++++++--------
 tools/bootconfig/main.c             | 14 ++++++++++----
 tools/bootconfig/test-bootconfig.sh | 16 ++++++++++++++--
 4 files changed, 63 insertions(+), 14 deletions(-)

diff --git a/include/linux/bootconfig.h b/include/linux/bootconfig.h
index eb091218a285c..c1c820b0bcf33 100644
--- a/include/linux/bootconfig.h
+++ b/include/linux/bootconfig.h
@@ -58,6 +58,30 @@ struct xbc_node {
 #define XBC_VALUE	(1 << 15)
 /* Maximum size of boot config is 32KB - 1 */
 #define XBC_DATA_MAX	(XBC_VALUE - 1)
+/* Maximum size of padded boot config in initrd trailer */
+#define XBC_DATA_MAX_PADDED	(XBC_DATA_MAX + BOOTCONFIG_ALIGN - 1)
+
+/**
+ * xbc_exclude_padding() - Exclude trailing null padding bytes from size
+ * @data: Bootconfig data (including padding).
+ * @size: The size of @data from the bootconfig footer.
+ *
+ * Exclude up to BOOTCONFIG_ALIGN - 1 trailing null padding bytes while
+ * keeping the terminal null byte of the bootconfig data, and return the
+ * unpadded bootconfig size.
+ */
+static inline __init uint32_t xbc_exclude_padding(const char *data, uint32_t size)
+{
+	int i;
+
+	for (i = 0; i < BOOTCONFIG_ALIGN - 1; i++) {
+		if (size <= 1 || data[size - 1] != '\0' || data[size - 2] != '\0')
+			break;
+		size--;
+	}
+
+	return size;
+}
 
 #define XBC_NODE_MAX	8192
 #define XBC_KEYLEN_MAX	256
diff --git a/init/main.c b/init/main.c
index ffc6b1b759448..ab45e3b2650ff 100644
--- a/init/main.c
+++ b/init/main.c
@@ -263,7 +263,7 @@ early_param("loglevel", loglevel);
 #ifdef CONFIG_BLK_DEV_INITRD
 static void * __init get_boot_config_from_initrd(size_t *_size)
 {
-	u32 size, csum;
+	u32 size, raw_size, csum;
 	char *data;
 	u32 *hdr;
 	int i;
@@ -289,24 +289,31 @@ static void * __init get_boot_config_from_initrd(size_t *_size)
 	if ((unsigned long)hdr < initrd_start)
 		return NULL;
 
-	size = le32_to_cpu(hdr[0]);
+	raw_size = le32_to_cpu(hdr[0]);
 	csum = le32_to_cpu(hdr[1]);
 
-	if (size > XBC_DATA_MAX) {
+	if (raw_size > XBC_DATA_MAX_PADDED) {
 		pr_err("bootconfig size %u is greater than max size %d\n",
-			size, XBC_DATA_MAX);
+			raw_size, XBC_DATA_MAX);
 		return NULL;
 	}
 
-	if (size > ((unsigned long)hdr - initrd_start)) {
+	if (raw_size > ((unsigned long)hdr - initrd_start)) {
 		pr_err("bootconfig size %u is greater than initrd size %lu\n",
-			size, initrd_end - initrd_start);
+			raw_size, initrd_end - initrd_start);
 		return NULL;
 	}
 
-	data = ((void *)hdr) - size;
+	data = ((void *)hdr) - raw_size;
+
+	size = xbc_exclude_padding(data, raw_size);
+	if (size > XBC_DATA_MAX) {
+		pr_err("bootconfig size %u is greater than max size %d\n",
+			size, XBC_DATA_MAX);
+		return NULL;
+	}
 
-	if (xbc_calc_checksum(data, size) != csum) {
+	if (xbc_calc_checksum(data, raw_size) != csum) {
 		pr_err("bootconfig checksum failed\n");
 		return NULL;
 	}
diff --git a/tools/bootconfig/main.c b/tools/bootconfig/main.c
index 4c569c83c5b10..edfb6ba3e8673 100644
--- a/tools/bootconfig/main.c
+++ b/tools/bootconfig/main.c
@@ -154,7 +154,7 @@ static int load_xbc_fd(int fd, char **buf, int size)
 {
 	int ret;
 
-	if (size < 0 || size > XBC_DATA_MAX)
+	if (size < 0 || size > XBC_DATA_MAX_PADDED)
 		return -EINVAL;
 
 	*buf = malloc(size + 1);
@@ -213,7 +213,7 @@ static int load_xbc_from_initrd(int fd, char **buf)
 {
 	struct stat stat;
 	int ret;
-	uint32_t size = 0, csum = 0, rcsum;
+	uint32_t size = 0, data_size, csum = 0, rcsum;
 	char magic[BOOTCONFIG_MAGIC_LEN];
 	const char *msg;
 
@@ -246,7 +246,7 @@ static int load_xbc_from_initrd(int fd, char **buf)
 	csum = le32toh(csum);
 
 	/* Wrong size error  */
-	if (size > XBC_DATA_MAX ||
+	if (size > XBC_DATA_MAX_PADDED ||
 	    size > stat.st_size - BOOTCONFIG_FOOTER_SIZE) {
 		pr_err("bootconfig size is too big\n");
 		return -E2BIG;
@@ -260,6 +260,12 @@ static int load_xbc_from_initrd(int fd, char **buf)
 	if (ret < 0)
 		return ret;
 
+	data_size = xbc_exclude_padding(*buf, size);
+	if (data_size > XBC_DATA_MAX) {
+		pr_err("bootconfig size is too big\n");
+		return -E2BIG;
+	}
+
 	/* Wrong Checksum */
 	rcsum = xbc_calc_checksum(*buf, size);
 	if (csum != rcsum) {
@@ -267,7 +273,7 @@ static int load_xbc_from_initrd(int fd, char **buf)
 		return -EINVAL;
 	}
 
-	ret = xbc_init(*buf, size, &msg, NULL);
+	ret = xbc_init(*buf, data_size, &msg, NULL);
 	/* Wrong data */
 	if (ret < 0) {
 		pr_err("parse error: %s.\n", msg);
diff --git a/tools/bootconfig/test-bootconfig.sh b/tools/bootconfig/test-bootconfig.sh
index 42bac54e74b25..d2e9ddc40769a 100755
--- a/tools/bootconfig/test-bootconfig.sh
+++ b/tools/bootconfig/test-bootconfig.sh
@@ -108,9 +108,21 @@ dd if=/dev/urandom bs=768 count=32 | base64 -w0 >> $TEMPCONF
 echo "\"" >> $TEMPCONF
 xfail $BOOTCONF -a $TEMPCONF $INITRD
 
+truncate -s 32765 $TEMPCONF
+echo "\"" >> $TEMPCONF	# 32767 bytes + terminal ('\0') = 32768 (> max)
+xfail $BOOTCONF -a $TEMPCONF $INITRD
+
 truncate -s 32764 $TEMPCONF
-echo "\"" >> $TEMPCONF	# add 2 bytes + terminal ('\"\n\0')
-xpass $BOOTCONF -a $TEMPCONF $INITRD
+echo "\"" >> $TEMPCONF	# add 2 bytes + terminal ('\"\n\0') = 32767
+# Test max size across all 4 alignment paddings (0..3 bytes)
+for sz in 4096 4097 4098 4099; do
+  dd if=/dev/zero of=$INITRD bs=1 count=$sz 2>/dev/null
+  xpass $BOOTCONF -a $TEMPCONF $INITRD
+  $BOOTCONF -l $INITRD > $OUTFILE
+  xpass cmp $TEMPCONF $OUTFILE
+  xpass $BOOTCONF -d $INITRD
+  xpass test $(wc -c < $INITRD) -eq $sz
+done
 
 echo "Adding same-key values"
 cat > $TEMPCONF << EOF
-- 
2.53.0




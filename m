Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911385;
	b=EuhvDbLdiTiwXvKH8/36HBSIKdAcsfsPwdqLy7+/ezsYwcHEdURUgSJfR2aOnSYZ3gP5
	 1QjwIAfCjTzNl1W8KgkUo7LdqBQ2mHYxibmXh166D+HrMPPKKVCvwEt9ZbRJk3aUfVV5E
	 QsyGKIYDYw82EnPs207PYjPe8iEqMsx2V3+qC84zIyyiu9jsyJwsCfJ7l18pLJZNHxEmh
	 cdzkabtdoBvbWhrLVOdfEPVZaPHpao/V/mTOB1ONG3Y4vIm00Fb2JsjKiF6QodnVdpNpJ
	 RniWXFuWqSEXGznacxUSQAFn9rgDC63VE5thk9/eje/hs7uUDeAzxYOeVh25wHV8PRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911385;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=25IqwOqeQFDoQzJIi2H9OoIjq+ZQP8cqnP5KQJx/Oqk=;
	b=vhAODWoSCTH+JFFRFitkA3uGw4HaUy01/LGzmb2UqIwAlcaBoF28ekQygVi0pb6650LZ
	 w2IK7m56O0/dz5MwJvflY2thrWNRTXInmRXvxss7d9Lq5YPDM0RVZtbXaWiJD7Dwd/Oww
	 v7xRVHfjEJNmouwyn76YJjXCKnDRKG58U56Ms2EazeIElKJwZuHtQ2Yivs9mxv5oj8GIa
	 iCF6fokJv1RfwKIzJZDAgEI+8htdcEDy3mUEu1NLG3uVO9JhzWEVa9BaPQAvunGFYFBf1
	 oHyCEGq55Fv79Oowd7xZbJWFl3S+0ng7FKCghY0rET9o953zpc0ZyQ79VgSoSth8/xA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TBK0ZD63;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0BDA606A329;
	Thu, 10 Dec 2026 14:03:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TBK0ZD63
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 514C11F00A13;
	Thu, 10 Dec 2026 14:03:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911384;
	bh=25IqwOqeQFDoQzJIi2H9OoIjq+ZQP8cqnP5KQJx/Oqk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TBK0ZD63d+mYUYQB6TZ7rCfSukQq6ZB88ub+xHN+40uoacfaeHZ9yoOgL8WbNaniV
	 veo+x5qvcTjViVaEOYFz7VMDOMwVsP3ALMXyZY8u9Cm/thU1fYGWgrOTLFR/84BYlf
	 RliJeW0jD2wwPnlWyuzvlf2bfRfOqJYNkW92q0lY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 410/509] tools/bootconfig: Consolidate xbc_init() to error message wrapper
Date: Thu, 10 Dec 2026 14:39:17 +0100
Message-ID: <20261210134034.258583250@linuxfoundation.org>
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

From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>

[ Upstream commit 78715511921cc8f331a2de79655f9850a71ae48c ]

Use init_xbc_with_error() for all bootconfig initialization in the
bootconfig tool instead of showing errors in different way.

This simplifies the code logic and make it easy to maintain.

Link: https://lore.kernel.org/all/178913599508.248794.10388592925402087434.stgit@devnote2/

Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Stable-dep-of: a89ca0d6e5c0 ("bootconfig: Exclude alignment padding from bootconfig max size")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 tools/bootconfig/main.c |  100 ++++++++++++++++++++----------------------------
 1 file changed, 43 insertions(+), 57 deletions(-)

--- a/tools/bootconfig/main.c
+++ b/tools/bootconfig/main.c
@@ -21,6 +21,39 @@
 #define BOOTCONFIG_FOOTER_SIZE	\
 	(sizeof(uint32_t) * 2 + BOOTCONFIG_MAGIC_LEN)
 
+static void show_xbc_error(const char *data, const char *msg, int pos)
+{
+	int lin = 1, col, i;
+
+	if (pos < 0) {
+		pr_err("Error: %s.\n", msg);
+		return;
+	}
+
+	/* Note that pos starts from 0 but lin and col should start from 1. */
+	col = pos + 1;
+	for (i = 0; i < pos; i++) {
+		if (data[i] == '\n') {
+			lin++;
+			col = pos - i;
+		}
+	}
+	pr_err("Parse Error: %s at %d:%d\n", msg, lin, col);
+
+}
+
+static int init_xbc_with_error(char *buf, int len)
+{
+	const char *msg;
+	int ret, pos;
+
+	ret = xbc_init(buf, len, &msg, &pos);
+	if (ret < 0)
+		show_xbc_error(buf, msg, pos);
+
+	return ret;
+}
+
 static int xbc_show_value(struct xbc_node *node, bool semicolon)
 {
 	const char *val, *eol;
@@ -216,7 +249,6 @@ static int load_xbc_from_initrd(int fd,
 	int ret;
 	uint32_t size = 0, csum = 0, rcsum;
 	char magic[BOOTCONFIG_MAGIC_LEN];
-	const char *msg;
 
 	ret = fstat(fd, &stat);
 	if (ret < 0)
@@ -268,52 +300,9 @@ static int load_xbc_from_initrd(int fd,
 		return -EINVAL;
 	}
 
-	ret = xbc_init(*buf, size, &msg, NULL);
-	/* Wrong data */
-	if (ret < 0) {
-		pr_err("parse error: %s.\n", msg);
-		return ret;
-	}
+	ret = init_xbc_with_error(*buf, size);
 
-	return size;
-}
-
-static void show_xbc_error(const char *data, const char *msg, int pos)
-{
-	int lin = 1, col, i;
-
-	if (pos < 0) {
-		pr_err("Error: %s.\n", msg);
-		return;
-	}
-
-	/* Note that pos starts from 0 but lin and col should start from 1. */
-	col = pos + 1;
-	for (i = 0; i < pos; i++) {
-		if (data[i] == '\n') {
-			lin++;
-			col = pos - i;
-		}
-	}
-	pr_err("Parse Error: %s at %d:%d\n", msg, lin, col);
-
-}
-
-static int init_xbc_with_error(char *buf, int len)
-{
-	char *copy = strdup(buf);
-	const char *msg;
-	int ret, pos;
-
-	if (!copy)
-		return -ENOMEM;
-
-	ret = xbc_init(buf, len, &msg, &pos);
-	if (ret < 0)
-		show_xbc_error(copy, msg, pos);
-	free(copy);
-
-	return ret;
+	return ret < 0 ? ret : size;
 }
 
 static int show_xbc_kernel_cmdline(void)
@@ -442,9 +431,8 @@ static int apply_xbc(const char *path, c
 	char *buf, *data;
 	size_t total_size;
 	struct stat stat;
-	const char *msg;
 	uint32_t size, csum;
-	int pos, pad;
+	int pad;
 	int ret, fd;
 
 	ret = load_xbc_file(xbc_path, &buf);
@@ -455,6 +443,13 @@ static int apply_xbc(const char *path, c
 	size = strlen(buf) + 1;
 	csum = xbc_calc_checksum(buf, size);
 
+	/* Verify the data format */
+	ret = init_xbc_with_error(buf, size);
+	if (ret < 0) {
+		free(buf);
+		return ret;
+	}
+
 	/* Backup the bootconfig data */
 	data = calloc(size + BOOTCONFIG_ALIGN + BOOTCONFIG_FOOTER_SIZE, 1);
 	if (!data) {
@@ -463,15 +458,6 @@ static int apply_xbc(const char *path, c
 	}
 	memcpy(data, buf, size);
 
-	/* Check the data format */
-	ret = xbc_init(buf, size, &msg, &pos);
-	if (ret < 0) {
-		show_xbc_error(data, msg, pos);
-		free(data);
-		free(buf);
-
-		return ret;
-	}
 	printf("Apply %s to %s\n", xbc_path, path);
 	xbc_get_info(&ret, NULL);
 	printf("\tNumber of nodes: %d\n", ret);



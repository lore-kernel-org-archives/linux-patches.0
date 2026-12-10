Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911744;
	b=HiYUKM3R/JCzFubuTnQll0nw2Ziq9a5e6tXTwXDD38cXN6oF1PdcRYNr+sDGPEazBNh5
	 rlVq8i01uJQFRooOYwTJjTu6+70oUmmXOTmxhLNlu1DUYuN4sbQLciLbXlQJdkWBLGEIF
	 oRZcmm7LWmMCogwwteiKC+2pFJa1MOxoVWW2WqfOK6WG6AFIpHEra+7V4OYR/15Hjl6LW
	 9cD6iu0u83/cmkTHilY4DUN2pxDI7XLzOqc3VaJF+G9fHlDw15Pd8P2cMYWSUgC3ws496
	 mFtyMUE6k9Myh8nVggIFFMmoZPcscIOKXUar5ItR0TDbyUWY7gVAk8noFbIdWB3p3Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911744;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Nth9rbtgP6qdbzxTSfETroT7nd3DbXCHuic4rRXTiB4=;
	b=ScpXa+LtyapWBFgA66XCNIxcFb3pyZswBpDXH2gpGXSOdcAVc4Obsi27JeNMsyfLd3Qv
	 +c6RbFK062kHz6rsvp5yMrZsrmgRSW5KvAlXPC68Vgju2aDCGwhVyP2bJvYw9wUtGW1Hz
	 wZb8FYC09FvRKr6HOvkrTF4TOBUzmWgBJaUdrhICjBtZ/i8ZJB+hejGFPRNW0e2ZUZ2cI
	 1x8zuqQkZS0Yz0oMtqR27mNKhEQsfGo/7xwpjUy13U6h2W4OjY77WSrQQEOnkKEDqkwrF
	 x7/zrxPIH6369KnDt2ewmPGc+zA35bQjiMu8BG0tEv+q0C9ZoZfQuENj3+xfnB6yM7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lstfp6sM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06B6A606A31A;
	Thu, 10 Dec 2026 14:09:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lstfp6sM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11B4A1F0092B;
	Thu, 10 Dec 2026 14:09:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911743;
	bh=Nth9rbtgP6qdbzxTSfETroT7nd3DbXCHuic4rRXTiB4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lstfp6sMW7SJNf6u2U29Z4XXrljeghbF/ZyOnwJICeB+cf8h7hX0zXMc4CIB7Z+DY
	 hrmA55TKDdK7f7UzfusSOVCvCfCFZqYmtVQ5bR+sRRd6IioJeEPaiVhNKEjvm9hZB2
	 GwDh1vGQ1VEwxBq9nbCIq7nG7x4zpoPxcOPe6t+w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhu Jun <zhujun2@cmss.chinamobile.com>,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Subject: [PATCH 6.18 068/588] tools/bootconfig: Report initrd append failures
Date: Thu, 10 Dec 2026 14:32:20 +0100
Message-ID: <20261210134033.790018929@linuxfoundation.org>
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

From: Zhu Jun <zhujun2@cmss.chinamobile.com>

commit 56bb11fe6aacc7666938e8e6765b44aa0cf1fcdd upstream.

The signed return value of write() is compared against a size_t.
A negative return becomes an unsigned value and bypasses the error
path, so applying a bootconfig can claim success without appending
it. Check for a negative return before comparing the byte count.

Link: https://lore.kernel.org/all/20261120061917.98169-1-zhujun2@cmss.chinamobile.com/

Fixes: a995e6bc0524 ("tools/bootconfig: Fix to check the write failure correctly")
Cc: stable@vger.kernel.org
Signed-off-by: Zhu Jun <zhujun2@cmss.chinamobile.com>
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 tools/bootconfig/main.c |   16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

--- a/tools/bootconfig/main.c
+++ b/tools/bootconfig/main.c
@@ -484,14 +484,16 @@ static int apply_xbc(const char *path, c
 	total_size = size + BOOTCONFIG_FOOTER_SIZE;
 
 	ret = write(fd, data, total_size);
-	if (ret < total_size) {
-		if (ret < 0)
-			ret = -errno;
+	if (ret < 0) {
+		ret = -errno;
 		pr_err("Failed to apply a boot config: %d\n", ret);
-		if (ret >= 0)
-			goto out_rollback;
-	} else
-		ret = 0;
+		goto out;
+	}
+	if ((size_t)ret != total_size) {
+		pr_err("Failed to apply a boot config: %d\n", ret);
+		goto out_rollback;
+	}
+	ret = 0;
 
 out:
 	close(fd);


